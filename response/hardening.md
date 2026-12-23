# Hardening against ARTEX and other agentic attack frameworks

_Consolidated from NCSC (24 Nov 2026), ASD, FBI PSA I-120526-PSA, FBI FLASH 261113 and Microsoft guidance, including Microsoft DART's containment guidance (14 Dec 2026). Ordered by risk reduction._

ARTEX finds **known weaknesses faster than people do**. The goal is to leave it nothing to find.

| # | Control | Why (source) | Blocks |
|---|---|---|---|
| 1 | **Know your internet exposure.** Inventory every internet-facing asset, including forgotten staging, partner and legacy systems (EASM). | Agents enumerate exhaustively (NCSC), using Certificate Transparency and wordlists (FBI PSA) | Recon, initial access |
| 2 | **Take management interfaces off the internet.** Put admin panels, Kudu/SCM, database consoles and CI behind ZTNA, VPN or an identity-aware proxy. Disable basic auth for publishing. | Primary ARTEX entry vector (FBI PSA, ASD, NCSC) | Initial access |
| 3 | **Phishing-resistant MFA** for every internet-reachable, privileged and service account. Throttle account creation. | Password spraying at 2,900 attempts a minute (Microsoft) | Credential access |
| 4 | **Workload identity hygiene.** Use short-lived, task-scoped credentials instead of long-lived secrets. Review OAuth apps, multi-tenant app consent and app-role assignments. Alert on credentials added to apps. | Storm-0940 abused vendor OAuth apps and self-assigned Global Admin (Microsoft) | Persistence, privilege escalation |
| 5 | **Secrets out of code.** Run pre-commit and CI secret scanning, and rotate anything ever committed. | Leaked GitHub and OAuth secrets used for access (NCSC, GTIG) | Initial access |
| 6 | **Patch KEVs and fix configuration drift** quickly, especially IAM and infrastructure-as-code. | Familiar weaknesses exploited faster (NCSC) | Initial access |
| 7 | **Suppress verbose errors** to unauthenticated users (stack traces, SQL errors). | Agents parse errors and rewrite payloads (FBI PSA, GTIG) | Exploitation |
| 8 | **Rate limits, bot challenges and behavioural monitoring** at the API and edge, on login, search, upload and checkout. Don't rely on IP blocks. | IP churn through proxies and VPNs (NCSC, FBI) | Recon, credential access |
| 9 | **Egress control from servers.** Default-deny outbound from web and DB tiers, and block webhook.site, OOB DNS and unneeded LLM APIs. | Exfiltration and OOB confirmation (GTIG, FBI FLASH) | C2, exfiltration |
| 10 | **Segmentation and least privilege.** No flat networks, and keep web and DB service accounts non-admin. | Rapid domain-wide compromise after a foothold (ASD) | Lateral movement |
| 11 | **EDR or XDR everywhere, with 24/7 monitoring and centralised logs.** Turn on Entra non-interactive, service principal and Graph activity logs, Key Vault diagnostics and CloudTrail data events. | Most ASD-reported incidents were caught by existing EDR or XDR (ASD) | Detection |
| 12 | **Pre-approved, reversible automated containment**: session revocation, host isolation, SP disable. | Humans can't keep up with machine-speed intrusions (ASD, FBI PSA) | All later stages |
| 13 | **Deception.** Use honeytokens, decoy endpoints and tarpits. Community Sentinel rules to watch them: [web-trap rules](../hunting/kql/upstream-artex-beta-detections/). | Agents take bait and waste effort (NCSC) | Recon, credential access |
| 14 | **Govern internal AI pentest tools.** Approve ARTEX use, pin official images, and block unofficial images. | Backdoored unofficial ARTEX images exist (SentinelOne `d5070f52…`) | Supply chain |

## Containment and recovery in Entra and Azure

