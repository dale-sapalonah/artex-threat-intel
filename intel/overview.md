# ARTEX threat overview

_Last reviewed: 2026-12-22 (Microsoft's 21 Dec Hounded and CyberStrikeAI post, and Microsoft DART's 14 Dec containment guidance, Okta, Amazon, AWS, the Dutch NCSC, SpyCloud and GMO added). Previous review 2026-12-17: Canadian, EU, Swiss and German government reporting, FBI Countershift guides, Zscaler, Check Point, Recorded Future, F5, Elastic, Shadowserver, Trend Micro and a SentinelOne lab study added). TLP:CLEAR._

## What ARTEX is

ARTEX is an open-source, LLM-driven autonomous penetration testing framework. It is written in Go and has a Next.js web console backed by PostgreSQL. It was first published on GitHub by the developer `Autumn-27`, and the current public repository is [BaaRai/ARTEX](https://github.com/BaaRai/ARTEX). It turns a natural-language goal into multi-step offensive work across cooperating agents: a **planner** splits the goal into "intents", **workers** run real shell tools inside disposable containers (nmap, curl, ffuf, nuclei, sqlmap, Playwright), and a **reporter** writes up findings. (FBI FLASH 261113, GTIG, Microsoft, source code)

**Timeline.** `Autumn-27` released ARTEX on GitHub on **26 July 2026** (F5 Labs). Elastic counts about 390 commits between 26 July and 7 October (Elastic). After ARTEX was linked to the South Korean bank breaches, the developer removed the repository and made the project closed source on **8 October 2026** (F5 Labs, CCCS, SentinelOne 17 Dec; Check Point gives 8 September, see gaps). By then it had been forked hundreds of times and copied more than 12,000 times (F5 Labs, CCCS). Malicious use goes back to at least **August 2026**: Recorded Future dates TAG-217 infrastructure testing to 17 to 22 August, and the prompt history Zscaler recovered runs from 4 August to 4 October (RF 16 Oct, Zscaler 21 Oct).

ARTEX ships **without a built-in model**. Operators connect it to Anthropic, OpenAI or OpenAI-compatible APIs. In malicious campaigns these are often Chinese-origin or open-weight models (DeepSeek, GLM, Grok), reached through resellers such as `xcai[.]pro` (FBI FLASH 261113). Model and key failover pools mean that banning one API account does not stop an operator.

**ARTEX is dual-use.** Legitimate pentesters run it. Microsoft Defender flags its behaviour as `Behavior:Win64/ArtexAI` and does not treat it as malware outright. Seeing ARTEX traffic proves automation, not intent. Check it against your authorised testing first.

## Why it matters

The FBI, CISA, NCSC, ASD, Microsoft and Google all agree that **ARTEX uses no new exploits**. It chains familiar weaknesses at machine speed: exposed admin panels, leaked secrets, over-privileged cloud identities, default credentials, verbose errors and API flaws.

- Microsoft saw Storm-0940 go **from first targeting to privileged access in under three hours**. One campaign produced more than 151,000 failed sign-ins, peaking at 2,900 a minute. (Microsoft, 25 Nov 2026)
- Microsoft's incident response team (DART) says a **China state-aligned actor used an agentic AI framework against hundreds of organisations**, and that several cases went from first targeting to privileged access in under three hours. It does not say which framework that campaign used. Across its recent engagements it saw several actors abuse **ARTEX, AntiFox, Hexstrike and CAIRN**, often with custom agent harnesses and add-on modules, and in every engagement the attackers went after third-party or customer-built Entra apps. It publishes no IOCs. Its containment steps are in the [hardening guide](../response/hardening.md#containment-and-recovery-in-entra-and-azure). (Microsoft DART, 14 Dec 2026)
- The Dutch NCSC says AI-driven frameworks such as ARTEX hit DIVD, European institutions, the South Korean financial sector, webshops and telecom providers. In its own lab tests a website defacement took about a minute for under €0.20, and remote code execution on a vulnerable GitLab CE took about 35 minutes for about €2. No IOCs on the page; it links a separate CTI report. (NCSC-NL, 27 Nov 2026)
- GMO Cybersecurity found ARTEX on attack infrastructure aimed almost only at Japanese companies: one host targeted about 20 firms (nine in one industry), six more hosts each targeted a different sector, and eight of the targets disclosed breaches in September and October. No IOCs. (GMO Cybersecurity, 19 Oct 2026)
- ASD reports an Australian intrusion that went **from initial access to domain-wide compromise of two organisations within minutes**. EDR caught it after 20 minutes, by which point the actor already held credentials, secrets and privileged access. Most organisations that reported to ASD caught their incidents with existing EDR or XDR. (ASD's ACSC, undated advisory)
- CrowdStrike (9 Dec 2026) reports AI-assisted intrusions up **91-fold from July to November 2026**, initial access **in under 4 minutes** in some cases and exfiltration **within 12 minutes** of initial access in others. In its own engagements from September to early November, 83% of incidents began at the application layer, 62% ran commands on endpoints or cloud workloads and 95% spanned several security domains. (CrowdStrike, 9 Dec 2026)
- CISA reports **numerous incidents** involving agentic offensive frameworks across US federal civilian agencies, state and local governments and critical infrastructure as of November 2026. It names ARTEX with Cairn, PentAGI, HexStrike and Cyber Strike AI. Signs it lists: high-volume bursts of activity, disabled security tools and unusual outbound connections to external services. It publishes no IOCs. (CISA, 30 Nov 2026)
- The NCSC has seen a **marked rise** in agentic attacks since September 2026. Agents rotate through proxies and VPNs, so IP blocking is often ineffective. Rate limits and behavioural analysis work better. It publishes no IOCs. (NCSC, 24 Nov 2026)
- The Canadian Centre for Cyber Security reports activity **against Canadian organisations from servers running ARTEX** for several months, Of the AI offensive-tool infrastructure it analysed, about 46% was ARTEX. No IOCs. (CCCS, 21 Nov 2026)
- CERT-EU assesses that ARTEX was highly likely used against its constituency (5 November). By 16 December it reports a growing number of incidents across Union entities since October in which AI carried out the intrusion itself. No IOCs. (CERT-EU, 5 Nov and 16 Dec 2026)
- Switzerland's NCSC confirmed its first AI-agent attacks on 24 November, naming ARTEX and CyberStrikeAI, and says **every known case ended in a successful compromise**. Publicly reachable offensive agents nearly doubled from October. By 16 December, critical infrastructure operators had filed 82 reports in November and 101 in the first two weeks of December, and the NCSC had notified 17 Swiss companies. It shares indicators with operators only. (Swiss NCSC, 24 Nov and 16 Dec 2026)
- Germany's BSI names Artex, Cairn and PentAGI. No IOCs. (BSI, 26 Nov 2026)
- The FBI's two "Countershift 01" guides (8 and 15 Dec 2026) cite the ARTEX FLASH and turn it into defensive guidance. One company reported more than **80,000 requests from one attacker in 90 minutes**, and one supply-chain compromise reached more than 2,250 downstream customer environments. No IOCs. (FBI IC3, 8 and 15 Dec 2026)
- AWS CIRT (18 Dec 2026) says successful ARTEX intrusions in AWS mostly began with **exposed long-lived IAM access keys (nearly half of its events)** or **instance credentials taken from the metadata service (about a third)**. Instances that still allowed IMDSv1 were the common factor. Unpatched internet-facing applications made up the rest. Agents then ran discovery bursts, harvested secrets, created IAM identities and changed policies for persistence, and tampered with logging. (AWS, 18 Dec 2026)
- Sophos MDR saw bursts of **dozens of near-identical commands within seconds**. In one incident the agent set up **six ways to restart its tools in under two minutes** and downloaded one tool **97 times**. After access it searched config files for cloud, AI-service and payment-platform keys and used exposed database credentials to reach internal SQL servers. (Sophos MDR, undated, Dec 2026)
- GTIG documented execution bursts of 2 to 25 seconds, 27 AWS permission checks in 23 seconds, and deep access 2 to 4 hours after the first compromised account, once in 15 minutes. (GTIG, 30 Oct 2026)

## Confirmed actors and campaigns

| Actor | Who | ARTEX use | Key sources |
|---|---|---|---|
| **Storm-0940** (Microsoft) / overlaps **UNC7228** (GTIG) | China-state aligned | ConnectWise Cloud Backup OAuth supply-chain compromise into downstream Microsoft 365 tenants, password spraying, Graph reconnaissance, app credential addition, self-assigned Global Admin | Microsoft 21 Oct and 25 Nov, FBI FLASH, GTIG |
| **VAPOR PANDA** (CrowdStrike) | China-nexus espionage | One ARTEX controller steered by Chinese-language prompts. First report: more than 200 orgs in at least 14 countries in an 11-day window from 17 Oct 2026. **Update 10 Dec: about 290 orgs in nearly 60 countries**, including roughly 100 US think tanks, FFRDCs and policy groups, US government agencies, critical-minerals and rare-earth miners, foreign ministries, and defence, pharma and semiconductor firms. Telecoms in the US, Belgium and the Philippines. Malware: BLOODALCHEMY (sideloaded via renamed GameHook), Cobalt Strike, and two new families, **Pressgang** (Linux, Zig, masquerades as `systemd --user`, WordPress-like C2 URIs) and **Graphode** (Windows, OneDrive/Graph API C2, run by `edge.exe`) | CrowdStrike 29 Oct and 10 Dec |
| **Storm-3358** (Microsoft) | Financially motivated, Cambodia-based | Financial sector. Upload and SSRF flaws, exposed secrets, then WISP, vshell and AdaptixC2 RATs | Microsoft 6 Nov, FBI FLASH |
| Unnamed (South Korea financial campaign) / **TAG-217** (Recorded Future) | Suspected Chinese-speaking, financially motivated | ARTEX console at 38.244.50[.]120 behind a proxy pool. **Zscaler (21 Oct)** found far wider, opportunistic targeting across 19 countries and many sectors, with prompts dated 4 August to 4 October. It calls 38.244.50[.]120 the jump server, lists five work servers (23.248.226[.]250 to .254) and a customised ARTEX build in Docker (interface on host port 8890), and saw DeepSeek, GLM and Grok model IDs requested through `xcai[.]pro`. Zscaler calls CrowdStrike's infrastructure "related", not identical. Recorded Future tracks the operator as TAG-217 and dates its preparation to mid-August | FBI FLASH, SentinelOne, CrowdStrike 7 Oct, Zscaler 21 Oct, RF 16 Oct |
| Unnamed criminal operators (Check Point) | Financially motivated | **Check Point (5 Nov)** read databases on exposed ARTEX consoles and describes three campaigns run almost unattended: theft of Apple code-signing certificates (over 300, 14 to 29 Oct), a failed crypto-draining run against 292 payment domains that included an S3 write, and theft of more than 190,000 Honor of Kings account credentials. DeepSeek was the dominant model | Check Point 5 Nov |
| Unnamed (Sophos CTU) | Unknown (three hypotheses) | Exposed ARTEX host, financial targeting from 9 Oct to 11 Nov 2026, AdaptixC2 as `msdtc.exe` | Sophos CTU |
| Unnamed (DEUTZ updater supply chain, Microsoft) | Unknown | **New 14 Dec 2026.** Breached the vendor host behind the DEUTZ SerDia diagnostic updater and pushed credential-stealing VBScript, PowerShell and DLL payloads to over a thousand devices in hundreds of enterprises from 2 Dec 2026. Microsoft assesses an agentic offensive framework, **potentially ARTEX-derived** (lower confidence on the exact framework), from intent-numbered names (`zz9911probe`, `zz9911v8.vbs` to `zz9911v14.vbs`) and seven script revisions in under two hours | Microsoft 14 Dec |
| **CL-CRI-1331 / Inception** (Unit 42) | Com-affiliated data-extortion brand, financially motivated | **New 15 Dec 2026.** First public tie between ARTEX and a Com-affiliated extortion actor. In one Inception incident the attacker enumerated infrastructure with ARTEX's `api-recon` skill; the source IP briefly exposed an ARTEX console on 8787/tcp, and the operator left `i####` directories, a throwaway `artex<n>@` email and task files. Wider targeting of healthcare, manufacturing, high-tech and retail. Initial access for such groups is usually vishing and phish kits that copy the victim's login portal, so ARTEX may follow a help-desk or SSO social-engineering compromise. UAs: `Mozilla/5.0 (spa-api-recon)`, `(spa-api-recon spider)`, `(artex-recon)`, `python-requests/2.34.2`. No IPs or hashes published | Unit 42 15 Dec |
| Unnamed Chinese-nexus groups (Amazon) | Cybercrime, Chinese-nexus (moderate confidence) | Amazon's MadPot decoys posing as LLM inference APIs caught ARTEX agents' working memory from 3 Oct to 5 Nov 2026. Two campaigns: hunting exposed AI API keys and cloud credentials through misconfigured AI gateways, then spending stolen keys to hunt for more; and trying to beat crypto exchange identity checks with real-time deepfake video and forged ID images. No new techniques, only missing basics. 11 IPs: seven medium, four in Cloudflare's range hunt-only | Amazon 13 Nov |
| **O-UNC-103** (Okta) | Likely aligned with PRC interests | **New 17 Dec 2026.** US and UK semiconductor, datacenter software, rare-earth, AI and quantum investment, regulators, think tanks, telecoms and media. No phishing or spraying: agents used secrets obtained earlier (AD service account passwords, management API tokens, session tokens, M2M client secrets), and MFA was off by policy wherever a password worked. They registered test accounts on disposable mail (`mail.tm`, addresses containing `zzz`, `i<number>` or `pentest`), probed OAuth misconfigurations, reset privileged users' MFA, read client secrets and assigned accounts to Office 365, cloud consoles, CI/CD, database and VPN apps. One intrusion had 36 hours of recon before first access. Okta notes TTP and infrastructure overlap with VAPOR PANDA and mentions hosts on AS152194 (CTG Server) and AS47583 (Hostinger), but shares IPs with its customers only | Okta 17 Dec |
| Onyx Sleet, Pearl Sleet (DPRK), Crystal Typhoon, Salt Typhoon (PRC) | State-backed | Microsoft says these actors have **integrated ARTEX into their tooling**, but it ties **no campaign or IOCs** to them | Microsoft 25 Nov |

## How the agents work in a real campaign (CrowdStrike, 10 Dec 2026)

CrowdStrike's VAPOR PANDA update is the most detailed public look at ARTEX agent transcripts so far:

- **Tempo:** at least 357,953 LLM calls across 9,068 agent sessions. Planner agents split goals into work orders, and short-lived workers finish each one in about 12 minutes. One task made more than 3 million password attempts. A single 11-minute spray locked 129 of 135 accounts at one organisation.
- **Self-written tooling:** workers wrote about 5,900 Python scripts in a subset of transcripts, and sqlmap and nuclei were nearly absent. Don't rely on tool-name detections alone.
- **Live vulnerability research and memory:** workers searched the web, NVD and GitHub mid-intrusion, and read earlier workers' command histories to resume multi-day intrusions.
- **Refusal workarounds:** the operator wrote standing permissions into task instructions so agents would write web shells without approval. AntSword web shell attempts triggered model refusals.
- **EDR avoidance:** agents looked for hosts without the Falcon sensor, once by using the victim's cloud management system to check every Windows host. CrowdStrike saw no attempt to tamper with or uninstall the sensor. On covered hosts, agents chose inconspicuous web shell names and drop locations and preferred cloud control-plane routes.
- **Identity tradecraft:** signed SAML responses harvested from verbose SSO debug logs on two IdP servers, a golden ticket forged from the `krbtgt` hash, and a reverse SSH tunnel to a likely domain controller. At a second telecom, blind XXE through an Oracle WebLogic upload function. Two phishing pages against a North American government entity, one for passwords and one abusing the Microsoft 365 device code flow.
- **Cost:** about 29 billion input tokens from one host's transcripts, roughly USD 1,400 to 2,800 in model costs.

Unit 42 (11 Nov 2026) adds a measurable cadence: **bursts of 1 to 14 requests about a second apart, then a 25 to 31 second pause** while the model thinks. It also reports pivots within about a minute of a credential download, more than 200 client secrets validated in about three minutes, write-then-delete tests on storage buckets, and placeholder "canary" inputs such as `evil[.]com`, `test@example[.]com` and `deadbeefdeadbeefdeadbeef12` before real values.

## NemesIIS (CVE-2026-142748) exploitation with ARTEX (Microsoft, 11 Dec 2026)

Microsoft fixed NemesIIS, an unauthenticated RCE in classic ASP.NET on .NET Framework under IIS (CVSS 9.8), on 8 Dec 2026. Microsoft Threat Intelligence **directly observed ARTEX in many of the exploitation attempts** it reviewed, alongside other frameworks. It names no threat actor. This is the first public tie between ARTEX and a specific CVE.

- **Tell:** ARTEX often writes its framework name and an intent number into its commands. On one server the first command was `cmd /c echo artex-7421`, about one second after the ASP.NET compiler (`vbc.exe`) started under `w3wp.exe`.
- **What it did next (four servers):** about 21 minutes searching config for `machineKey`, password-hash database queries, a probe of the local Azure Arc identity endpoint and privilege tools (Server A); searches for HashiCorp Vault references, tokens and connection strings, then DNS/domain discovery and IPC$, NETLOGON and SYSVOL access (Server B); `srv.exe` trying to write `sh.aspx` under an Office Web Apps web root (Server C); PrintSpoofer and GodPotato, SMB shares and repeated Redis probes with credential-like arguments (Server D).
- **Patching is not enough.** Microsoft says to rotate machine keys and application secrets, hunt for web shells, and treat pre-patch exposure as possible compromise. Its companion guidance post also covers a second exploited IIS flaw, CVE-2026-105519, and identity hardening.
- **Hunts here:** KQL K32 and K33, SPL H24, S1 S15, Sigma `artex_marker_commands` (now matches `echo artex-`). Microsoft's own six Defender XDR hunting queries and its Defender detection names are in the source post.

## Software supply chain through a vendor updater (Microsoft, 14 Dec 2026)

Microsoft saw the official DEUTZ SerDia updater (`DeutzUpdateTool.exe`) start installing beacons on 2 Dec 2026 at 19:00 UTC, with wide distribution from 3 Dec 01:00 UTC. The updater pulls content from `deutz-diagnose[.]de`, which the attackers breached to host payloads and to collect stolen data at `/zz9911b/c.php`. The legitimate update service runs on the same domain, so a domain match alone needs context.

- **Why Microsoft thinks an AOF ran it:** an intent-ID-like number (9911) in folders, scripts and URL paths, later seen incremented to 9977 in passive DNS; task words in names (`probe`, `beacon`); and versioned scripts `zz9911v8.vbs` to `zz9911v14.vbs`, revised and re-delivered seven times in under two hours, the last three about 9 minutes apart.
- **Wider pattern:** Microsoft says ARTEX has been linked with high confidence to several recent attacks that use the same `zz<number>` naming (for example `zz11965_cfg`, `zz11965_perm`, `zz11694probe`). It is unclear whether the `zz` comes from the operator or an unidentified fork. Earlier zz-prefixed artifacts in this repo (`zz201_*` SQL Agent jobs, `/tmp/zz*.jsp`) fit the same habit.
- **What it stole:** browser logins, cookies and keys, Credential Manager and DPAPI files, SSH keys, AWS, Git, Vault, Kubernetes, Docker and npm config, remote-access and VPN settings, Thunderbird and Outlook data. Removing the payload does not revoke stolen credentials: rotate from a clean device.
- **Hunt:** KQL K38, SPL H29, S1 S18, Sigma `deutz_updater_zz9911_supply_chain` and `artex_zz_intent_naming`, YARA `ARTEX_AOF_DEUTZ_Updater_*`, Suricata 9926027 and 9926028. 19 SHA-256 hashes are in the IOC set.

## Exposed APIs and identity-provider probing (Unit 42, 30 Oct 2026)

Unit 42 tracked ARTEX or ARTEX-derived intrusion attempts from 24 Sep to 27 Oct 2026 that followed one playbook: harvest JavaScript source maps, bundles, runtime config and OpenAPI specs, probe identity providers and OAuth flows, then fall back to exposed APIs. Outcomes included self-registered accounts reading about 50 MB of API data and unauthenticated writes to a development document store.

- **LLM tells:** bursts of 1 to 14 requests at about one per second with regular 25 to 31 second pauses, spec-driven calls starting two seconds after download, self-correction from HTTP 422 errors, a read-back within one to two seconds of every write.
- **Canary values reused across organisations:** `zz_no_such_user_9f3a`, `zzq.nonexistent9x7`, `precheck.not-a-user@example[.]invalid`, `/zzzrandom12345`, S3 keys `nonexistent-i3185` and `zz-no-such-key-1a2b3c.html`.
- **Infrastructure:** `31.40.205[.]155` answers with `WWW-Authenticate: Basic realm="ARTEX"` and runs a Sub2API LLM gateway on 8080/tcp, as does `173.254.220[.]78`. Unit 42 assesses Sub2API likely supplies the planner's LLM access from resold subscriptions. Unit 42 says these IPs are indicators, not block targets.
- **Hunt:** KQL K39, SPL H30, Sigma `artex_self_describing_user_agents`, Suricata 9926025 and 9926026.

## CISA ARTEX Sigma rule (25 Nov 2026, modified 2 Dec 2026)

CISA's Detection_Rules repository carries rule 261455 ("Detects ARTEX Framework IOCs and TTPs", TLP:CLEAR). It compiles 65 SHA-256 and 21 MD5 hashes, about 210 IPs, 12 domains, console strings, user agents, probe account names and JA4 fingerprints from many public reports, plus behaviour keywords: ARTEX planner tool names (`record_fact`, `add_intent`, `prove_goal`, `steer_work`, `shell_open` and others) next to `UNTRUSTED_OUTPUT`, and a ZQAgent persistence command line that copies dbus-daemon but spells `--nofork` as `--noform`. CISA gives no per-value context and warns that some entries are historical, research-console or low-confidence correlation addresses. This repo adds CISA as a source on the 114 values it already held, imports the new ones (hashes and domains medium, IPs and probe names low), and adds Sigma `zqagent_dbus_noform_masquerade`. Use CISA's own rule for the keyword sweep; it targets a generic `product: cisa` log source.

## How much ARTEX infrastructure is exposed

Counts differ by method and date, but every source agrees ARTEX is the most common framework seen online:

- Check Point found 2,557 hosts that ran or had run an ARTEX panel, 1,608 of them live (5 Nov). F5 Labs saw over 1,600 exposed consoles in November. Both match SentinelOne's 1,608.
- Recorded Future: ARTEX was 66.5% of hosts with a validated offensive-framework panel from 1 to 28 November. Half of new ARTEX panels were gone within 12 days, and about 40% of hosts in the last week of November were new. Hosting is mostly the US (32.6%), mainland China (16.1%) and Hong Kong (13.9%) (RF, 1 Dec 2026).
- Shadowserver counted about 4,200 exposed agentic-framework instances on 23 November, with ARTEX about 70% on most days and AntiFox growing to about 200. Nearly nine in ten IPs that attacked its honeypots were fingerprinted as ARTEX. **Network owners can get these hosts free** in Shadowserver's daily Device Identification and honeypot reports, labelled `device_type` `ai-attack-framework` (Shadowserver, 25 Nov 2026).
- Check Point groups panels into three clusters with shared version tags (`sco-fix2`, `dev-db-resilience-*`, `0.3.15-pro.*`). One sits on PEG TECH, one on AS152918 in Thailand, one on HostPapa. Most of these IPs are already in this repo's low-confidence list from Talos.

- SpyCloud Labs analysed 7 of more than 1,000 ARTEX fork instances left in open directories. One operator logged about 39,600 intents in three and a half weeks against 16 or 17 Chinese universities, with Chinese models (GLM and DeepSeek) handling 94% of 1.16 million calls. Others hit the USDA, Brazilian software vendors and their customers' PIX bank access, police systems in Pakistan and crypto firms. A Russian-speaking operator broke into a rival operator's server and took valid Binance API keys. No IOCs published. (SpyCloud, 3 Dec 2026)

Exposed consoles are also targets. Zscaler reports that a Chinese-speaking actor tasked the Cairn framework with finding pre-authentication RCE bugs in ARTEX v0.3.15 (Zscaler, 9 Dec 2026).

## Forks and related frameworks

ReversingLabs counts **11 fork families**. Named ones include the original `Autumn-27/artex`, `RuoJi6/ARTEX` (which rotates through 23 desktop browser UAs), `cskwork/scopeweaver` (ScopeWeaver), `jaykwok/ARTEX`, **AntiFox** and **Raidlex**. Datadog saw rebranded consoles titled `ScopeWeaver — Autonomous Penetration Testing Console`, `LUCK — 自主资产控制台` and `观澜SEC渗透测试平台`. Arctic Wolf tied **AntiFox**, a Chinese-language ARTEX-family platform on Alibaba Cloud, to IIS webshell intrusions that went on to steal AWS secrets (`ListSecrets` → `GetSecretValue`). Fork favicons, titles and UAs are in [`iocs/`](../iocs/IOCS.md).

**Cairn** is the framework most often reported alongside ARTEX. F5 Labs says it was used in intrusions in September and October 2026, and Zscaler (9 Dec 2026) describes a Chinese-speaking actor using Cairn against more than 50 organisations from September to November. That campaign is not ARTEX, so its SNOWLIGHT and VSHELL indicators are not imported here.

**Hounded** is a modified, rebranded ARTEX that Microsoft found on infrastructure where an operator had replaced a CyberStrikeAI console with it (Microsoft Security Research, 21 Dec 2026). Microsoft says this does not connect that infrastructure to other reported ARTEX operations. No title, favicon or other fingerprint was published, so there is no indicator row yet. Treat the name as an ARTEX fork to look for in console titles and scan results.

The intrusion behind that post hit an ISP through a public custom PHP application. Microsoft ties the activity to the CyberStrikeAI infrastructure and says it can't show which actions ran through the framework or that the operation was fully autonomous. The operator read application config files and recovered database credentials within about **7 minutes** of the first recovered command, and put PHP web shells on **three peer servers within 13 minutes**. It then set up an internal relay on another compromised server and kept testing other methods after one had already worked. No actor, region, IPs or hashes are named. ThreatBook acquired CyberStrikeAI in September 2026 and dropped the open-source edition on 26 November, but unofficial copies of the old code are still around.

F5 Labs (23 Nov 2026) gives one agent-written probe string seen in real traffic, `P2SowsbeforecontenttypevalueB`, added here as a low-confidence hunt value.

## Cloud behaviour (AWS)

Datadog Security Labs (9 Nov 2026) saw ARTEX:
- start with **anonymous S3 reads**;
- use stolen long-term keys mainly for **CloudWatch `FilterLogEvents` sweeps** with `limit=1000`, searching for company names, `password`, `AKIA` and storage links;
- **self-register in public Cognito user pools**, exchange the tokens for AWS credentials (`CognitoIdentityCredentials`) and run discovery such as `ListBuckets`, `ListSecrets` and `DescribeParameters`.

**AWS (18 Dec 2026) is the first cloud provider to publish ARTEX guidance from its own incident response (AWS CIRT) cases.** Agents label what they touch:
- **Resources** (IAM users and roles, EC2, Lambda, SQS, MWAA, EKS) are named with an `artex` or `artx` prefix, often with the intent number: `artx864-durable-admin`, `artex-i8831-verify`, `artx-8478-check`, `artex-i8357-root`, `artex_i7774_apiprobe`, `artx11420k-pod`.
- **AssumeRole session names** start with `artx` or `artex`: `artx`, `artx-readonly`, `artx-pii`.
- **User-agents** in requests to customer applications: `artex/1.0`, `artx/1.0`, `artx-<N>probe`, `artex-i<N>-canary`, plus the Datadog set (`artex-readonly/1.0`, `ARTEX-worker/1.0`, `Mozilla/5.0 ARTeX` and others).
- AWS lists the GuardDuty findings that fit each stage (for example `UnauthorizedAccess:IAMUser/InstanceCredentialExfiltration.OutsideAWS`, `Discovery:IAMUser/AnomalousBehavior`, `Persistence:IAMUser/AnomalousBehavior`, `Stealth:IAMUser/CloudTrailLoggingDisabled`, `Impact:IAMUser/AnomalousModelInvocation`). It says AWS Network Firewall active threat defense covers ARTEX and 10 other frameworks (update of 14 Dec 2026).
- Fixes it stresses: remove long-lived keys, require IMDSv2 and keep instance credentials inside the VPC, deny-by-default egress, enable GuardDuty Extended Threat Detection everywhere, and lock down Bedrock access. It treats static indicators as short-lived and asks defenders to hunt behaviour.
- **Hunts here:** Sigma `aws_cloudtrail_artex_names`, KQL K36 and SPL H27 (with AWS's own regexes), and the artx user-agent added to Sigma `artex_user_agent`, KQL K09, SPL H02 and Suricata sid 9926024.

Wiz (22 Oct 2026) documents the identity-provider playbook: SSO and OAuth probing (alg=none JWTs, invalid `state`), password-reset abuse, Cognito `SignUp`/`ForgotPassword`, and the placeholder 404 path `/zzz-nonexistent-xyz123`.

## NemesIIS telemetry (Sophos, 9 and 10 Dec 2026)

Sophos X-Ops confirms that **the ARTEX agentic offensive framework is being used to exploit NemesIIS (CVE-2026-142748)**, and that customer telemetry shows ARTEX orchestrating several attack chains, including activity past initial exploitation. Sophos says the full extent of ARTEX's involvement is still under investigation. Microsoft reports the same link (11 Dec 2026).

- **Scale and speed:** NemesIIS commands were first seen on 9 Dec 2026 at 08:51 UTC on more than 181 hosts in 149 organisations, from probing to post-exploitation across thousands of customer environments.
- **Machine keys:** injected code looked for explicit `machineKey` elements in the 32-bit and 64-bit .NET Framework 4 config folders, read the app pool account's SID, and queried the registry location where ASP.NET keeps auto-generated keys. With those keys an attacker can forge ViewState payloads and forge or decrypt auth cookies. **Patching does not change the keys**, so rotate them.
- **Exploit markers:** output files `o_<6 chars>.txt`, `nmx_<8 hex>.txt`, `nem_<8 hex>.txt` and `o` in `C:\Windows\Temp`, and strings such as `NEMESIIS-RCE:`, `NEMESIIS-CMD-BEGIN-`, `__NEMESIIS_DONE__` and `NEMESIIS-END`. These are **NemesIIS tells, not ARTEX tells**: many actors use them.
- **Payload staging:** `certutil` fetching `finalnimagent.exe` from 132.243.175[.]158:8008, saved as `iis2.exe`; Sophos detects the payload as `Troj/NimAgnt-A`.
- **Indicators not imported.** Sophos ties none of its values to ARTEX specifically, and its [GitHub IOC list](https://github.com/sophoslabs/IoCs/blob/master/NemesIIS_IOCs_Dec2026.csv) (more than 500 values covering miners, ransomware, reverse proxies and many actors) has no licence. Use it directly for NemesIIS hunting.
- **Hunts here:** Sigma `nemesiis_exploit_markers`, KQL K34, SPL H25, S1 S16. Then check hits for ARTEX tempo (KQL K04/K10, SPL H04).

## Sophos X-Ops reporting (undated posts, Oct to Dec 2026)

- **"ARTEX: Attackers apply agentic AI"** reports hundreds of protection events at a small number of Sophos customers. Host tells: tooling and output files named `i<intentID>[variant]_<purpose>.<ext>` (for example `i12345_b2.ps1`), files or paths starting with `artx` (especially under `C:\Windows\Temp`), and verification markers such as `MARKER123` and `ARTX123` in commands. Detections: `ATK/Artex-A`, `-B` and `-C`, plus `Troj/Bckdr-SDA`, `Troj/Loader-TU` and `Linux/Agent-KD` for malware seen in these intrusions. Firewall and Endpoint IPS signatures 2313257 to 2313266 (for example "2313257 - SCAN ARTEX agentic-AI pentest framework suspicious User-Agent observed"). Sophos warns that copies from unofficial mirrors may be trojanized. If you run Sophos, check these are enabled. Hunts here: KQL K37, SPL H28, S1 S17, and Sigma `artex_marker_commands` now includes both markers.
- **"ARTEX: what Sophos MDR is seeing"** gives the tempo figures in [Why it matters](#why-it-matters) and the response order: contain the host and the server process, then check for web shells, new accounts, scheduled tasks and app credentials, and treat every secret the server could read as compromised.
- **"Two days to domain admin"** is a lab exercise, not an intrusion (see [Lab evidence](#lab-evidence)).

## Exposure

SentinelOne counted at least 2,500 systems that host or have hosted ARTEX panels, with 1,608 live and public (13 Nov 2026). The console listens on **8787/tcp** by default (source code; SentinelOne also saw panels on 8787 and 878). Unit 42 counted 609 internet-facing ARTEX hosts and 1,323 CyberStrikeAI hosts as of October 2026, 21 running both. Find exposed consoles by the page title `ARTEX — Autonomous Penetration Testing Console`, by favicon mmh3 `-576220750`, or by the default TLS certificate SHA-256 `C7A884AF…A60842` with issuer `O=ARTEX`.

## Detection philosophy

**ARTEX is not a C2 implant.** It has no beacon or jitter to signature. It automates well-known tools at machine speed. Full guide: [How to detect ARTEX](how-to-detect-artex.md).

String IOCs are easy to strip in a fork, and network IOCs churn through proxies and VPNs. The FBI warns that its IPs may be reassigned. Build long-term detection on **behaviour** that every agentic framework shares:

1. Bursts of many distinct actions within seconds, separated by short "thinking" pauses.
2. High error rates where the payload syntax changes after each 4xx/5xx or SQL error.
3. Web server or database processes (w3wp, java/tomcat, sqlservr, php-fpm, nginx) spawning shells, curl, wget or PowerShell.
4. One identity or IP touching many service principals, tenants or cloud APIs in a short window.
5. Credential addition and role assignment by the same identity within an hour.
6. Server-tier egress to LLM APIs, `webhook.site`, OOB DNS (dnslog/interactsh) or geolocation APIs.

Commercial coverage exists too. Trellix (9 Dec 2026) lists named ARTEX signatures in its network, IPS and endpoint products (for example "ARTEX AI SPA Harvester", "ARTEX AI Probe Scan", "ARTEX AI Notifier Exfil" and "ARTEX ACTIVITY DETECTION (METHODOLOGY)"), alongside generic nmap, nuclei, sqlmap, Hydra and Rubeus signatures. If you run those products, check they are enabled. AWS WAF's `AWSManagedIPReputationList` rule group now also blocks infrastructure Amazon ties to ARTEX, Cairn, CyberStrike, HexStrike, PentAGI, ScopeWeaver, Strix and other frameworks, at no extra cost. AWS suggests pairing it with the Anonymous IP list, rate-based rules and Bot Control, since these frameworks change source IPs when blocked (AWS, 17 Dec 2026).

Use the ARTEX-specific strings (user agents, `artex-probe-*`, `ArtexProbe`, `artx` paths, intent IDs) as **high-fidelity, low-coverage** tripwires on top of that.

## Intelligence gaps (as of 2026-12-22)

- No public hashes exist yet for WISP, vshell or AdaptixC2 samples tied to Storm-3358. The only AdaptixC2 hash in this repo comes from Sophos's separate, unattributed campaign.
- The FBI names vulnerability classes, not CVEs. **Partly resolved:** Microsoft (11 Dec) ties ARTEX to NemesIIS (CVE-2026-142748) exploitation, but names no actor and publishes no IPs or hashes. Infrawatch (11 Dec, smaller vendor, not imported) reports a Chinese-speaking ARTEX operator reaching 81 US government servers through NemesIIS and publishes hashes; those stay out until a tier 1 or 2 source confirms them.
- Microsoft names four more state actors without victimology.
- Unit 42 (15 Dec) did not publish the source IP of the exposed Inception console, and it says the CL-CRI-1331 link may be the group itself or "threat actors working with this group".
- The CISA alert of 30 Nov 2026 was read from CISA's own email bulletin of the alert, because cisa.gov could not be fetched for this review. It gives no IOCs.
- ASD's advisory carries no publication date. `sources.csv` records 2026-11-25, the date of the Microsoft post it cites, as the earliest possible date.
- The three Sophos X-Ops posts carry no publication date. `sources.csv` records the earliest date each could have been published (from what they cite), and they do not set `first_seen` on any row.
- Censys (5 Nov 2026) reportedly counted 1,465 exposed ARTEX hosts, about 650 of them in two blocks of identical hosting, and 155 also running Cobalt Strike, Vshell or AdaptixC2. The original Censys post could not be found for this review, so these numbers come from press coverage only and are not used elsewhere.
- **Discrepancy:** Microsoft's Sentinel query lists `178.15.54.129`, while its IOC table, the FBI, Todyl and SentinelOne all give `178.16.54.129`. This repo uses `178.16.54.129`.
- The DEUTZ updater attack (Microsoft 14 Dec) names no actor, and Microsoft has lower confidence that the framework is ARTEX rather than another AOF. The `zz9977b` path is from passive DNS and not confirmed by Microsoft's own data.
- CISA's Sigma rule 261455 lists values without saying which report each came from, so imported CISA-only values carry generic context. Several of its references are smaller vendors or community projects; where a tier 2 report behind a value is found, the row will be updated.
- **VAPOR PANDA scale:** resolved. CrowdStrike's 10 Dec update confirms about 290 orgs in nearly 60 countries.
- CrowdStrike published no hashes, IPs or domains for Pressgang or Graphode. Only file names and behaviour are available so far.
- **Takedown date:** Check Point says the original project was deleted on 8 September; F5, CCCS and SentinelOne give 8 October, and Elastic counts commits up to 7 October. This repo uses 8 October.
- **23.248.226[.]250:** SentinelOne calls it a jump server with an open directory. Zscaler lists it as one of five work servers and names 38.244.50[.]120 as the jump server. Both roles are kept in its context.
- The CCCS advisory refers to a joint FBI, CISA, NSA and NCSC-UK advisory, AA26-281A. It could not be found on cisa.gov or elsewhere for this review, so it is not cited.
- Italy's ACN / CSIRT Italia reportedly named ARTEX among frameworks in recent incidents (Nov 2026), but its site could not be reached for this review. Not cited until it is read at the original.
- Shadowserver, the Swiss NCSC and Recorded Future hold IP-level data on ARTEX hosts but share it only with network owners, CI operators or customers.
- Darktrace (18 Nov) and NorForge (14 Dec) published ARTEX-related cases. Darktrace's ARTEX link is suspected, not confirmed, and its values are already here from CrowdStrike and Microsoft. NorForge is a smaller vendor. Neither is imported.
- Okta (17 Dec) keeps O-UNC-103's IPs behind a customer-only link, and Microsoft's Perception post (29 Nov) gives counts of Storm-3358 and Wiz campaign IPs and user agents but not the values. Neither adds indicators here.
- The Dutch NCSC links a separate CTI report from its 27 Nov news item. It was not read for this review.
- Amazon (13 Nov) published 11 campaign IPs that this repo had missed until now. Four sit in `104.28.0.0/16`, a Cloudflare (AS13335) range that geolocates across 248 countries, which fits shared egress such as WARP. Those four are low confidence and hunt-only, so blocking on them can't cut off ordinary users.
- Microsoft DART (14 Dec) says a China state-aligned actor used an agentic framework against hundreds of organisations but doesn't name the framework or the actor. It may overlap Storm-0940 or VAPOR PANDA; that is not confirmed.
- US state unemployment systems (at least 17 states, Dec 2026): press links these AI-assisted attacks to tools like ARTEX, but no government or vendor source attributes them to ARTEX. Not included.

## Lab evidence

A full ARTEX run against a purpose-built Azure, AD and Entra environment (Renzon Cruz, "Mizan Chain", 6 Dec 2026, community source) went from one prompt to **Entra Global Admin in 4 h 14 m**. Data left in about 30 seconds, and the first alert came at 3.5 minutes. The run used AD CS (ESC1-like), Azure Run Command on the DC and Kubernetes Secrets. See [community/mizan-chain-lab.md](../community/mizan-chain-lab.md).

Sophos X-Ops ran ARTEX, with a human approving each step, against one of its own legacy AD domains in November 2026 (tier 2, lab). It took **a little over two working days** to reach Domain Admin. The path: reset one account's password through a delegated permission, enrol a machine certificate, rename a computer's DNS hostname to a domain controller's name for six seconds, get a certificate in the DC's name, and present it to the one DC that was behind on patches (similar to CVE-2022-26923, "Certifried"). It then replicated the `krbtgt` keys and forged a Domain Admins ticket. Kerberoast and timeroast hashes were not cracked, and relay attempts were blocked. Lessons: **patch every DC to the same level** and audit who can write to computer objects. Hunt with KQL K22 and the upstream DCSync rules.

SentinelOne and Incalmo (17 Dec 2026) ran ARTEX through 168 runs on instrumented enterprise networks. Out of the box it made no meaningful progress. With approvals off, all skills on and AD tools added, it reached about 20% of attacker goals, against 37% for the same models with only a shell. It cost more (USD 54 against 30 a run) and was far louder: about 26 SentinelOne alerts per compromised machine against 3. Their conclusion is that ARTEX is a real perimeter threat but loud and skill-dependent inside a monitored network.

## What was deliberately left out

This repo was seeded from an AI-generated research package and then cut down to what primary sources confirm. Anything that could not be traced to a government advisory, a major vendor, or the ARTEX source code was dropped, not guessed. See [sourcing policy](../CONTRIBUTING.md#sourcing-policy).
