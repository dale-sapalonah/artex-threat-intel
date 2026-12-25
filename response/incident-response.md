# ARTEX incident response playbook

_Built from FBI PSA I-120526-PSA, FBI FLASH 261113, Microsoft (21 Oct, 25 Nov 2026), ASD, NCSC and GTIG guidance. TLP:CLEAR._

ARTEX intrusions can go from first touch to privileged access in **minutes to hours**. Plan containment ahead of time, pre-approve it, and make sure it can be reversed.

## Severity

| Severity | Trigger | Response clock |
|---|---|---|
| **SEV-1** | Privileged cloud role assignment, app credential added by an unknown actor, domain-wide credential access, or a RAT/BLOODALCHEMY on a host | Contain within 15 minutes |
| **SEV-2** | Web/DB server spawning shells, webshell or `artex-probe-*` file present, successful sign-in from an IOC IP | Contain within 1 hour |
| **SEV-3** | ARTEX user-agent or burst scanning against the perimeter with no success, or a single IOC hit with no follow-on activity | Triage within 1 business day |
| **Policy** | Unsanctioned ARTEX console or container found internally | Treat the host as suspect. SentinelOne found a backdoored ARTEX component (`d5070f52…`) |

## Phase 1: Confirm it's not your own test

1. Check the source against approved pentest ranges, windows and rules of engagement. Authorised ARTEX may announce itself as `ARTEX-Assessment/1.0 (engagement=<ref>)`.
2. If it isn't authorised, escalate. Don't wait for "proof of ARTEX": the behaviour alone justifies a response.

## Phase 2: Preserve before you change anything

The FBI asks for this explicitly: **preserve logs before taking irreversible actions.**
- Export Entra sign-in, non-interactive, service principal and audit logs, Graph activity logs, Key Vault diagnostics and Azure Activity. Collect CloudTrail and GCP audit logs.
- Snapshot affected VMs and containers. Collect web server and WAF logs, database query and general logs, and EDR timelines.
- Record OAuth app state (credentials, owners, permissions) **before** you change it.

## Phase 3: Contain at machine speed

| Situation | Action |
|---|---|
| Compromised user | Revoke sessions (`Revoke-MgUserSignInSession`), reset the password, require phishing-resistant MFA |
| Compromised app or service principal | **Disable** the service principal and remove the credentials the attacker added. **Don't delete the app registration as a first step** (FBI): deletion destroys evidence and can break recovery. Keep it disabled for 90 minutes so issued tokens expire ([Microsoft DART steps](hardening.md#containment-and-recovery-in-entra-and-azure)) |
| A vendor that stored your app credentials is breached (for example Ivanti ITSM, Dec 2026) | You must act: the vendor can't rotate apps in your tenant. Disable the integration's service principal, rotate every credential the vendor held (email and collaboration first), then check **all** apps for credentials you didn't add and rotate passwords found in searched mailboxes ([Microsoft 22 Dec](https://www.microsoft.com/en-us/security/blog/2026/12/22/storm-3429-aofs-targets-ivanti-integration-credentials-microsoft-graph-reconnaissance-mailbox-access/)) |
| Role abuse | Remove attacker-assigned roles (for example a self-assigned Global Admin) and review PIM activations |
| Webshell or exploited web app | Isolate the host with EDR, take it out of the load balancer, keep a disk image |
| RAT (WISP, vshell, AdaptixC2, BLOODALCHEMY) | Network-isolate the host and block the C2 IPs and domains from `iocs/blocklists/` at the egress firewall and DNS |
| Exposed secrets | Rotate every secret the attacker could have read: Key Vault, `.env`, CI/CD variables, cloud access keys, database passwords |
| Ongoing spray or burst | Rate-limit or block at the WAF or IdP, turn on bot challenges, and block the source ranges temporarily |

## Phase 4: Scope

Hunt from 2026-08-01 using `hunting/`. Priority order:
1. Identity: K01 to K06 (KQL) or H08 (SPL). Look for new credentials, role assignments, consent grants and sign-ins from IOC IPs.
2. Cloud: K07 and K08, H11. Look for bulk secret reads, permission-check bursts and new compute.
3. Endpoints: K10 to K13, S01 to S06, H04 to H07. Look for shells under web/DB processes, marker commands and artifacts.
4. Egress: K14, S07, H10. Look for webhook.site, OOB DNS and LLM APIs from servers.
5. Downstream: if you are an MSP or vendor, check whether your OAuth apps touched customer tenants (the Storm-0940 pattern).

## Phase 5: Eradicate and recover

- Remove webshells, `artex-probe-*` files, `artx*` scripts and attacker accounts (`ArtexProbe*`), and any SQL Agent jobs the attacker created.
- Rebuild hosts that ran a RAT or BLOODALCHEMY. Don't just clean them.
- Fix the entry point. It is almost always a known weakness: exposed admin interface, leaked secret, missing patch, verbose errors, or a default or no credential.
- Re-enable services behind authentication and WAF prevention mode.

## Phase 6: Report and learn

- **Report it.** In the US, report to the FBI at IC3 (ic3.gov) and to CISA. In the UK, report to the NCSC. In Australia, report to ASD's ACSC (cyber.gov.au). Elsewhere, report to your national CERT. In Papua New Guinea that is CERT PNG.
- Share new IOCs back to this repository (see CONTRIBUTING.md).
- Measure time from first event to detection to containment, and automate the slowest step.
