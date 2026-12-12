# Community projects (tier 4: review before use)

These open-source projects publish ARTEX intelligence or detections. They are **community-sourced**. Under this repo's [sourcing policy](../CONTRIBUTING.md#sourcing-policy) they don't count as authoritative. We use them to **find** vendor and government reports, and we only import a value after checking it in that original report. Nothing on this page has been copied into `iocs/` unless its original government or vendor source was checked.

_Reviewed 2026-12-12. Stars and activity were current on that date. Licences are as published by each project._

| Project | What it offers | Licence | How we used it | Notes |
|---|---|---|---|---|
| [ThreatDefence/agentic-attack-detections](https://github.com/ThreatDefence/agentic-attack-detections) | Biggest open set: more than 1,800 sourced indicators across about 20 agentic frameworks (ARTEX + AntiFox fork), KQL/Sigma/Suricata/Zeek/YARA/Splunk/Elastic, Entra/M365/Azure/AWS decoys | MIT | Led us to the Talos, ReversingLabs, Datadog, Wiz and Arctic Wolf reports, which we then checked and imported directly | A vendor, but self-published. Most rules come from reading code, without live runs (their own statement). Its decoy kit is worth deploying |
| [saiedatef/agentic-ioc-audit](https://github.com/saiedatef/agentic-ioc-audit) | Independent row-by-row audit of ThreatDefence's indicators against their cited sources | MIT | Cross-check. 354 of 394 values traced to their cited source | Flags 13 MS-SQL/Gh0st/XMRig rows tagged ARTEX on a single source. **We did not import those** |
| [ja1sh/artex-defense](https://github.com/ja1sh/artex-defense) | 7 behavioural Sigma rules, 5 correlations, offline purple-team replay harness with fixtures | MIT | Reference for behaviour rules and telemetry requirements | Checked against the archived original `Autumn-27/ARTEX` source. Not live-validated |
| [SakshamInABox/aof-ua-tracker](https://github.com/SakshamInABox/aof-ua-tracker) | User-agent catalogue for agentic offensive frameworks, tagged hard-coded / dynamic / unknown, with regexes | MIT | Cross-check of our UA list | Good warning that most agent UAs are dynamic. Prefer regexes and behaviour |
| [CipherCortex/artex-iocs](https://github.com/CipherCortex/artex-iocs) | Sourced IOC list with daily sweep, Shodan/Censys console pins, ASN and infrastructure analysis | MIT | Reference only | Separates confirmed IOCs from unconfirmed leads. Infrastructure clustering is useful for hunting |
| [Defensive-Networks/ARTEX_IOC_FEED](https://github.com/Defensive-Networks/ARTEX_IOC_FEED) | Ready-to-import lists for Cloudflare, Zscaler, Cato, Netskope, CrowdStrike, Defender, firewalls and DNS | MIT (code), see LICENSE-DATA | Reference only | Handy if you need vendor-specific import formats. Check what you block |
| [silexi/ai-pentest-agent-detection](https://github.com/silexi/ai-pentest-agent-detection) | Sigma/Suricata for HexStrike AI and ARTEX, **with lab-run results** | MIT | Reference only | Turkish with English summary. Behaviour layer: 3 or more attack tools from one source in 5 min, and LLM-API process launching attack tools within 10 min |
| [jsik22/anti-artex](https://github.com/jsik22/anti-artex) | ARTEX built from source and run in an isolated lab against Juice Shop. Tests public rules for detection and false positives | **No licence** | Link only (no licence means no reuse) | Korean. One of the few projects measuring other people's rules against real ARTEX traffic |
| [Renzon Cruz: ARTEX vs Mizan Chain](https://agenticir.si/research/artex-vs-mizan-chain) ([dataset](https://huggingface.co/datasets/r3nzsec/air-ds-2026-001-artex-mizan-chain)) | Full ARTEX run against a purpose-built Azure/AD/Entra/M365/k3s lab: about 401 GB of Sentinel, Defender, Elastic, PCAP, memory and disk data | CC BY-NC 4.0 (data, gated) | Summarised in [mizan-chain-lab.md](mizan-chain-lab.md) with credit. No data copied | The most realistic public end-to-end ARTEX telemetry. v1.0.0 has no labels or IOCs. Labelled timeline and detections are due in v1.2.0 |

## Using these responsibly

- Treat community indicators as **leads**. Before you alert or block, find the original report they cite.
- Check each project's licence before you copy content. Projects without a licence can only be linked.
- Report errors upstream. Several of these projects take issues and PRs.
