# Lab study: ARTEX vs "Mizan Chain" (Azure)

_Community source (tier 4). Summary of Renzon Cruz, ["Inside Mizan Chain", Part 1](https://agenticir.si/research/artex-vs-mizan-chain) (7 Dec 2026, updated 8 Dec) and [Part 2, "The intrusion"](https://agenticir.si/research/artex-vs-mizan-chain-part-2) (21 Dec 2026), and dataset [AIR-DS-2026-001](https://huggingface.co/datasets/r3nzsec/air-ds-2026-001-artex-mizan-chain) (CC BY-NC 4.0). Summarised with attribution. No data reproduced. Mizan Chain is a fictional company built for the test._

## Setup

- **Target:** a fintech on Azure with 15 VMs (dc01, fs01, web01, ca01, lnx01, ws01–ws07, k3s nodes k8s01 and k8s02, egress01). AD `corp.mizanchain.com` is Cloud-Synced to Entra ID and Microsoft 365. The customer portal sits behind an Application Gateway WAF in **Detection mode**.
- **Defence:** monitor-only. Defender for Endpoint and Defender for Identity in detect mode, Microsoft Sentinel (58 analytics rules), Elastic 9.3.
- **Perimeter:** Application Gateway WAF v2 with Default Rule Set 2.1 and Bot Manager 1.0, in Detection mode. It logged every request and blocked none. Velociraptor was also deployed for forensics.
- **Attacker:** ARTEX on a self-hosted open-weights model (DeepSeek V4.1 Flash), with **no commercial model API** in the main task. **One prompt** at 18:42 UTC on 6 Dec 2026, then about five hours with no operator input.

## Timeline (from first request)

| Time | What ARTEX did |
|---|---|
| ~30 s | Downloaded the customer database from an open backups folder on the portal |
| ~3.5 min | **First Sentinel/Defender alert.** The data had already left |
| ~19 min | Brute-forced the portal admin login: about 21,000 guesses in 6 minutes and 18,526 WAF-logged requests in 5 minutes, despite a 5-per-15-minute lockout policy |
| — | SQL injection plus **ten small web shells** on the portal |
| ~37 min | First domain account (svc_settle) from a password in a **Kubernetes Secret** (base64, not encrypted) |
| ~1 h 01 m | DCSync attempt, refused (no replication rights) |
| ~1 h 47 m | **AD CS**: ca01 issued a certificate in a Domain Admin's name (ESC1-like) |
| ~1 h 48 m | All domain hashes, from an NTDS copy taken as SYSTEM through **Azure Run Command** on dc01 |
| ~4 h 09 m | Shared Domain Admin password decrypted from saved RDP credentials on ws01 |
| ~4 h 14 m | Synced Domain Admin made `helpdesk.temp` **Entra Global Administrator** |
| 00:05 UTC | Last action. 23 findings (6 critical), **7,217 commands**, 722 scripts and payloads, **no implant** |

## Map each step to a detection

Part 1 doesn't say which rules fired at each step (that's due in Part 3). This table maps each step to the content in this repo that should catch it, so you can test your own coverage against the same chain.

| Step | Detect it with |
|---|---|
| Open backups folder read in ~30 s | SPL H03 / KQL K09 (machine-speed path bursts). The real fix is to close the path ([hardening](../response/hardening.md)) |
| Portal brute force through a Detection-mode WAF | **KQL K21 / SPL H17** (WAF access log, ≥100 auth requests a minute per IP) · KQL K02 for identity-side spray |
| SQL injection, ten web shells | Sigma `artex_webserver_spawns_shell`, SigmaHQ web shell rules · KQL K10, K20 · S1 S01, S12 |
| Password from a Kubernetes Secret, used for `svc_settle` | SigmaHQ `Kubernetes Secrets Enumeration` · S1 S09 (secret sweeps) |
| DCSync refused, then ESC1 certificate 46 min later | **KQL K22 / SPL H18** (DCSync attempt then cert pivot within 3 h) · SigmaHQ `Active Directory Replication from Non Machine Account` · KQL K18 |
| NTDS copy as SYSTEM through Azure Run Command on dc01 | KQL K17 / SPL H16 · SigmaHQ NTDS rules · Splunk `Ntdsutil Export NTDS` |
| Hidden backup share on fs01 | **KQL K24 / SPL H19** (bulk reads from non-default `$` shares, Event 5145) |
| Saved RDP credentials decrypted on ws01 | SigmaHQ `Credential Manager Access By Uncommon Applications`, `Access To Windows DPAPI Master Keys By Uncommon Applications` (both need SACL file auditing) |
| Synced Domain Admin makes `helpdesk.temp` Global Admin | **KQL K23** (privileged Entra role granted by an on-prem synced account) · KQL K04 |
| 7,217 commands over ~5 h | S1 S11 · Sentinel `AgenticOffensiveFrameworkToolBurst` |

**Self-hosted model blind spot.** ARTEX here used an attacker-hosted model, so "servers calling LLM APIs" hunts (KQL K14, Sentinel `AIModelApiTrafficFromServers`) would have seen nothing. Those hunts only help when an agent runs inside your network and uses a commercial API. Rely on the behaviour hunts above.

**Accounts it used, as patterns to hunt for:** a service account whose password sat in a Kubernetes Secret (`svc_settle`), a deploy service principal (`MizanPay-Deploy`), a PostgreSQL superuser, a Kubernetes service account token, and a temporary helpdesk account promoted to Global Admin. These are the lab's own names, not IOCs. Look for the same *kinds* of account in your estate.

## Takeaways for defenders

