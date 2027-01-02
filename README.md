# ARTEX Threat Intel for Defenders

**Community threat intelligence, hunting queries and detection rules for intrusions driven by ARTEX, the open-source agentic AI penetration testing framework that state-aligned and criminal actors adopted in 2026.**

`TLP:CLEAR` · Last update: **2027-01-02** · 3,561 indicators (767 high/medium) · 36 Sigma (+25 upstream SigmaHQ) · 10 YARA · 50 Suricata · 121 hunts (SPL, KQL, S1 PowerQuery) + 6 upstream Sentinel · [tested upstream content](detections/TESTED-UPSTREAM.md)

## Read this first: ARTEX is not a C2 framework

**Unlike Cobalt Strike or Sliver, ARTEX has no beacon, jitter, malleable profile or implant of its own to fingerprint** (three [forks](intel/tool-artifacts.md#forks-with-a-built-in-implant-neuroartex-pojun-and-artex-strike) do). It is an AI orchestration layer that drives **existing, well-known tools** (nmap, curl, ffuf, nuclei, sqlmap, PowerShell, bash) **at machine speed**, and sometimes C2 frameworks the operator brings along, such as AdaptixC2, vshell or BLOODALCHEMY. It uses no new exploits. It chains known weaknesses faster than people can: Microsoft saw first targeting reach privileged access in under three hours, and ASD saw domain-wide compromise within minutes.

So the priority order in this repo is:

1. **Behavioural analytics.** Look for speed, bursts, high error rates with mutating retries, web or DB servers spawning shells, secret sweeps, identity fan-out, credential-then-role changes, and server egress to LLM APIs or webhook.site. These still work when the operator forks the tool, swaps the model or rotates IPs.
2. **Indicators.** IPs, domains and hashes still pay off. Many operators are sloppy or low-skill, or run from disposable or bulletproof hosts they don't bother to hide, so infrastructure gets reused across victims.
3. **ARTEX tool artifacts.** Default user agents, `artex-probe-*` files and console fingerprints make good tripwires. A hit is near-certain, but a miss proves nothing.

**Start with [How to detect ARTEX](intel/how-to-detect-artex.md)**, which maps every behaviour to the hunts and rules in this repo.

## What's inside

| Folder | Contents |
|---|---|
| [`intel/`](intel/) | **[How to detect ARTEX](intel/how-to-detect-artex.md)** (behaviour-first guide) · [Threat overview](intel/overview.md) (actors, campaigns, gaps) · [ATT&CK mapping](intel/attack-mapping.md) · [Tool artifacts from the ARTEX source code](intel/tool-artifacts.md) |
| [`iocs/`](iocs/) | [`iocs.csv`](iocs/iocs.csv) (source of truth) · [`IOCS.md`](iocs/IOCS.md) (readable, defanged) · `iocs.json` · `stix2.json` (STIX 2.1) · `misp-event.json` · [`blocklists/`](iocs/blocklists/) · [`sources.csv`](iocs/sources.csv) |
| [`hunting/splunk/`](hunting/splunk/) | 39 SPL hunts (CIM data models plus raw sourcetypes) |
| [`hunting/kql/`](hunting/kql/) | 55 KQL hunts for Microsoft Sentinel and Defender XDR, including a live IOC loader via `externaldata`. Plus 6 MIT Sentinel community hunts in [`upstream-microsoft-sentinel/`](hunting/kql/upstream-microsoft-sentinel/) |
| [`hunting/sentinelone/`](hunting/sentinelone/) | 24 SentinelOne PowerQuery (S1QL v2) hunts |
| [`detections/sigma/`](detections/sigma/) | 36 Sigma rules: user agents, KESTREL fork files on Linux, implants built into ARTEX forks, ARTEX built-in probe strings and callback host names, `artx-` Kubernetes objects and Linux persistence, FleetAgent WinWatchdog persistence, Zoom WINMM sideload, ARTEX-prefixed ASPX files, AWS CloudTrail artex/artx names, zz<intent> artifact names, DEUTZ updater supply chain, ZQAgent dbus masquerade, webshells, NemesIIS exploit markers, web/DB-to-shell, marker commands, BLOODALCHEMY sideload, masquerading, egress, tunnels, SQL Agent. Plus 25 SigmaHQ rules (DRL 1.1) in [`upstream-sigmahq/`](detections/sigma/upstream-sigmahq/). **[Tested, free upstream content](detections/TESTED-UPSTREAM.md)**: Splunk lab-matched and unit-tested detections, SigmaHQ, Elastic, Microsoft |
| [`detections/yara/`](detections/yara/) | ARTEX Go binaries, deployment files, JSP probe shells, marker scripts, known campaign hashes |
| [`detections/suricata/`](detections/suricata/) | Inbound UA/webshell, outbound ARTEX console traffic (update checks, search headers), C2 DNS/SNI, console TLS cert and page title |
| [`community/`](community/) | Catalogue of open-source ARTEX projects (tier 4, reviewed with licence notes) · [7 copied Sentinel and Defender XDR rules](hunting/kql/upstream-artex-beta-detections/) · [Mizan Chain Azure lab summary](community/mizan-chain-lab.md) |
| [`response/`](response/) | [Incident response playbook](response/incident-response.md) · [Hardening guide](response/hardening.md) |

## Quick start

- **Hunt now:** run the behavioural hunts first (SPL H03/H04, KQL K04/K10, S1 S01/S11), then sweep IOCs from **2026-08-01** to today.
- **Feed your tools:** import `iocs/stix2.json` (TIP/TAXII) or `iocs/misp-event.json` (MISP), or point Sentinel `externaldata` at the raw `iocs.csv`.
- **Block with care:** most IPs are proxies or VPNs that **may be reassigned** (FBI). Blocklists include only high and medium confidence values. `ipv4-hunt-low.txt` holds about 2,500 exposed-console IPs, for hunting only. Dual-use services (webhook.site, LLM APIs) are monitor-only.
- **Rule out your own pentest first:** ARTEX is dual-use. Legitimate testers may identify themselves as `ARTEX-Assessment/1.0 (engagement=…)`.

## Sources

All content traces to government advisories, major security vendors, or the ARTEX source code. See [`iocs/sources.csv`](iocs/sources.csv) and the [sourcing policy](CONTRIBUTING.md#sourcing-policy). Primary references:

- FBI FLASH-20261113-001 · FBI PSA I-120526-PSA · FBI Countershift 01 guides (8 and 15 Dec 2026) · CISA (30 Nov 2026) · [CISA ARTEX Sigma rule 261455](https://github.com/cisagov/Detection_Rules/blob/develop/Sigma_Rules/2026/ARTEX/CISA_SIGMA_261455_r1v1_ARTEX_TLP_CLEAR) (25 Nov, modified 2 Dec 2026) · NCSC (24 Nov 2026) · ASD's ACSC
- Canadian Centre for Cyber Security (25 Oct, 5 Nov and 21 Nov 2026) · CERT-EU (5 Nov and 16 Dec 2026) · Swiss NCSC (24 Nov and 16 Dec 2026) · BSI (26 Nov 2026) · Dutch NCSC (27 Nov 2026) · Swedish NCSC (27 Nov 2026) · Singapore Police Force and CSA (27 Dec 2026) · NYDFS (21 Nov 2026) · JPCERT/CC (14 and 22 Dec 2026) · EU CSIRTs Network (16 Dec 2026) · NCSC-FI (4 Dec 2026)
- Microsoft Threat Intelligence (21 Oct, 6 Nov, 25 Nov 2026) · Microsoft Security Research (DEUTZ updater supply chain, 14 Dec 2026; Hounded, 21 Dec 2026; operators' agent conversations, 23 Dec 2026) · Microsoft Threat Intelligence on Storm-3429 (22 Dec 2026) · Microsoft DART containment guidance (14 Dec 2026)
- CrowdStrike (VAPOR PANDA, 29 Oct 2026) · Google Threat Intelligence Group / Mandiant (30 Oct 2026)
- SentinelOne (13 Nov 2026) · Sophos CTU (Nov 2026) · Sophos X-Ops NemesIIS (9 Dec 2026) · Huntress (7 Dec 2026) · CrowdStrike leadership guidance (9 Dec 2026) and Falcon detection post (30 Dec 2026)
- Palo Alto Networks Unit 42 (11 Nov 2026; timely briefs: exposed APIs and IdP probing, 30 Oct 2026; Inception / CL-CRI-1331 brief, 15 Dec 2026; agent prompts brief, 21 Dec 2026; agentic framework defence guide, 21 Dec 2026; guardrail lab test, 30 Dec 2026)
- Zscaler ThreatLabz (14 and 21 Oct 2026; Cairn, 9 Dec 2026) · Check Point Research (5 Nov, 16 Dec 2026) · Recorded Future Insikt Group (16 Oct, 1 and 8 Dec 2026) · F5 Labs (23 Nov 2026) · Elastic Security Labs (13 Nov, 28 Dec 2026) · SentinelOne lab study (17 Dec 2026) · Trend Micro (2 Dec 2026) · Shadowserver (25 Nov 2026)
- Amazon Threat Intelligence (MadPot, 13 Nov 2026) · AWS WAF (17 Dec 2026) · Okta Threat Intelligence (17 Dec 2026) · SpyCloud Labs (3 Dec 2026) · GMO Cybersecurity (19 Oct 2026) · Bitdefender (10 Dec 2026) · Cloudflare (13 Nov, 22 Dec 2026) · CrowdStrike identity guidance (23 Dec 2026) · Kaspersky (29 Dec 2026)
- Cisco Talos and ReversingLabs IOC list · ReversingLabs (forks; NukeRAT, late Dec 2026; 2026 year recap) · MITRE ATT&CK S9069 (22 Dec 2026) · Datadog Security Labs · Wiz Research (22 Oct, 23 Nov 2026) · Arctic Wolf Labs (Nov to 16 Dec 2026) · AhnLab ASEC (14 Oct 2026) · Censys (5 Nov 2026) · CrowdStrike (South Korea finance)
- ARTEX source: [BaaRai/ARTEX](https://github.com/BaaRai/ARTEX) @ `ad8d12f8` (artifacts re-verified 13 Dec 2026), v0.7.2 additions @ `1418228f`, v0.7.3 additions @ `13afe834` · ScopeWeaver fork: [cskwork/scopeweaver](https://github.com/cskwork/scopeweaver) @ `798e39f6` · FORANG fork: [f0ran9/forang](https://github.com/f0ran9/forang) @ `aa2bfa02` · Pojun fork: [chu0119/pojun](https://github.com/chu0119/pojun) @ `7bd23d7e` · YUELuo fork: [2561769445/ycode-attack-kill](https://github.com/2561769445/ycode-attack-kill) @ `8e81c419` · Apollo ARTEX / Olho de Zeus fork: [Alisson-cardozo/APOLLO-ARTEX](https://github.com/Alisson-cardozo/APOLLO-ARTEX) @ `c441a5f5` · [KESTREL](https://github.com/blackfoxxx/kestrel) @ `5db84738` · [PenX](https://github.com/burakkocer/PenX) @ `ae637ee3` · [ARTIFEX](https://github.com/sebastianmkk/ARTIFEX) @ `a86f3cf5` · [Elenxa](https://github.com/Aporixa/elenxa) @ `5c77a72b` · NeuroArtex fork: [JoasASantos/NeuroArtex](https://github.com/JoasASantos/NeuroArtex) @ `e2861742` · Artex Strike fork: [JaewonB37/Artex-Strike](https://github.com/JaewonB37/Artex-Strike) @ `c99a1903` · Kaiyang fork: [3169417664/kaiyang](https://github.com/3169417664/kaiyang) @ `154098d1` · RuoJi6 fork: [RuoJi6/ARTEX](https://github.com/RuoJi6/ARTEX) @ `8f7e6fa9` · AutoAR: [h0tak88r/AutoAR](https://github.com/h0tak88r/AutoAR) @ `f89c2405`

## Status and caveats

- Rules are `experimental`. The YARA, Sigma and Suricata rules have been syntax-checked but **not yet tested against live ARTEX telemetry**. Test them in your environment before you alert or block on them.
- Field names vary between deployments. Adjust index, sourcetype and table names to yours.
- This repo is updated regularly as new primary reporting appears. See [CHANGELOG.md](CHANGELOG.md).

## License

Content is licensed under [CC BY 4.0](LICENSE). Use it, adapt it and share it, with attribution. Detection logic is provided as-is, with no warranty.
