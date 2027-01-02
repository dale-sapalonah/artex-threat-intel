# Changelog

## 2027-01-02: Four sources missed by earlier sweeps, none with indicators
- **Canadian Centre for Cyber Security, 2 new tier 1 sources:** its [agentic AI threat bulletin](https://www.cyber.gc.ca/en/guidance/cyber-threat-bulletin-agentic-artificial-intelligence-accelerating-cyber-attacks) (`CCCS-20261025`, 25 Oct), which names ARTEX through Microsoft's Storm-0940 report, and the [National Cyber Threat Assessment 2027-2028](https://www.cyber.gc.ca/en/guidance/national-cyber-threat-assessment-2027-2028) (`CCCS-NCTA-20261105`, issued 5 Nov, current to 25 Nov), which lists ARTEX among offensive AI frameworks in active use. Neither has Canadian incident data or indicators.
- **Recorded Future, [8 Dec](https://www.recordedfuture.com/blog/agentic-offensive-framework-risk-lists)** (`RF-20261208`, tier 2): ARTEX was about two in three hosts with a validated framework panel in November. Its four new risk lists are for customers only.
- **ReversingLabs, [2026 Wrapped](https://www.reversinglabs.com/blog/cyberattacks-and-trends-that-defined-2026)** (`RL-2026WRAPPED`, tier 2, undated, no earlier than 14 Dec): 184 ARTEX programs across 11 families and 969 live consoles. The post gives no date or method for the console count.
- `intel/overview.md` and its gaps list updated. No indicators or detections changed.
- **Still not imported:** Hunt.io (21 Dec) and Acronis (21 Dec). No tier 1 to 3 source repeats their values yet; only the press and a Cloud Security Alliance note that summarises Hunt.io.
- Counts: 3,561 indicators, 767 high/medium (unchanged by this update).

## 2027-01-02: Kaiyang web shell traffic, the RuoJi6 fork's hidden user agents, and AutoAR
- **No new tier 1 or tier 2 report** with ARTEX findings of its own turned up since the 1 January update (PR 32). Everything below comes from source code (tier 3), which was read and never run. We found no public report tying Kaiyang or AutoAR to an attack.
- **[Kaiyang](https://github.com/3169417664/kaiyang/tree/154098d1d03914094e9b6cbbf1c4f92ed6eab9e2) (`KAIYANG-SRC`), read again more closely.** On 28 December we listed only its probe user agent. It also sends `Mozilla/5.0 (KAIYANG)` with every command to a web shell it has registered, and checks those shells with `echo kaiyang_probe_<16 hex>`. Either one in your logs points to a web shell on that server. It also carries the implant code it took from Pojun, which PR 32 covers.
- **New source: [RuoJi6/ARTEX](https://github.com/RuoJi6/ARTEX/tree/8f7e6fa9c33fc1d472afeecfa9d05f1651e57bec) (`RUOJI6-SRC`),** a fork with its own releases. Since v0.3.30 (14 Nov) it sends a random choice of 20 ordinary browser user agents, so user-agent rules miss it. When an operator turns on Basic authentication, the console answers `X-Artex-Auth: basic`. That header was left out on 29 December because it is not in the main ARTEX code. This fork is where it comes from.
- **New source: [AutoAR](https://github.com/h0tak88r/AutoAR/tree/f89c2405e7ff9d91269b540361704fad0a6abf0c) (`AUTOAR-SRC`),** a bug bounty platform that bundles a modified copy of ARTEX. It has legitimate users, so its user agents are medium confidence.
- **14 new indicators:** 6 from Kaiyang, 4 from RuoJi6, 4 from AutoAR. 9 high, 5 medium.
- **Detections:** new Suricata 9926056 to 9926058, KQL K55 and SPL H42 (one source switching browser user agents while it scans). Kaiyang and AutoAR strings added to Sigma `artex_user_agent`, KQL K09 and SPL H02; `kaiyang_probe_` added to Sigma `artex_marker_commands`, KQL K11, SPL H05 and the matching S1 hunt. All 39 Suricata rules load in 7.0.3, and the three new ones fired on traffic we made up to match and stayed quiet on near misses. The Sigma rules and hunts were not run on live data.
- **ARTEX source** checked at `020c62d` (1 Jan): only documentation changed since 31 December. No release since v0.7.3.
- **Community:** Mizan Chain Part 3 is still "Coming soon".
- **Not imported:** HarfangLab (18 Dec) could not say which framework was used in its four cases. Nextron's 16 Dec study of open directories is from a smaller vendor. Kroll (1 Dec) and Flashpoint (23 Nov) repeat other vendors' ARTEX findings. CSIRT Panama's 30 Dec advisory still can't be read.
- Counts: 3,561 indicators, 767 high/medium (was 3,547 and 753 after the 1 Jan update).

## 2027-01-01: Three ARTEX forks ship their own implant; Unit 42 and CrowdStrike posts of 30 Dec
- **Three ARTEX forks have a built-in implant, which ARTEX itself does not.** We read the source code of [NeuroArtex](https://github.com/JoasASantos/NeuroArtex/tree/e2861742217a946e3345b0be8e3b62a74d567656) (`NEUROARTEX-SRC`) and [Artex Strike](https://github.com/JaewonB37/Artex-Strike/tree/c99a1903b127e79b9c38161eb689f8012e449cd1) (`ARTEXSTRIKE-SRC`), both tier 3 and new here. Pojun has the same implant as Artex Strike, and we missed it on 27 Dec. We found no public report of any of the three in an attack. The README and the detection guide said ARTEX has no beacon to look for; both now name this exception.
- **New tier 2 source:** Unit 42, [30 Dec](https://unit42.paloaltonetworks.com/what-using-artex-teaches-us-about-guardrails/) (`UNIT42-20261230`). In a lab run, ARTEX noted three limits in its prompt and broke all of them. It kept trying one account for 1 hour 44 minutes after it locked. No indicators.
- **New tier 2 source:** CrowdStrike, [30 Dec](https://www.crowdstrike.com/en-us/blog/stop-agentic-offensive-frameworks-falcon-platform/) (`CS-20261230`). A product post with some first-hand detail: public web servers are the most common target, and one agent went from a web server to requesting cloud tokens in under 15 minutes. No indicators.
- **ARTEX source** checked at [`435500e8`](https://github.com/BaaRai/ARTEX/tree/435500e89969469a6911544cfdf1ad35f1692833) (31 Dec, `ARTEX-SRC-20261231`): no release since v0.7.3. Its OAuth check now sends `web+artex` as a `redirect_uri` scheme, which stands out in an identity provider's logs.
- **14 new indicators:** 5 from NeuroArtex, 8 from Artex Strike (one shared with Pojun) and 1 from ARTEX. 13 high, 1 medium.
- **Detections:** new Sigma `artex_fork_builtin_implant`, YARA `ARTEX_Fork_BuiltIn_Implant_Script`, Suricata 9926052 to 9926055, KQL K54, SPL H41, S1 S24. The web shell marker `artex-strike_probe_` is added to Sigma `artex_marker_commands`, KQL K11, SPL H05 and the matching S1 hunt. All 40 Suricata rules load in 7.0.3. The four new ones fired on traffic we made up to match and stayed quiet on near misses, and the YARA rule matches the implant scripts in all three repositories. The Sigma rules and hunts were not run on live data.
- **Community:** Mizan Chain Part 3 is still "Coming soon".
- **Not imported:** CSIRT Panama's [30 Dec ARTEX advisory](https://cert.pa/?p=6674) is tier 1, but the site could not be read, so nothing is cited from it. 25 more file hashes from Security Joes (31 Dec, posted on X) are from a smaller vendor. QiAnXin's 30 Dec analysis of an ARTEX console could not be opened. n0debreak's code review of ARTEX (reported 30 Dec) is community work with no indicators.
- Counts: 3,547 indicators, 753 high/medium (was 3,533 and 739 after the 31 Dec update).

## 2026-12-31: ARTEX v0.7.3 can run its own callback server
- **ARTEX [v0.7.3](https://github.com/BaaRai/ARTEX/tree/13afe834033e8f46014b60936cf97fd27581476d) was released on 30 Dec** (`ARTEX-SRC-v073`, tier 3, source code read only). Nobody has reported it in an attack yet. What changes for defenders:
  - It can run its own DNS and HTTP callback server on the operator's domain, so hunts for Interactsh and other public services miss it. It is off by default. The names keep a fixed shape: `oob-<32 hex>.<domain>` and `/oob/oob_<32 hex>`.
  - New GraphQL and OAuth/OIDC checks send `zqkvxwjqpzk` and `redirect-check.invalid` to targets, whatever the user agent.
  - `artex-health-check` and `artex-proxy-check`, listed here since 26 Dec, are now in a release. So is `ARTEX-cve-lookup`, now added as an indicator.
- **New tier 3 source:** the source code of [Apollo ARTEX, renamed Olho de Zeus on 30 Dec](https://github.com/Alisson-cardozo/APOLLO-ARTEX/tree/c441a5f535e2add7be62ea509c7f3bf7e87bf7b2) (`APOLLO-SRC`), a Portuguese-language ARTEX fork. jusso-dev's community user agent list pointed us to it. We found no public report of it in an attack.
- **10 new indicators:** 7 from ARTEX v0.7.3, 3 from the fork. 7 high, 3 medium.
- **Detections:** new Sigma `artex_builtin_probe_strings` and `artex_oob_dns_callback`, Suricata 9926047 to 9926051, KQL K52 and K53, SPL H40, S1 S23. The fork's user agent is added to Sigma `artex_user_agent`, KQL K09 and SPL H02. All 41 Suricata rules load in 7.0.3, and the five new ones fired on traffic we made up to match and stayed quiet on near misses. The Sigma rules and hunts were not run on live data.
- **No new tier 1 or tier 2 report** with ARTEX findings of its own turned up since the 30 Dec update (PR 30).
- **Community:** Mizan Chain Part 3 is still "Coming soon". MITRE's data was last changed on 23 Dec.
- **Not imported:** 26 file hashes and `darkrelay.stream` from Security Joes (29 and 30 Dec; smaller vendor, posted on X). Fortinet's [ARTEX outbreak alert](https://fortiguard.fortinet.com/outbreak-alert/artex) (27 Dec) collects other vendors' reports and lists no indicators. The user agent `xz-enrich/1.0` is only reported by offensive.agency.
- Counts: 3,533 indicators, 739 high/medium (was 3,523 and 729 after the 30 Dec update).

## 2026-12-30: Check Point's FleetAgent details, Elastic's three-framework server, KESTREL and three more forks
- **New tier 2 source:** Elastic Security Labs, [28 Dec](https://www.elastic.co/security-labs/threat-command/cyberstrikeai-aws-intrusion-infrastructure) (`ELASTIC-20261228`). Two servers behind an AWS intrusion each ran ARTEX, CyberStrikeAI and PentAGI. Elastic can't say which tool made the AWS requests, so `43.240.29.11` and `43.240.29.28` are low confidence, for past logs only.
- **Tier 2 sources missed by earlier sweeps:**
  - Check Point, [16 Dec](https://research.checkpoint.com/2026/one-exploit-many-actors-inside-the-first-34-hours-of-cve-2026-142748-attacks-on-iis/) (`CHECKPOINT-20261216`): the same FleetAgent V8 file eSentire reported, plus an antivirus killer and more persistence. `C:\ProgramData\winsvc.exe` and `WinWatchdog` move from medium to high.
  - Cloudflare, [13 Nov](https://blog.cloudflare.com/adapting-to-ai-penetration-testing-orchestrators/) (`CLOUDFLARE-20261113`): Worker scripts named `artex-*` in a customer's account. Its [22 Dec product post](https://blog.cloudflare.com/autonomous-waf/) (`CLOUDFLARE-20261222`) confirms ARTEX activity but has no indicators. Cloudflare is not named in CONTRIBUTING's tier 2 list, so check you agree with the rating.
  - CrowdStrike, [23 Dec](https://www.crowdstrike.com/en-us/blog/artex-has-called-in-your-access-debt/) (`CS-20261223`): identity guidance, no indicators.
- **New tier 2 source, guidance only:** Kaspersky, [29 Dec](https://www.kaspersky.com/blog/securing-against-autonomous-hacking-artex-cyberstrikeai-pentagi-2027/58966/) (`KASPERSKY-20261229`).
- **New tier 4 source, context only:** Frappe, [28 Dec](https://frappe.io/blog/frappe-cloud/security-incident-23-12-2026) (`FRAPPE-20261228`). The breached company names ARTEX "or a modified version of it". Its two attacker IPs are in the overview but not in the IOC files, because no tier 1 or 2 source has them.
- **New tier 3 sources:** the source code of four ARTEX forks, KESTREL, PenX, ARTIFEX and Elenxa. KESTREL writes to victim hosts under fixed names. The AOF User-Agent Tracker, through jusso-dev's list, pointed us to them. We found no public report of any of them in an attack.
- **33 new indicators:** 2 IPs, 5 FleetAgent file and task names, 3 Worker name patterns, and 23 values from fork code (two of them from Pojun, missed on 27 Dec). 26 high, 4 medium, 3 low.
- **Detections:** new Sigma `kestrel_fork_victim_files`, YARA `KESTREL_ARTEX_Fork_LD_PRELOAD_Probe`, Suricata 9926045 and 9926046, SPL H39. Fork strings added to Sigma `artex_user_agent` and `artex_marker_commands`, KQL K09, K11 and K12, SPL H02 and H05, S1 S02 and S04. FleetAgent names added to Sigma `fleetagent_winwatchdog_persistence`, KQL K43, SPL H33, S1 S20. All 38 Suricata rules load in 7.0.3, and the YARA rule matches the library in KESTREL's repository. The hunts were not run on live data.
- **ARTEX source** checked at `50bf950` (29 Dec): still v0.7.2, no new user agents. `X-ARTEX-Replay-Nonce`, listed elsewhere as an ARTEX header, is stripped before requests leave the operator's host.
- **Community:** RansomLook's OffensiveAgency added to the catalogue. Mizan Chain Part 3 is still "Coming soon". MITRE's S9069 entry is unchanged (version 1.0).
- **Not imported:** Check Point's other hashes and its IP list (not tied to ARTEX one by one). Security Joes (28 Dec) and CrowdSec (28 Dec) are smaller vendors. The Hermite and ALKAID user agents could not be confirmed in current public code. Ivanti's advisory still can't be read.
- Counts: 3,523 indicators, 729 high/medium (was 3,490 and 699).

## 2026-12-29: Suricata rules checked in CI, MITRE listed as tier 2
- **CI:** the `validate` check now loads every file in `detections/suricata/` with `suricata -T`. It fails on rules that don't parse, duplicate SIDs and unknown classtypes. This only checks that rules load, not that they match ARTEX traffic.
- **Sourcing policy:** `CONTRIBUTING.md` and the research routine now list MITRE ATT&CK as tier 2, which is how `MITRE-S9069` was already rated. No indicators changed.

## 2026-12-29: Singapore advisory, Orlando Health, and the YUELuo fork
- **New tier 1 source:** Singapore Police Force and Cyber Security Agency, [AD-2026-021, 27 Dec](https://www.csa.gov.sg/alerts-and-advisories/advisories/ad-2026-021/) (`CSASG-20261227`). It names ARTEX in recent breaches of Singapore organisations. No indicators.
- **Tier 1 source missed by earlier sweeps:** Sweden's NCSC, [27 Nov](https://www.ncsc.se/sv/aktuellt/ai-assisterade-cyberangrepp/) (`NCSCSE-20261127`). No indicators.
- **New tier 4 source, context only:** Orlando Health's [incident updates](https://www.orlandohealth.com/updates) (`ORLANDOHEALTH-20261223`). The hospital group names Artex as the tool it was defending against. No indicators.
- **New tier 3 source:** the source code of [YUELuo](https://github.com/2561769445/ycode-attack-kill) (`YUELUO-SRC`, commit `8e81c419`), an ARTEX fork. jusso-dev's community user agent list pointed us to it. We found no public report of it in an attack.
- **4 new indicators, all high, all from the YUELuo code:** user agents `Moonfall-recon/1.0` and `YCode-recon/0.3`, a console page title and the Docker image `ruoji6/yueluo`. Neither user agent contains `artex`, so our rules missed them until now.
- **Detections:** both user agents added to Sigma `artex_user_agent`, KQL K09 and SPL H02, plus new Suricata 9926044. All 36 Suricata rules load in 7.0.3. Nothing was run on live data.
- **ARTEX source** checked at `87ef47ef` (28 Dec): still v0.7.2, no new user agents.
- **Community:** Part 2 of the sentinel.blog ARTEX series noted in the catalogue. Mizan Chain Part 3 is still "Coming soon".
- **Not imported:** James Brine's honeypot IP `37.202.86.86` and Security Joes' claim that an ARTEX cluster swept VMware vCenter servers for CVE-2026-123890 (both community or smaller vendor, 27 and 28 Dec). Ivanti's advisory still can't be read. The PaperCut zero-day notices do not name ARTEX.
- Counts: 3,490 indicators, 699 high/medium (was 3,486 and 695).

## 2026-12-28: Breached developer platforms (Wiz), nine more ARTEX forks
- **Missed by earlier sweeps: Wiz's [Black October IOC list](https://github.com/wiz-sec-public/wiz-research-iocs/blob/9de3fed43e52d823c9c767ada91fe9582727b0b6/reports/black_october_iocs.csv)** (`WIZ-20261216`, tier 2, updated 16 Dec) and its [30 Oct post](https://www.wiz.io/blog/black-october-for-ai-developer-platforms) (`WIZ-20261030`). The list gathers values from breached hosting, CI and data platforms. Only incidents tied to ARTEX were used: Chainstack, Dosu, Apify, Bitrise, Airbyte, Barracuda and Railway. New overview section.
- **Six victim reports** added as tier 4 corroboration: [Chainstack](https://chainstack.com/security-incident-nov-2026/), [Dosu](https://dosu.dev/security/incident-2026-11-02), [Apify](https://blog.apify.com/apify-security-incident-november-2026/), [Airbyte](https://airbyte.com/blog/what-happened-in-november), [Bitrise](https://bitrise.io/artex-incident-report) and [Barracuda](https://trust.barracuda.com/security/barracuda-xdr-integration-credentials). All six name ARTEX, but Airbyte says "most likely" and Barracuda only "consistent with". Railway's own report repeats Wiz: "a harness similar to ARTEX".
- **Context for 45 rows that had only CISA's list behind them.** They now say which breach they come from. Five IPs move from low to medium: `74.211.97.67`, `118.100.234.120`, `95.40.73.129`, `185.209.178.153`, `56.10.188.158`.
- **Nine ARTEX forks read at source (tier 3):** AntiFox, ARNOEX, prtseek, Autonomous Pentest Agent, HySec Artex, WSARTEX, Kaiyang, ARTEX-Pro and ARTEX-CC. New table in `intel/tool-artifacts.md`. Several drop `artex` from their user agents, which our rules missed until now.
- **Microsoft, [17 Dec](https://techcommunity.microsoft.com/blog/microsoftthreatprotectionblog/protect-against-agentic-offensive-frameworks-with-microsoft-defender-and-microso/4583399)** (`MSFT-20261217`, tier 2): at least 35 confirmed ARTEX attacks contained in 30 days. No indicators.
- **75 new indicators:** 26 IPs, 5 domains, 30 user agents (24 from fork code) and 14 host, Kubernetes and web names. 33 high, 33 medium, 9 low.
- **Detections:** Sigma `artx_kubernetes_attacker_objects` and `artx_linux_node_persistence`; fork names added to Sigma `artex_user_agent` and to the KQL and SPL user agent hunts; Suricata 9926041 to 9926043; KQL K50 and K51, SPL H38, S1 S22. All 35 Suricata rules load in 7.0.3. The hunts were not run on live data.
- **ARTEX source** checked at `865dc08` (27 Dec): still v0.7.2, no change to default artifacts. Mizan Chain Part 3 is still "Coming soon".
- **Not imported:** other breaches on Wiz's list where we found no stated ARTEX link (Fireworks AI, Northflank, Cursor, Acquia, Beefree, Phala, HashiCorp, Ardor; Fireworks AI's report could not be opened); Chainstack's file hashes, which only match its own web app; Airbyte's image digests (linked instead). BI.ZONE and Hudson Rock (25 Dec), VulnCheck and James Brine's honeypots are smaller vendors or community. The PaperCut attacks (24 Dec) are AI-assisted, but nobody names ARTEX.
- Counts: 3,486 indicators, 695 high/medium (was 3,411 and 624).

## 2026-12-27: ARTEX in MITRE ATT&CK, ARTEX on NukeRAT servers, FORANG and Pojun forks
- **MITRE ATT&CK added ARTEX on 22 Dec as [S9069](https://attack.mitre.org/software/S9069/)** (`MITRE-S9069`, rated tier 2). The techniques missing from our table are now in `intel/attack-mapping.md`. It compiles reports already used here, so it adds no independent confirmation.
- **New tier 2 source:** ReversingLabs, [NukeRAT](https://www.reversinglabs.com/blog/threat-researchers-notebook-nukerat) (`RL-NUKERAT-202612`, undated, data to 23 Dec). Two of 43 NukeRAT servers also ran ARTEX. `151.247.210.210` is new (medium) and `85.239.144.84` moves from low to medium.
- **New tier 1 sources, context only:** EU CSIRTs Network [CNW-2026-08](https://github.com/enisaeu/CNW/blob/main/advisories/2026/CNW-2026-08_AI-frameworks.md) (16 Dec) and [NCSC-FI](https://www.kyberturvallisuuskeskus.fi/fi/uutiset/kyberturvallisuuskeskuksen-viikkokatsaus-492026) (4 Dec, a few breaches in Finland involved AI agents). No indicators in either.
- **New tier 3 sources:** the source code of two ARTEX forks, FORANG (`FORANG-SRC`, `aa2bfa02`) and Pojun (`POJUN-SRC`, `7bd23d7e`). 11 indicators, all high. The two that matter most to defenders are the scanner user agent `FORANG-DirScan` and the command `echo pojun_probe_<16 hex>`, which Pojun runs on a victim to test a web shell.
- **Detections:** Suricata 9926039 and 9926040, `FORANG-` added to Sigma `artex_user_agent`, `pojun_probe_` added to Sigma `artex_marker_commands`, and the matching strings added to the existing KQL, SPL and S1 hunts. All 32 Suricata rules load in 7.0.3. Nothing was run on live data.
- **ARTEX source** checked at `0d386d6` (26 Dec): still v0.7.2, no new user agents. Two unreleased worker tools, `py_exec` and `probe_body_contract`, are described in `intel/tool-artifacts.md`.
- **Correction:** the overview said Darktrace's 18 Nov values were all here already. Two are not, and it now names them. They stay out because Darktrace's ARTEX link is only suspected.
- **Not imported:** Silent Push (23 Dec) and SOCRadar (24 Dec) are smaller vendors. BI.ZONE (25 Dec) names ARTEX, but its text could not be read. The two NukeRAT sample hashes are of memory dumps, so they would not match a file on disk.
- Counts: 3,411 indicators, 624 high/medium (was 3,399 and 611).

## 2026-12-26: Unit 42's agentic framework guide, two new ARTEX user agents, Active Directory hunts
- **2 new tier 2 sources, both missed by earlier sweeps.** [Unit 42, 21 Dec](https://unit42.paloaltonetworks.com/defense-against-agentic-offensive-frameworks/) (`UNIT42-20261221-AOF`): ARTEX and its variants were the framework it saw most from October to December, and exposed installs of all frameworks rose 113%. [Zscaler, 14 Oct](https://www.zscaler.com/blogs/security-research/threat-actor-abuses-agentic-ai-pentesting-framework-target-south-korean) (`ZSCALER-20261014`): about 67,000 people's records taken in the South Korean finance campaign. Neither publishes network or hash indicators.
- **2 new indicators (tier 3, high)** from the ARTEX source at `339f1981` (`ARTEX-SRC-20261225`): user agents `artex-health-check`, sent to a target when a ban or rate limit runs out, and `artex-proxy-check`, sent out from an operator's host. Both are on `main` but not in a release. Sigma `artex_user_agent` and Suricata 9926001 already match the first.
- **Hunts:** KQL K48 and SPL H36 (Kerberoasting), KQL K49 and SPL H37 (fast share sweeps and BloodHound-style pipe collection), using Unit 42's thresholds. These are generic Active Directory techniques, not ARTEX-specific. Not run on live data.
- **ARTEX source** checked at `339f1981` (25 Dec): still v0.7.2.
- **Ivanti / Storm-3429:** Ivanti's advisory still can't be read. The Hacker News lists four known-bad IPs, but two of them (`20.190.144.170`, `40.126.35.153`) are in Microsoft's own Entra sign-in ranges. None imported, and the overview warns against blocking those two.
- **Community:** five projects added to the catalogue. Mizan Chain Part 3 is still "Coming soon".
- **Not imported:** Cato Networks (18 Nov; exposure counts only), ASD's undated supply chain and cloud blog (does not name ARTEX).
- Counts: 3,399 indicators, 611 high/medium (was 3,397 and 609).

## 2026-12-25: JPCERT/CC on short-lived attack servers, Bitdefender's NemesIIS data, ScopeWeaver user agents
- **New tier 1 sources:** JPCERT/CC, [tracking attack infrastructure, 14 Dec](https://blogs.jpcert.or.jp/en/2026/12/midterm_report_aof_attacks_en.html) (`JPCERT-20261214`) and [agent-run NemesIIS attacks, 22 Dec](https://blogs.jpcert.or.jp/en/2026/12/ai_using_nemesiis.html) (`JPCERT-20261222`, context only: the tool was Strix, not ARTEX). Earlier sweeps missed the first.
- **New tier 2 source:** [Bitdefender, 10 Dec](https://www.bitdefender.com/en-au/blog/businessinsights/nemesiis-ai-agents-join-edge-exploitation-playbook-in-four-hours) (`BITDEFENDER-20261210`). An ARTEX-style kit reached 66 organisations in about 18 hours, and none of the publicly reported ARTEX markers appeared on those servers. No indicators published. Bitdefender is not named in CONTRIBUTING's tier 2 list, so check you agree with the rating.
- **New tier 3 source:** the source code of ScopeWeaver, an ARTEX fork (`SCOPEWEAVER-SRC`, commit `798e39f6`).
- **6 new indicators:** 2 IPs from JPCERT/CC (low, hunt only, because it does not say which server ran ARTEX), user agents `scopeweaver-enrich/1.0` and `scopeweaver-selfupdate`, and environment variables `SCOPEWEAVER_PG_DSN` and `SCOPEWEAVER_CONFIG` (high). `104.223.55.96` moves from low to medium: JPCERT/CC investigated it and Talos already listed it.
- **Detections:** KQL K47, SPL H35 and S1 S21 (server lookups of `sslip.io`, `nip.io` and Interactsh names), Suricata 9926037 and 9926038 (ScopeWeaver), and `scopeweaver-` added to Sigma `artex_user_agent`. All 30 Suricata rules load in 7.0.3. The hunts were not run on live data.
- **ARTEX source** checked at `ffa8a89a` (24 Dec): still v0.7.2. Unreleased changes, including the user agent `ARTEX-cve-lookup`, are noted in `intel/tool-artifacts.md`.
- **Community:** four projects built on the Mizan Chain dataset added to the catalogue. Part 3 is still "Coming soon".
- **Not imported:** VulnCheck (21 Dec: 36 IPs with ARTEX markers) and Lupovis (22 Dec) are smaller vendors. JPCERT/CC's 21 Oct and 10 Dec posts and Trend Micro's 23 Oct post do not tie their findings to ARTEX.
- Counts: 3,397 indicators, 609 high/medium (was 3,391 and 604).

## 2026-12-24: Microsoft on Storm-3429 and the stolen Ivanti integration credentials
- **New tier 2 source `MSFT-20261222`:** [Microsoft, 22 Dec](https://www.microsoft.com/en-us/security/blog/2026/12/22/storm-3429-aofs-targets-ivanti-integration-credentials-microsoft-graph-reconnaissance-mailbox-access/). An actor used client secrets stored in Ivanti cloud ITSM to sign in to customers' Entra tenants, read mail and add credentials to other apps. This closes most of the gap left open on 23 Dec.
- **ARTEX link is indirect.** Microsoft says an agentic offensive framework and does not name ARTEX. Press reports say Ivanti's advisory does. Every new row says so.
- **24 new IPs** from Microsoft's table: 23 it observed (medium), and 129.226.67.248, which Microsoft lists only from Ivanti's advisory (low, hunt only). Microsoft added as a source on three generic user agents already here (still low).
- **Hunts:** KQL K45 (sign-ins from the listed IPs and what the app changed), K46 (app-only mailbox search for secrets, app adding credentials to apps), SPL H34. Not run on live data. No Sigma, YARA or Suricata: the activity is all in Entra and Graph logs.
- Overview section, actor row and gaps, four ATT&CK rows, one IR playbook row, two rows in the detection guide.
- **Checked, nothing to import:** ARTEX source at `de1c334` (23 Dec), still v0.7.2 with no change to default artifacts. Sysdig (20 Nov, ARTEX details are second-hand), ReliaQuest (19 Nov, no IOCs). Sysdig's Zammad post and Dragos's AI in OT post do not mention ARTEX. No sign of Mizan Chain Part 3.
- **Not imported:** two IPs (43.135.107.74, 43.135.107.146) that a community feed credits to Ivanti's advisory, which could not be read.
- Counts: 3,391 indicators, 604 high/medium (was 3,367 and 581).

## 2026-12-24: Microsoft reads ARTEX operators' own agent conversations
- **New tier 2 source `MSFT-20261223`:** [Microsoft Security Research and Microsoft Threat Intelligence, 23 Dec 2026](https://www.microsoft.com/en-us/security/blog/2026/12/23/behind-the-prompts-what-agentic-attackers-own-conversations-reveal/). Microsoft read work files and agent chats on hundreds of exposed operator servers running ARTEX, CyberStrikeAI and DeepSeek Harness.
- **Financial sector:** an ARTEX task summary claims about 19.25 million records exported from one financial institution's production database in nine minutes (data types confirmed by Microsoft). A CyberStrikeAI operator spent about USD 30 over five days against 25 financial-institution hostnames. Summarised in a new overview section.
- **DeepSeek Harness (DSH)** added to the forks and related frameworks section (one coordinator directing 14 worker agents). Microsoft does not link it to ARTEX code.
- **No new indicators:** the post publishes no IPs, domains, hashes, user agents, hostnames or queries. Counts unchanged at 3,367 indicators, 581 high/medium.

## 2026-12-23: dciftci's ARTEX detection report (tier 4) and the ARTEX browser user agent
- **New tier 4 source `DCIFTCI-20261222`:** [ARTEX Detection Report](https://dciftci.github.io/ai-artex-detection/) by GitHub user dciftci (22 Dec, no named author, no licence). It is a detection write-up of Renzon Cruz's Mizan Chain dataset (AIR-DS-2026-001, the "MizanPay" portal), not a separate run. Listed in `community/README.md` (link only) and summarised in `community/mizan-chain-lab.md`, with its SPL, KQL and XQL highlights.
- **1 new indicator:** `HeadlessChrome/159.0.8154.6` (low, hunt only, kept out of the blocklists). Checked in the ARTEX source: the Dockerfile pins Playwright builds with Chromium 159.0.8154.6 since commit `19adbb1e` (3 Dec, released in v0.7.2, still pinned at `c3f4b55` on 23 Dec), the browser runs headless and the code says it does no `HeadlessChrome` rewrite. The report saw it on 13 portal requests. Sourced to `ARTEX-SRC-v072` with the report as corroboration. Added to `intel/tool-artifacts.md`.
- **Not imported:** the report's lab IPs, internal 10.x addresses, lab account and app names (`MizanPay-Deploy`, `svc_settle`, `helpdesk.temp`) and hashes of public tools (Mimikatz, potato exploits). They are lab or generic artefacts.
- Counts: 3,367 indicators, 581 high/medium (was 3,366 and 581).

## 2026-12-23: Two Suricata rules that stopped the file loading
- Rules 9926026 (self-describing agent user agents) and 9926028 (`deutz-diagnose.de`) had an unescaped semicolon in their message text, so Suricata rejected both and `suricata -T` failed on the whole file. The semicolons are removed; what the rules match is unchanged. All 28 rules load in Suricata 7.0.3.

## 2026-12-23: Merge follow-up for the 20 and 21 Dec updates
- CISA's ARTEX Sigma rule 261455 (`CISA-SIGMA-261455`, tier 1) also lists six values that the other two updates added from other sources: Zscaler's work servers `23.248.226.251` to `.254`, its SOCKS proxy `161.8.161.140`, and the AWS user agent `artex/1.0` (CISA writes `ArtEx/1.0`). CISA is now a source on those rows, checked in the rule on its `develop` branch. `artex/1.0` first_seen moves from 2026-12-18 to 2026-11-25, the rule's date.
- No new indicators. Counts unchanged.

## 2026-12-23: eSentire ties an ARTEX panel to a NemesIIS backdoor kit, Proofpoint's free rules, Huntress and Group-IB
- **5 new tier 2 sources**, each read at the original. New this week: [Proofpoint, 21 Dec](https://www.proofpoint.com/us/blog/threat-insight/security-brief-emerging-threats-artex-signatures-available-community). Missed by earlier sweeps: eSentire ([NemesIIS, 10 Dec](https://www.esentire.com/blog/iis-it-over-yet-tracking-nemesiis-exploitation-and-post-compromise-activity) and [ARTEX advisory, 1 Dec](https://www.esentire.com/security-advisories/increase-in-artex-and-other-autonomous-penetration-testing-framework-usage)), [Group-IB, 10 Dec](https://www.group-ib.com/blog/cybersuperman-ai-agent/), [Huntress, 16 Oct](https://www.huntress.com/blog/vendor-credential-enables-unauthorized-access).
- **eSentire, NemesIIS:** an ARTEX panel tried 27 servers at 15 customers in about four hours and dropped FleetAgent V8 at two. 9 indicators: panel and C2 IPs, a `nip.io` host, 2 SHA-256, the `artex-panel` certificate name, `ARTEX-P5` (all high), and the `winsvc.exe` path and `WinWatchdog` task (medium). Its other NemesIIS payloads are not tied to ARTEX and were left out.
- **eSentire, advisory:** 43 new IPs from its own research (low, hunt only, because the page covers several frameworks and gives no context), 45.61.137.16 (medium) and 9 user agents (7 high, 1 medium, 1 low). The table's rows credited to other vendors were not imported from here.
- **Group-IB:** four rebranded `airsuperMAN` ARTEX consoles (medium), their page title (high) and four exposed ARTEX consoles (low). The intrusion in that post ran on CyberStrikeAI, so its other indicators were left out.
- **Proofpoint:** three response headers, the `artex_gate` cookie and `artex.lol` (medium), and the `artexverify/` user agent (high).
- **Huntress:** four more ConnectWise app IDs (two abused, medium; two to check, low) and 144.172.94.243 (low). Huntress added to 8 existing rows, so their first_seen moves to 2026-10-16.
- **ARTEX source code (tier 3):** environment variables `ARTEX_PG_DSN`, `ARTEX_JWT_KEY_DIR` and `ARTEX_CONFIG` (high), checked in the source at the pinned commit.
- **Detections:** Sigma `fleetagent_winwatchdog_persistence` and `zoom_winmm_sideload_from_temp`; Suricata 9926031 to 9926036; KQL K43 (FleetAgent kit) and K44 (service principal gives itself a role); SPL H33; S1 S20. The skipped IDs belong to open PRs 12, 13 and 15.
- **Fixed:** Suricata 9926023 could never match (`within` shorter than its text). Same fix as PR 15. All 21 rules load in Suricata 7.0.3.
- **Build script:** new indicator types are listed in `IOCS.md` instead of being dropped (same line as PR 13 and 15).
- ARTEX source checked at `1a42d61` (22 Dec): still v0.7.2, no release that changes default artifacts. No news of Mizan Chain Part 3 turned up in search; its two home pages could not be opened directly.
- **Not imported:** the Ivanti cloud ITSM incident (press says Ivanti names ARTEX, but the Ivanti advisory and Microsoft post could not be opened; see the overview's gaps). Fortinet (22 Dec) repeats markers "reported" elsewhere. Binary Defense's string analysis (smaller vendor) was used only as a lead. CISA Sigma rule 261475 (NemesIIS) lists the same FleetAgent hashes and C2 but does not name ARTEX. Hunt.io and posts on X are leads only.
- Counts: 2,933 indicators, 308 high/medium (was 2,848 and 274).

## 2026-12-22 (daily update): Unit 42 reads ARTEX agent prompts, NYDFS, Wiz, Arctic Wolf, AhnLab and Censys indicators
- **9 new sources.** Tier 1: NYDFS industry letter (21 Nov). Tier 2: Unit 42 brief (21 Dec), Microsoft Perception post (21 Dec, no IOCs), Arctic Wolf (2, 3 and 16 Dec), Wiz (23 Nov), Censys (5 Nov), AhnLab ASEC (14 Oct). The older ones were missed by earlier sweeps because web search didn't surface them. Each was read at the original.
- **154 new indicators:** 68 from Wiz, 23 AhnLab, 22 Arctic Wolf 2 Dec, 19 NYDFS, 10 Unit 42, 7 Arctic Wolf 3 Dec (AntiFox), 3 Arctic Wolf 16 Dec, 2 Censys console titles. 39 existing rows gained a source. Five IPs moved from low to medium on new vendor or regulator evidence (Wiz: 134.122.163.240, 104.207.150.173; NYDFS: 15.235.160.67, 211.154.22.69, 102.220.162.119) and one on AhnLab's (204.194.51.54).
- **Confidence calls:** Wiz IPs used with stolen credentials are medium, its 14 "may be a failed attempt" IPs are low (one, 45.199.130.245, is medium because NYDFS lists it too). NYDFS's Cloudflare addresses are low, and its /24 is kept out of the blocklists. The three Arctic Wolf 16 Dec IPs are low because the ARTEX link is indirect.
- **Detections:** Sigma `artex_task_specific_user_agents` and `artex_prefixed_aspx_and_b64_output`; Suricata 9926029 and 9926030 (agent prompts reaching an exposed LLM server); KQL K40 (SharePoint search burst), K41 (sign-in, MFA method and device from one IP), K42; SPL H31, H32; S1 S19. IDs K36 to K39, H27 to H30, S17, S18 and 9926024 to 9926028 are used by open PRs 12 and 13.
- **Fixed:** Suricata rule 9926023 (ARTEX console page title) had a `within` value shorter than its match text, so Suricata 7 rejected it and it could never fire. All 17 rules now load in Suricata 7.0.3.
- **Mizan Chain Part 2** (21 Dec, community lab) summarised in `community/mizan-chain-lab.md`. Part 3 is not out.
- **Build script:** supports `ipv6` and `ipv4-cidr`, lists new types instead of dropping them, and now stops on duplicate indicators.
- ARTEX source checked at `202f4a3` (22 Dec): still v0.7.2, no release that changes default artifacts.
- Not imported: Arctic Wolf's PentAGI, CAIRN and CyberStrikeAI indicators and its residential proxy IPs (not ARTEX or shared), AhnLab's generic `ws.sh` and `P.class`, SharePoint search words, and Darktrace's 18 Nov cases (ARTEX only suspected).
- Counts: 3,002 indicators, 403 high/medium (was 2,848 and 274).

## 2026-12-22: Microsoft DART containment guidance, and a source sweep (Okta, Amazon, AWS, Dutch NCSC, SpyCloud, GMO)
- **Microsoft DART (14 Dec 2026)** added as tier 2 source `MSFT-DART-20261214`. It names ARTEX, AntiFox, Hexstrike and CAIRN as abused frameworks, reports a China state-aligned actor using an agentic framework against hundreds of organisations, and several cases reaching privileged access in under three hours. No IOCs or KQL.
- **Hardening guide:** new "Containment and recovery in Entra and Azure" section summarising DART's steps: disable and deactivate a compromised app, rotate its secrets, keep it off for 90 minutes so issued tokens expire, block attacker Named Locations and risky workload identities, emergency Conditional Access set, what to review, and how to reconnect. The IR playbook's service principal row now points to it.
- **Microsoft 25 Nov post** re-checked against the repo (page modified 15 Dec). Its only network values already here were `artex-enrich/`, `norma/` and `webhook.site`; `MSFT-20261125` added to the `webhook.site` row. Its alert names and query titles are not indicators and were not imported.
- **Sweep, 6 new sources.** Tier 1: Dutch NCSC (27 Nov). Tier 2: Okta Threat Intelligence (O-UNC-103, 17 Dec), AWS WAF (17 Dec), Amazon Threat Intelligence MadPot post (13 Nov, missed by earlier sweeps), SpyCloud Labs exposed-operator research (3 Dec), GMO Cybersecurity Japan campaign (19 Oct). Each read at the original URL.
- **12 new indicators:** 11 IPs from Amazon's MadPot table and `mail.tm` from Okta (low, legitimate disposable mail service). Seven Amazon IPs are medium (single source). The other four sit in Cloudflare's `104.28.0.0/16` (AS13335, likely shared egress such as WARP), so they are low and hunt-only, in `ipv4-hunt-low.txt` and out of the blocklists.
- Overview: two new actor rows (Amazon's Chinese-nexus groups, Okta's O-UNC-103), Dutch NCSC and GMO bullets, SpyCloud exposure note, AWS WAF coverage note, gaps updated.
- Not imported: Okta's gated customer IOCs and the ASNs it mentions (no IPs given), Microsoft Perception's IP and UA counts (values not published, product post), SpyCloud's `msedge.dll` and `artex` SSH user (too generic without more context), Sophos's lab experiment "Two days to domain admin" (lab, undated), and press or small-vendor items found during the sweep. Nothing newer than 17 Dec from government sources turned up.
- Counts: 2,848 indicators, 274 high/medium (was 2,836 and 267).

## 2026-12-22: Seven community Sentinel and Defender XDR rules
- **7 KQL rules** copied unchanged from `noodlemctwoodle/artex-beta-detections` @ `4eb619f` (Apache-2.0, tier 4) into [`hunting/kql/upstream-artex-beta-detections/`](hunting/kql/upstream-artex-beta-detections/): agent-driven web attack scoring, three web traps, managed identity token theft and reuse, and lateral movement from an IIS web shell. Queries were syntax-checked, not run on data.
- Community catalogue: this project is the renamed `harbourlight-artex-lab` listed on 19 Dec as having no licence. The row now has the new name, licence and content.
- No new indicators. Counts unchanged.

## 2026-12-22: Microsoft names Hounded, a rebranded ARTEX
- New tier-2 source `MSFT-20261221` ([Microsoft Security Research, 21 Dec 2026](https://www.microsoft.com/en-us/security/blog/2026/12/21/beyond-artex-what-cyberstrikeai-teaches-defenders-about-agentic-offensive-frameworks/)). An operator replaced a CyberStrikeAI console with **Hounded**, a modified, rebranded ARTEX, on the same infrastructure. Microsoft says this does not link it to other ARTEX operations.
- The ISP intrusion tied to that infrastructure: public custom PHP app, database credentials within about 7 minutes, PHP web shells on three peer servers within 13 minutes. Microsoft can't say which actions ran through the framework.
- Overview: Hounded and the ISP timeline added to the forks section, with one sentence on CyberStrikeAI's history (ThreatBook acquisition, open-source edition dropped 26 Nov 2026).
- No new indicators: the post publishes no IPs, domains, hashes, strings or queries. Counts unchanged: 2,836 indicators, 267 high/medium.

## 2026-12-21: Microsoft DEUTZ updater supply chain, CISA's ARTEX Sigma rule, Unit 42's first ARTEX brief
- New tier-2 source [Microsoft Security Research, 14 Dec 2026](https://www.microsoft.com/en-us/security/blog/2026/12/14/agentic-offensive-framework-used-software-supply-chain-attack-affecting-hundreds/): the DEUTZ SerDia diagnostic updater pushed credential-stealing payloads to over a thousand devices in hundreds of enterprises from 2 Dec 2026. Microsoft assesses an agentic offensive framework, potentially ARTEX-derived, from intent-numbered names (`zz9911probe`, `zz9911v8.vbs` to `v14`) and seven revisions in under two hours. It also says ARTEX is linked with high confidence to other recent attacks using `zz<number>` names.
- New tier-1 source [CISA Sigma rule 261455](https://github.com/cisagov/Detection_Rules/blob/develop/Sigma_Rules/2026/ARTEX/CISA_SIGMA_261455_r1v1_ARTEX_TLP_CLEAR) (25 Nov, modified 2 Dec 2026): a compiled ARTEX IOC and behaviour rule with no per-value context. CISA added as a source on 114 values already here (first_seen moved to 2026-11-25 where that is earlier or was blank).
- New tier-2 source [Unit 42 timely threat intel brief, 30 Oct 2026](https://github.com/PaloAltoNetworks/Unit42-timely-threat-intel/blob/main/2026-10-30-activity-using-ARTEX-agentic-AI.txt): ARTEX intrusions against exposed APIs and identity providers (24 Sep to 27 Oct), canary values reused across organisations, `WWW-Authenticate: Basic realm="ARTEX"` and a Sub2API LLM gateway on operator hosts. GPL-3 repo: factual values only.
- **352 new indicators.** Microsoft: 19 payload SHA-256 (high), `zzd32.dll`/`zzd64.dll`, 4 `/zz9911b/` collector and download paths (high) and `/zz9977b/c.php` (medium), staging and Startup paths, `deutz-diagnose.de` (dual-use, medium), `85.209.49.57` (low), and the `zz<intent>` naming pattern (medium). Unit 42: 4 IPs (2 medium, 2 monitor-only low), `lanmao666.com`/`.xyz` (low), the realm header (high), 2 user agents (medium), 6 canary values (high). CISA-only: 52 SHA-256 and 21 MD5 (medium), 7 domains (medium), 120 IPv4 and 2 IPv6 (low, hunt only, as CISA warns some are historical or low-confidence), and console strings, UAs, probe names, emails and JA4 values (mostly low).
- New types `ipv6`, `email` and `ja4`. `build_exports.py` now defangs and exports IPv6 and appends any new type to `IOCS.md` automatically.
- 4 new Sigma rules: `deutz_updater_zz9911_supply_chain`, `artex_zz_intent_naming`, `zqagent_dbus_noform_masquerade` (dbus-daemon look-alike with `--noform`, from the CISA rule) and `artex_self_describing_user_agents`.
- 2 new YARA rules (DEUTZ payload strings and the 19 hashes). 4 new Suricata rules (sid 9926025 to 9926028).
- 5 new hunts: KQL K38 and K39, SPL H29 and H30, S1 S18.
- Overview (new actor row, DEUTZ, Unit 42 and CISA sections, gaps), ATT&CK mapping (6 rows) and README updated. 5 community projects catalogued (tier 4, leads only).
- ARTEX source re-checked: HEAD of BaaRai/ARTEX main is `89cdce8` (20 Dec), latest release still v0.7.2. Unit 42 timely briefs to 18 Dec: no new ARTEX brief. Mizan Chain Part 2/3 still "coming soon".

## 2026-12-20: AWS CIRT names ARTEX resources, sessions and user agents; three Sophos posts
- New tier-2 source [AWS Security Blog, 18 Dec 2026](https://aws.amazon.com/blogs/security/how-to-detect-and-defend-against-artex-ai-agent-activity-in-your-aws-environment/), built on AWS CIRT cases since August 2026. Nearly half of its events began with exposed long-lived IAM keys and about a third with instance credentials taken from IMDSv1. Agents name resources and AssumeRole sessions with an `artex`/`artx` prefix. AWS publishes three Athena regexes, GuardDuty findings by stage and a hardening list.
- 2 new tier-2 Sophos posts and 1 Sophos lab, all undated on the page, so they do not set `first_seen`: [ARTEX: Attackers apply agentic AI](https://www.sophos.com/en-us/blog/artex-attackers-apply-agentic-ai) (detection names, IPS signatures 2313257 to 2313266, `i<intentID>_*` files, `ARTX123`/`MARKER123` markers), [what Sophos MDR is seeing](https://www.sophos.com/en-us/blog/artex-what-sophos-mdr-is-seeing-and-what-we-re-doing-about-it) (six restart mechanisms in under two minutes, one tool downloaded 97 times) and [Two days to domain admin](https://www.sophos.com/en-us/blog/two-days-to-domain-admin-an-artex-experiment) (lab: Certifried-like path through one under-patched DC).
- New tier-3 source: ARTEX security advisory [GHSA-9fqx-7xv3-gj58](https://github.com/BaaRai/ARTEX/security/advisories/GHSA-9fqx-7xv3-gj58) (1 Dec 2026): prompt injection from a scanned site runs commands in the ARTEX panel container on 0.7.0 and earlier. No IOCs.
- 26 new indicators. From AWS: UAs `artex/1.0`, `artx/1.0` (high), UA patterns `artx-<N>probe`, `artex-i<N>-canary` (high), session names `artx`, `artx-readonly`, `artx-pii` (high), the `artex*`/`artx*` resource-name pattern (medium) and 9 example resource names (low, hunt only). From Sophos: `ATK/Artex-A/B/C` (high), `Troj/Bckdr-SDA`, `Troj/Loader-TU`, `Linux/Agent-KD` (medium), `ARTX123` (high), `MARKER123` and the intent-ID file pattern (medium).
- AWS added as a source on the 8 Datadog user-agent rows, and Sophos on `C:\Windows\Temp\artx_*`. New types `user-agent-pattern`, `aws-session-name`, `cloud-resource-name-pattern` and `cloud-resource-name` added to the IOCS.md order in `build_exports.py`.
- New Sigma rule `aws_cloudtrail_artex_names`. `artex_user_agent` now matches `artex/`, `artx/` and `artx-`. `artex_marker_commands` matches `ARTX123` and `MARKER123`. New Suricata sid 9926024 for `artx` user agents.
- 5 new hunts: KQL K36 and SPL H27 (CloudTrail names, sessions and UAs, using AWS's regexes), KQL K37, SPL H28 and S1 S17 (Sophos markers and intent-ID files). KQL K09 and SPL H02 now catch `artx` user agents.
- Overview (AWS cloud section, Sophos section, tempo figures, lab evidence, gaps), ATT&CK mapping (6 rows), tool artifacts (advisory), how-to guide and README counts updated.
- ARTEX source re-checked at `2da648a` (19 Dec): v0.7.2 is still the latest release. Mizan Chain Part 2/3 still "coming soon".
- Excluded: Censys's exposed-console count (5 Nov), because only press coverage could be found and not the Censys post itself; news and aggregator write-ups (Infosecurity, letsdatascience, MLQ, CSA daily); and new GitHub repos from 18 to 19 Dec, which are ARTEX forks, mirrors or offensive add-ons rather than defender projects.

## 2026-12-19: Community catalogue, no new tier 1 or 2 reporting
- No new government or major-vendor ARTEX reporting since the 17 Dec entries. Checked: Microsoft, CrowdStrike, GTIG, Unit 42 blog and timely-threat-intel briefs to 18 Dec (none mention ARTEX), Elastic (17 Dec post doesn't name ARTEX), CISA, FBI IC3, NCSC, ASD.
- 4 community projects (tier 4) added to [community/README.md](community/README.md) with licence notes: `ferlosec/haveibeenartexed` (MIT), `noodlemctwoodle/harbourlight-artex-lab` (no licence, link only), `canh0chua/artex-waf` (no licence, link only), `rockerroblox/artexpot-merged` (PolyForm Noncommercial). A fifth, a field-research repo that hosts victim data, is noted but not linked. No values imported from any of them.
- ARTEX source re-checked: HEAD of BaaRai/ARTEX main is `9c5069c6` (17 Dec), latest release still v0.7.2. Mizan Chain Part 2/3 (dataset v1.1.0 and v1.2.0) still "coming soon".
- No new indicators. Counts unchanged.

## 2026-12-17: Research sweep: Zscaler widens the South Korea campaign, Check Point, F5 and five government sources
- **18 new sources.** Tier 1: Canadian Centre for Cyber Security (21 Nov), CERT-EU (5 Nov, 16 Dec), Swiss NCSC (24 Nov, 16 Dec), BSI press release (26 Nov), FBI IC3 Countershift 01 guides (8 and 15 Dec). Tier 2: Zscaler ThreatLabz (21 Oct; Cairn, 9 Dec), Check Point Research (5 Nov), Elastic Security Labs (13 Nov, already linked from TESTED-UPSTREAM but missing from `sources.csv`), Recorded Future Insikt Group (16 Oct, 1 Dec), F5 Labs (23 Nov), SentinelOne with Incalmo (17 Dec), Trend Micro (2 Dec, German only), Shadowserver (25 Nov). The government sources publish no IOCs. Every source was read at its original URL.
- **9 new indicators** (5 medium, 4 low). From Zscaler: work servers `23.248.226.251` to `.254` and upstream SOCKS proxy `161.8.161.140` (medium), and host port `8890/tcp` (low). From Check Point cluster 3: `192.236.172.197`, `198.44.123.66` (low). From F5: probe string `P2SowsbeforecontenttypevalueB` (low).
- **Corroborated:** Zscaler added to `38.244.50.120`, `154.201.79.246`, `205.214.59.31`, `23.248.226.250` and `xcai.pro`. Elastic added to `artex-enrich/` and `norma/`. Check Point added to 267 low-confidence Talos/ReversingLabs IPs in its three clusters. first_seen moves earlier where the new source predates the old one (Zscaler 21 Oct, Check Point 5 Nov, Elastic 13 Nov).
- `23.248.226.250` moved from "ARTEX (generic)" to the South Korea financial campaign. SentinelOne calls it a jump server, Zscaler a work server; both kept in context.
- Overview: release and takedown timeline, five new "why it matters" bullets, wider South Korea campaign (TAG-217), new Check Point criminal campaigns row, new exposure section (Check Point, F5, Recorded Future, Shadowserver), Cairn note, SentinelOne lab study, new gaps.
- Not imported: Zscaler's Cairn IOCs (Cairn, not ARTEX), Zscaler's Docker image tag and Postgres port (local values), Darktrace's 18 Nov case (ARTEX link only suspected), NorForge's 14 Dec leak report (smaller vendor), Recorded Future's 8 Dec risk-list note. Italy's ACN could not be reached. The joint advisory AA26-281A cited by CCCS could not be found.
- Counts: 2,836 indicators, 267 high/medium (was 2,827 and 262).

## 2026-12-17: Source gaps closed, first_seen filled
- **CISA alert of 30 Nov 2026** added as tier 1 source `CISA-261130` ("Defending Against Malicious Use of Agentic Offensive Frameworks"). Read from CISA's own email bulletin, since cisa.gov could not be fetched. It names ARTEX among five frameworks, reports numerous incidents across US government and critical infrastructure, and publishes no IOCs. Summary added to the overview, and the "pending" gap removed.
- **NCSC (24 Nov 2026) and ASD's ACSC** were cited in the README and response guides but missing from `sources.csv`. Both are now tier 1 sources (`NCSC-20261124`, `ASD-ACSC-202611`), each checked at the original. Neither publishes IOCs. ASD's advisory is undated, so its date is recorded as 2026-11-25, the date of the Microsoft post it cites.
- **ARTEX source pin moved** from `7faef393` to `ad8d12f8` (HEAD of BaaRai/ARTEX main on 13 Dec 2026). All 24 source-code indicators were re-checked there and are unchanged, including both favicon hashes. The source id is now `ARTEX-SRC` with no commit suffix, so future pin moves only touch `sources.csv`. The separate v0.7.2 source `ARTEX-SRC-v072` is unchanged. Older Sigma and YARA references to `7faef393` are permalinks and still resolve.
- **first_seen filled** on 2,791 of 2,827 rows: the earliest publication date among each row's sources. 36 rows stay blank because their only sources are undated (ReversingLabs, Nov 2026) or the ARTEX source code. The rule is in CONTRIBUTING, and the build now rejects malformed dates and tiers.
- Talos/ReversingLabs IOC list date corrected from 2026-11-01 to 2026-11-13, the date the file was committed to Cisco-Talos/IOCs. STIX `valid_from` moves with it.
- Hardening guide row 1: Certificate Transparency enumeration is now credited to the FBI PSA only. The NCSC post does not mention it.
- No new indicators. Counts unchanged: 2,827 indicators, 262 high/medium.

## 2026-12-17: Unit 42 ties ARTEX to the Inception extortion brand
- New tier-2 source [Unit 42 timely threat intel brief, 15 Dec 2026](https://github.com/PaloAltoNetworks/Unit42-timely-threat-intel/blob/main/2026-12-15-ARTEX-use-in-CL-CRI-1331-activity.txt): ARTEX used in an incident by CL-CRI-1331 (Inception), a Com-affiliated extortion brand. `api-recon` skill enumeration, ARTEX console briefly exposed on 8787/tcp, `i####` directories, `artex<n>@` throwaway email. Targets in healthcare, manufacturing, high-tech and retail.
- 1 new indicator: `Mozilla/5.0 (artex-recon)` (high). `Mozilla/5.0 (spa-api-recon` is re-attributed from AntiFox to ARTEX itself: it is the default UA of the `api-recon` skill in the ARTEX source (`harvest_static.py`, `spider_mpa.py`). Unit 42 added as a source on that row, `python-requests/2.34.2` and `8787/tcp`.
- Sigma `artex_user_agent` now matches `(spa-api-recon`. KQL K09 and SPL H02 too.
- 2 new hunts: KQL K35 and SPL H26 look for `artex<n>@` addresses in web, mail and Entra audit logs.
- Overview (new actor row, gaps), ATT&CK mapping (vishing/phish-kit initial access row), README.
- ARTEX source re-checked at `a05a4a73` (16 Dec): no release after v0.7.2, every source-code indicator and the favicon unchanged. Mizan Chain Part 2/3 still "coming soon".

## 2026-12-16: Sophos NemesIIS telemetry and CrowdStrike tempo figures
- New tier-2 source [Sophos X-Ops, 9 Dec 2026 (updated 10 Dec)](https://www.sophos.com/en-gb/blog/nemesiis-exploitation-targets-asp-net-machine-keys): confirms ARTEX is being used to exploit NemesIIS (CVE-2026-142748) and orchestrates several attack chains past initial access. 181+ hosts in 149 orgs from 9 Dec 08:51 UTC, machine-key theft, NEMESIIS exploit markers. No values imported: Sophos ties none to ARTEX, and its IOC list mixes many actors and has no licence (linked instead).
- New tier-2 source [CrowdStrike, 9 Dec 2026](https://www.crowdstrike.com/en-us/blog/rise-of-artex-how-security-leaders-must-respond/): AI-assisted intrusions up 91-fold (Jul to Nov 2026), initial access in under 4 min, exfiltration within 12 min, ten defensive steps. No IOCs.
- New Sigma rule `nemesiis_exploit_markers` (NEMESIIS markers or certutil/curl `.exe` staging under w3wp.exe).
- 3 new hunts: KQL K34 (markers, staging, `AutoGenKeys` reads, output files), SPL H25, S1 S16.
- Overview (new NemesIIS telemetry section, tempo figures), how-to guide and README counts updated.
- ARTEX source re-checked at `f870da0a` (15 Dec): no release after v0.7.2, every source-code indicator still present. Unreleased `ai-app-security` skill noted in `intel/tool-artifacts.md`. Mizan Chain Part 2/3 still not published.

## 2026-12-15: Microsoft ties ARTEX to NemesIIS (CVE-2026-142748), ARTEX v0.7.2
- New tier-2 source [Microsoft, 11 Dec 2026](https://www.microsoft.com/en-us/security/blog/2026/12/11/critical-asp-net-iis-vulnerabilities-exploitation-mitigation-microsoft-defender-guidance/): Microsoft directly observed ARTEX in many NemesIIS (CVE-2026-142748) attacks on IIS. First public tie between ARTEX and a specific CVE. No actor, IPs or hashes.
- New tier-2 source [Microsoft guidance, 11 Dec 2026](https://www.microsoft.com/en-us/security/blog/2026/12/11/beyond-patching-protecting-your-business-against-ai-enabled-attacks-like-artex/): patch-plus-recovery and identity steps. No IOCs.
- New tier-3 source: ARTEX v0.7.2 (released 14 Dec, tag commit `1418228f`). All earlier source-code indicators still present at `00708a2f`.
- 6 new indicators: `cmd /c echo artex-7421` (high), `ARTEX_EXEC_TASK` (high), Kubernetes pod prefixes `artex-w-*` and `artex-p-*` (medium), `sh.aspx` and `srv.exe` (low, hunt only).
- Sigma: `artex_marker_commands` now matches `echo artex-`; new `artex_kubernetes_sandbox_pods`.
- 4 new hunts: KQL K32 (ARTEX marker after IIS compile), K33 (w3wp.exe children hunting machineKey, Vault, Arc identity endpoint, potato tools, DC shares), SPL H24, S1 S15.
- Overview (new NemesIIS section, CVE gap partly resolved), ATT&CK mapping (6 rows), tool artifacts (v0.7.2) updated.
- Excluded: Infrawatch's NemesIIS report (smaller vendor; its hashes and user agent have no tier 1 or 2 confirmation), Huntress NemesIIS IOCs (not tied to ARTEX), Intezer's exposed-console count and Vectra's summary (smaller vendors, no new primary data). Mizan Chain Part 2/3 still not published.

## 2026-12-13: CrowdStrike VAPOR PANDA update, Unit 42 and Trellix
- New tier-2 source [CrowdStrike, 10 Dec 2026](https://www.crowdstrike.com/en-us/blog/new-details-vapor-panda-global-artex-campaign/): VAPOR PANDA now at about 290 orgs in nearly 60 countries (closes the open "scale" gap). Two new malware families, Pressgang (Linux, Zig) and Graphode (Windows, OneDrive/Graph C2), plus agent mechanics, EDR avoidance, SAML/golden ticket and WebLogic XXE tradecraft. No hashes, IPs or domains published.
- New tier-2 source [Unit 42, 11 Nov 2026](https://unit42.paloaltonetworks.com/artex-and-ai-powered-red-teaming-tools/): think-then-act cadence (1–14 requests, then a 25–31 s pause), canary inputs, 609 exposed ARTEX hosts.
- New tier-2 source [Trellix, 9 Dec 2026](https://www.trellix.com/blogs/research/artex-and-the-rise-of-agentic-ai-exploitation-frameworks/): named ARTEX product signatures. No IOCs.
- 8 new indicators: `acrobat_compat.dll` and `edge.exe` (medium), `jcef_helper.exe`, `libcef.dll`, `systemd --user` and 3 Unit 42 canary values (low, hunt only).
- 4 new Sigma rules: Graphode `edge.exe` to Graph/OneDrive, VAPOR PANDA loader DLLs, Pressgang `systemd --user` masquerade, Entra device code sign-ins.
- 13 new hunts: KQL K25–K31 (lockout bursts, device code, Graphode, loaders/Pressgang, fleet-wide EDR checks, request cadence, canary inputs), SPL H20–H23, S1 S13–S14. SPL H15 now includes the Unit 42 canary value.
- Overview, ATT&CK mapping (12 rows) and the how-to guide updated.
- ARTEX source re-checked at `fcfeb8a8` (13 Dec): no new release since v0.7.1, every source-code indicator still present. Mizan Chain Part 2/3 not yet published.

## 2026-12-12: Mizan Chain Part 1 coverage
- Re-read Renzon Cruz's [ARTEX vs Mizan Chain, Part 1](https://agenticir.si/research/artex-vs-mizan-chain) (tier 4, CC BY-NC: summarised, credited, nothing copied). The lab summary now maps each attack step to detections in this repo. It also covers the self-hosted model blind spot, the WAF setup, account patterns and three new takeaways.
- 4 new KQL hunts: K21 WAF login brute force, K22 refused DCSync then ESC1 pivot, K23 Global Admin granted by a synced account, K24 hidden-share bulk reads.
- 3 new SPL hunts: H17–H19, matching K21, K22 and K24.
- 4 more SigmaHQ rules (DRL 1.1, unchanged): DCSync from a non-machine account, Impacket secretsdump, Credential Manager access, DPAPI master key access.
- No IOCs added: the article publishes none.
- Heading renamed from "ARTEX is not Cobalt Strike" to "ARTEX is not a C2 framework" (README and how-to guide). Cobalt Strike and Sliver stay as examples.

## 2026-12-12: Tested, free upstream detection content
- New [detections/TESTED-UPSTREAM.md](detections/TESTED-UPSTREAM.md) maps ARTEX behaviours to free content that has already been tested, graded A–E by test evidence.
- **Tested against ARTEX:** Splunk Threat Research lab (10 Dec 2026). Two ESCU detections matched.
- Linked: 23 Splunk `security_content` production detections, each with an `attack_data` unit test (Apache-2.0).
- Imported: 21 SigmaHQ rules, unchanged (DRL 1.1, authors kept, NOTICE added). 4 are SigmaHQ regression-tested.
- Imported: 6 Microsoft Sentinel community hunting queries, unchanged (MIT, NOTICE with authors). ARTEXAgentFrameworkOnHost strings were checked against the ARTEX source.
- Linked only: 5 Elastic production rules and the Elastic Security Labs ES|QL hunt (Elastic License 2.0).
- New source MSFT-20261105 (Microsoft, 5 Nov 2026). It now corroborates 4 existing IPs and its 5 Defender XDR hunts are linked.
- 5 ARTEX source artifacts added: the `artex-pace` proxy credential, the `artex-exec-*` temp dir and 3 api-recon skill scripts.
- CI now also validates the upstream Sigma folder.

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