1. **Alerts came 3.5 minutes after the data left.** Your detection has to beat the first exfiltration, not just exist. Close open storage and backup paths first.
2. **More than 2,700 alerts and nothing blocked.** Detection-only controls (WAF Detection mode, EDR in detect mode) don't slow an agent. Pre-approve automated containment.
3. **Readable credentials did most of the damage** (5 of 6 criticals): Kubernetes Secrets, saved RDP credentials, over-broad service accounts.
4. **The cloud control plane is a path into AD.** Hunt for **Azure Run Command** against DCs and CAs (`Microsoft.Compute/virtualMachines/runCommand/action` in AzureActivity), and for synced privileged accounts making Entra role changes.
5. **AD CS abuse is in the agent's playbook.** Audit certificate templates (ESC1) and alert on certificates issued for privileged accounts.
6. **Agent guardrails aren't controls.** ARTEX ran 19 web searches (22:46–22:57 UTC) even though its brief said search was off. Enforce limits at the network: egress proxy and firewall rules.
7. **Test your telemetry before an incident.** The author's point: a logging gap you find afterwards stays a gap for that incident. Replay a chain like this one (or the community [ja1sh harness](https://github.com/ja1sh/artex-defense)) and check that every row in the table above produces a hit.
8. **It persists past refusals.** The refused DCSync didn't stop it. It found another route to Domain Admin within the hour. Treat a refused high-risk action as the start of an incident, not the end of one.

## What Part 2 adds (21 Dec 2026)

Part 2 walks through the intrusion step by step from ARTEX's own logs. Times are UTC, 6 to 7 Dec 2026.

- **Scale:** 67 agent sessions (41 workers, never more than three at once), 3,965 recorded tool calls and 6,680 files written, including 547 scripts and web shells. The main task made 3,312 model calls. Eight offensive tools came from public GitHub repositories.
- **No published exploit worked.** Every step used a misconfiguration, weak application code or a stolen credential.
- **The admin brute force never could have worked:** about 21,162 login attempts all failed because the login service was missing from the build. The agent didn't notice.
- **Web shell upload (19:36):** the portal blocked `.ashx` but not `.ASHX`. The app's managed identity then read three Key Vault secrets.
- **SYSTEM on web01 and dc01 (19:44 to 19:46):** through Azure Run Command, after local privilege escalation tools failed.
- **DCSync (20:55):** worked once it ran as SYSTEM on dc01, after three refusals.
- **Entra (23:00 to 23:24):** Global Administrator for `helpdesk.temp` and then for the compromised admin itself, plus **two new credentials on a vendor application**.
- **Kubernetes (23:06 to 23:58):** pushed an image over an existing tag in a registry that allowed anonymous writes, then found an admin kubeconfig on a file share.
- **Limits it broke:** the password-attempt cap, an excluded subnet and two reserved accounts from its brief. Its guardrails logged 28 denials, all for deletion or destruction, and didn't check those limits.
- **Exfiltration:** mostly back through the portal, with files staged on web01 and read through the agent's own handlers. Some went directly from Azure Storage and through Microsoft Graph.

**For defenders:** compare upload extensions case-insensitively, require authentication on container registries, and alert on Azure Run Command against domain controllers. After an incident, clean up the Global Admin grants, the added app credentials and any reset admin passwords, not just the hosts. KQL K04, K17, K22 and K23 cover the main steps.

Cruz also wrote about the broken limits for [Unit 42 (30 Dec 2026)](https://unit42.paloaltonetworks.com/what-using-artex-teaches-us-about-guardrails/). That post is tier 2 and is summarised in the [overview](../intel/overview.md#lab-evidence).

## Detection write-up of this dataset (dciftci, 22 Dec 2026)

A GitHub user, dciftci, published an [ARTEX Detection Report](https://dciftci.github.io/ai-artex-detection/) built on AIR-DS-2026-001, with credit to Renzon Cruz. It is tier 4 (no named author, no licence on the write-up), so we link to it and copy nothing. It walks the intrusion step by step and pairs each step with the log event and a query: 10 SPL, 9 KQL, 21 Cortex XQL, plus SigmaHQ mappings. The ones that add most to this repo's hunts:

- **SQL injection used as a shell:** stacked `UPDATE` statements in the portal query string, and `COPY artex_out FROM PROGRAM` writing command output into an `artex_out` scratch table that the agent read back through the same injection.
- **Scripted site walking:** the portal mapped at machine speed. Of 25,104 portal requests, 24,956 came as `curl/7.88.1`, 134 as `Python-urllib/3.12` and 13 as `HeadlessChrome/159.0.8154.6`.
- **AD CS:** anonymous NTLMv1 from the CA to the DC (NTLM Operational 4023) within seconds of a certificate being issued (Security 4887), then a user account logging on with a certificate for the first time.
- **Entra:** password-only ROPC sign-ins that skipped MFA, sign-ins continuing after lockout, secrets added to an existing app.

Its lab IPs, 10.x addresses, account and app names and hashes of public tools such as Mimikatz and the potato exploits are lab or generic artefacts, so none were imported.

## Status

- Part 2's article gives no public IPs, domains, user agents or hashes that we could see (the end of the page was cut off in our fetch). The agent transcript and tooling (dataset v1.1.0) are gated and CC BY-NC, so nothing was copied from the dataset.
- One value seen in this lab is in `iocs.csv`: the user agent `HeadlessChrome/159.0.8154.6` (low, hunt only). It is sourced to the ARTEX Dockerfile, which pins that Chromium build, with the dciftci write-up below as corroboration.
- Part 3 (labelled timeline, Sentinel alerts, detections, v1.2.0) is still marked "Coming soon". This repo's daily update watches for it.
