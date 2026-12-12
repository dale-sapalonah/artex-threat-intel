# Changelog

## 2026-12-12: Community review and tier-2 vendor expansion
- New tier-2 sources, each checked at the original: Cisco Talos/ReversingLabs official IOC list, ReversingLabs fork research, Datadog Security Labs (AWS), Wiz Research, Arctic Wolf Labs (AntiFox), CrowdStrike (South Korea finance).
- `sources.csv` gains a `tier` column (1 government, 2 major vendor, 3 source code, 4 community). IOCS.md shows the tier for each source.
- 2,571 new indicators, most of them 2,542 low-confidence Talos/RL ARTEX infrastructure IPs (largely exposed consoles) in the new hunt-only list `blocklists/ipv4-hunt-low.txt`. Also fork console titles and favicons (ScopeWeaver, LUCK, Raidlex, AntiFox), AWS and Cognito probe artifacts, more UAs.
- 3 new Sigma rules (w3wp writes aspx, web.config parsing, Azure Run Command). 4 SPL, 4 KQL and 1 S1 hunts (CloudWatch FilterLogEvents sweeps, Cognito self-signup, placeholder probe paths, Run Command, AD CS ESC1).
- New `community/` catalogue of 9 open-source ARTEX projects with licence and provenance notes, plus a summary of the ARTEX vs Mizan Chain Azure lab.
- Overview: forks, AWS behaviour, lab evidence.
- New behaviour-first guide `intel/how-to-detect-artex.md` (ARTEX is automation over known tools, not a C2 with its own signatures). README now leads with this framing.

## 2026-12-12: Initial release
- 236 indicators from FBI (FLASH 261113, PSA 261205), Microsoft (21 Oct, 6 Nov, 25 Nov), CrowdStrike, GTIG/Mandiant, SentinelOne, Sophos CTU, Huntress, Todyl (corroboration) and the ARTEX source code (@7faef393).
- Exports: CSV, JSON, STIX 2.1, MISP, blocklists.
- 12 Sigma, 6 YARA, 15 Suricata rules. 12 SPL, 16 KQL, 11 SentinelOne PowerQuery hunts.
- Threat overview, ATT&CK mapping, tool artifacts, IR playbook, hardening guide.
- Seed research came from an AI-generated package. Only claims confirmed in primary sources were kept.
