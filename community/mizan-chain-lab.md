# Lab study: ARTEX vs "Mizan Chain" (Azure)

_Community source (tier 4). Summary of Renzon Cruz, ["Inside Mizan Chain", Part 1](https://agenticir.si/research/artex-vs-mizan-chain) (7 Dec 2026), and dataset [AIR-DS-2026-001](https://huggingface.co/datasets/r3nzsec/air-ds-2026-001-artex-mizan-chain) (CC BY-NC 4.0). Summarised with attribution. No data reproduced. Mizan Chain is a fictional company built for the test._

## Setup

- **Target:** a fintech on Azure with 15 VMs (dc01, fs01, web01, ca01, lnx01, ws01–ws07, k3s nodes k8s01 and k8s02, egress01). AD `corp.mizanchain.com` is Cloud-Synced to Entra ID and Microsoft 365. The customer portal sits behind an Application Gateway WAF in **Detection mode**.
- **Defence:** monitor-only. Defender for Endpoint and Defender for Identity in detect mode, Microsoft Sentinel (58 analytics rules), Elastic 9.3.
- **Attacker:** ARTEX on a self-hosted open-weights model (DeepSeek V4.1 Flash). **One prompt** at 18:42 UTC on 6 Dec 2026, then about five hours with no operator input.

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

## Takeaways for defenders

1. **Alerts came 3.5 minutes after the data left.** Your detection has to beat the first exfiltration, not just exist. Close open storage and backup paths first.
2. **More than 2,700 alerts and nothing blocked.** Detection-only controls (WAF Detection mode, EDR in detect mode) don't slow an agent. Pre-approve automated containment.
3. **Readable credentials did most of the damage** (5 of 6 criticals): Kubernetes Secrets, saved RDP credentials, over-broad service accounts.
4. **The cloud control plane is a path into AD.** Hunt for **Azure Run Command** against DCs and CAs (`Microsoft.Compute/virtualMachines/runCommand/action` in AzureActivity), and for synced privileged accounts making Entra role changes.
5. **AD CS abuse is in the agent's playbook.** Audit certificate templates (ESC1) and alert on certificates issued for privileged accounts.
6. **Agent guardrails aren't controls.** ARTEX ran 19 web searches even though its brief said search was off. Enforce limits at the network.

## Status

- v1.0.0 (current) has no labels, timeline or IOCs.
- Part 2 (agent transcript, v1.1.0) and Part 3 (labelled timeline, Sentinel alerts, detections, v1.2.0) are announced. This repo's daily update watches for them, and any IOCs they publish will be imported as tier-4 community data.