_Summarised from [Microsoft DART, 14 Dec 2026](https://techcommunity.microsoft.com/blog/microsoft-defender-experts/containment-and-recovery-operation-guidance-in-the-fight-against-agentic-intrusi/4582026). DART warns that these steps will likely disrupt the business, should be run by people who know the tenant, and work best as a set: treat any step you skip as accepted risk. In its engagements the attackers went after third-party and customer-built apps every time, so start with the app plane._

**Why timing matters.** A service principal's access token is valid for 60 minutes by default, can't be revoked, and keeps working after you disable the app or rotate its secret. Continuous Access Evaluation (CAE) can cut that short for apps that support it, but tokens may still live for up to 15 minutes, and a crafted request that leaves out the `cp1` claim can avoid CAE altogether. So containment has to outlast the token.

### 1. Contain a compromised or high-risk app

Act as soon as an app-plane attack is confirmed: every hour of delay is more time to collect and exfiltrate data.

1. In **Enterprise applications > Properties**, set "Enabled for users to sign-in?" to **No**.
2. **Deactivate the app registration** and remove its owners. Don't delete it (deletion destroys evidence, see the [IR playbook](incident-response.md)).
3. **Remove every client secret**, then create one new secret and store it securely.
4. **Remove Application-type API permissions** the app doesn't need.
5. **Keep it disabled for 90 minutes** so issued tokens expire. Rotate secrets inside that window.
6. Re-enable it and watch the sign-in logs. Failed attempts from attacker IPs are expected for a while. The app counts as clean once there are no successful sign-ins from them. If it is compromised again, work out how the attacker got the new secret before you rotate again.

### 2. Block attacker networks and risky workload identities

- Create **Named Locations** for your corporate networks and for attacker IPs from your IOCs (keep the attacker list updated).
- Add a Conditional Access policy that **blocks all owned service principals from the attacker Named Location**, and one that **blocks service principals at high risk**. Both need Workload Identities Premium.
- Turn on **App Governance** in Defender for Cloud Apps, then remove excess permissions and disable apps unused for 30 days.
- Prefer certificates or federated credentials to client secrets. Keep secrets in Key Vault, and don't grant service principals Key Vault Administrator or Key Vault Secrets User at the tenant root.

### 3. Lock down user identity

- Keep at least **two break-glass accounts** on FIDO2 keys, and exclude them from every block policy below.
- Baseline policies: MFA for all users, phishing-resistant MFA for admins, block legacy authentication, MFA on medium and high sign-in risk, **block** high user risk during an active attack, **block device code flow** (exclude meeting rooms and anything that needs it), and allow security-info registration only from corporate locations.
- If the actor still has access, DART's emergency set is: block all M365 apps except for key users and admins, block all other apps except for key admins, and block all workload identities. Expect broad outage, and remember the last one doesn't stop tokens already issued.
- **Revoke all user sessions** (the `revokeSignInSessions` Graph call scales to large tenants) and reset passwords for every admin role holder, checking identity from a corporate location.
- Shut down Entra Connect and AD FS while you contain. Reconnect them later **only from fresh installs**.

### 4. Review what the attacker could reach

Once authentication is contained, review: domain names in Entra, app and service principal owners, RBAC at the tenant root, management groups, subscriptions and resource groups, Key Vault and storage role assignments and recently changed access keys, Azure Arc (disable remote access, review extensions, remove unknown machines), Azure Bastion (DART has seen it used for C2), Intune policy and script changes, Defender for Endpoint settings, Data Factory, Automation and App Services, new or changed IaaS resources, and Exchange forwarding, connectors and delegations.

### 5. Harden before you reconnect

- Move Tier 0 assets (AD DS, AD CS, AD FS, Entra Connect) into a dedicated resource group that only Tier 0 admins manage, and give them **immutable backups** in Recovery Services vaults.
- Restrict app consent to admins, review User Access Administrator and billing-scope roles at the tenant root, and enforce least privilege.
- Turn off "Anyone" sharing links in SharePoint and OneDrive, use allow or deny lists for Teams external access, and block chat with unmanaged Teams accounts.
- Move admin role holders to cloud-only accounts, starting with Global Administrators.
- Then lift the emergency block policies, switch the user-risk policy from block to "require password change", and keep monitoring.
