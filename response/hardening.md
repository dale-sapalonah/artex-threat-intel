# Hardening against ARTEX and other agentic attack frameworks

_Consolidated from NCSC (24 Nov 2026), ASD, FBI PSA I-120526-PSA, FBI FLASH 261113 and Microsoft guidance. Ordered by risk reduction._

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
| 13 | **Deception.** Use honeytokens, decoy endpoints and tarpits. | Agents take bait and waste effort (NCSC) | Recon, credential access |
| 14 | **Govern internal AI pentest tools.** Approve ARTEX use, pin official images, and block unofficial images. | Backdoored unofficial ARTEX images exist (SentinelOne `d5070f52…`) | Supply chain |
