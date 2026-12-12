# ARTEX Threat Intel for Defenders

**Community threat intelligence, hunting queries and detection rules for intrusions driven by ARTEX, the open-source agentic AI penetration testing framework that state-aligned and criminal actors adopted in 2026.**

`TLP:CLEAR` · Last update: **2026-12-12** · 2,807 indicators (253 high/medium) · 15 Sigma · 6 YARA · 15 Suricata · 48 hunts (SPL, KQL, S1 PowerQuery)

> ARTEX uses no new exploits. It chains known weaknesses (exposed admin panels, leaked secrets, over-privileged cloud identities) **at machine speed**. Microsoft saw an actor go from first targeting to privileged access in under three hours. ASD saw domain-wide compromise within minutes. Treat the indicators here as tripwires, and build your durable defences on the behavioural hunts and the hardening guide.

## What's inside

| Folder | Contents |
|---|---|
| [`intel/`](intel/) | [Threat overview](intel/overview.md) (actors, campaigns, gaps) · [ATT&CK mapping](intel/attack-mapping.md) · [Tool artifacts from the ARTEX source code](intel/tool-artifacts.md) |
| [`iocs/`](iocs/) | [`iocs.csv`](iocs/iocs.csv) (source of truth) · [`IOCS.md`](iocs/IOCS.md) (readable, defanged) · `iocs.json` · `stix2.json` (STIX 2.1) · `misp-event.json` · [`blocklists/`](iocs/blocklists/) · [`sources.csv`](iocs/sources.csv) |
| [`hunting/splunk/`](hunting/splunk/) | 16 SPL hunts (CIM data models plus raw sourcetypes) |
| [`hunting/kql/`](hunting/kql/) | 20 KQL hunts for Microsoft Sentinel and Defender XDR, including a live IOC loader via `externaldata` |
| [`hunting/sentinelone/`](hunting/sentinelone/) | 12 SentinelOne PowerQuery (S1QL v2) hunts |
| [`detections/sigma/`](detections/sigma/) | 15 Sigma rules: user agents, webshells, web/DB-to-shell, marker commands, BLOODALCHEMY sideload, masquerading, egress, tunnels, SQL Agent |
| [`detections/yara/`](detections/yara/) | ARTEX Go binaries, deployment files, JSP probe shells, marker scripts, known campaign hashes |
| [`detections/suricata/`](detections/suricata/) | Inbound UA/webshell, outbound ARTEX console beacons, C2 DNS/SNI, console TLS cert and page title |
| [`community/`](community/) | Catalogue of open-source ARTEX projects (tier 4, reviewed with licence notes) · [Mizan Chain Azure lab summary](community/mizan-chain-lab.md) |
| [`response/`](response/) | [Incident response playbook](response/incident-response.md) · [Hardening guide](response/hardening.md) |

## Quick start

- **Hunt now:** run the hunts in `hunting/` over the window from **2026-08-01** to today. Start with web/DB servers spawning shells, sign-ins from IOC IPs, and credentials added to apps.
- **Feed your tools:** import `iocs/stix2.json` (TIP/TAXII) or `iocs/misp-event.json` (MISP), or point Sentinel `externaldata` at the raw `iocs.csv`.
- **Block with care:** most IPs are proxies or VPNs that **may be reassigned** (FBI). Blocklists include only high and medium confidence values. `ipv4-hunt-low.txt` holds about 2,500 exposed-console IPs, for hunting only. Dual-use services (webhook.site, LLM APIs) are monitor-only.
- **Rule out your own pentest first:** ARTEX is dual-use. Legitimate testers may identify themselves as `ARTEX-Assessment/1.0 (engagement=…)`.

## Sources

All content traces to government advisories, major security vendors, or the ARTEX source code. See [`iocs/sources.csv`](iocs/sources.csv) and the [sourcing policy](CONTRIBUTING.md#sourcing-policy). Primary references:

- FBI FLASH-20261113-001 · FBI PSA I-120526-PSA · NCSC (24 Nov 2026) · ASD's ACSC
- Microsoft Threat Intelligence (21 Oct, 6 Nov, 25 Nov 2026)
- CrowdStrike (VAPOR PANDA, 29 Oct 2026) · Google Threat Intelligence Group / Mandiant (30 Oct 2026)
- SentinelOne (13 Nov 2026) · Sophos CTU (Nov 2026) · Huntress (7 Dec 2026)
- Cisco Talos and ReversingLabs IOC list · ReversingLabs (forks) · Datadog Security Labs · Wiz Research · Arctic Wolf Labs · CrowdStrike (South Korea finance)
- ARTEX source: [BaaRai/ARTEX](https://github.com/BaaRai/ARTEX) @ `7faef393`

## Status and caveats

- Rules are `experimental`. The YARA, Sigma and Suricata rules have been syntax-checked but **not yet tested against live ARTEX telemetry**. Test them in your environment before you alert or block on them.
- Field names vary between deployments. Adjust index, sourcetype and table names to yours.
- This repo is updated regularly as new primary reporting appears. See [CHANGELOG.md](CHANGELOG.md).

## License

Content is licensed under [CC BY 4.0](LICENSE). Use it, adapt it and share it, with attribution. Detection logic is provided as-is, with no warranty.
