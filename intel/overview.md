# ARTEX threat overview

_Last reviewed: 2026-12-17 (CISA alert of 30 Nov added; NCSC and ASD now listed in sources.csv; also CrowdStrike leadership guidance, Sophos NemesIIS telemetry). TLP:CLEAR._

## What ARTEX is

ARTEX is an open-source, LLM-driven autonomous penetration testing framework. It is written in Go and has a Next.js web console backed by PostgreSQL. It was first published on GitHub by the developer `Autumn-27`, and the current public repository is [BaaRai/ARTEX](https://github.com/BaaRai/ARTEX). It turns a natural-language goal into multi-step offensive work across cooperating agents: a **planner** splits the goal into "intents", **workers** run real shell tools inside disposable containers (nmap, curl, ffuf, nuclei, sqlmap, Playwright), and a **reporter** writes up findings. (FBI FLASH 261113, GTIG, Microsoft, source code)

ARTEX ships **without a built-in model**. Operators connect it to Anthropic, OpenAI or OpenAI-compatible APIs. In malicious campaigns these are often Chinese-origin or open-weight models (DeepSeek, GLM, Grok), reached through resellers such as `xcai[.]pro` (FBI FLASH 261113). Model and key failover pools mean that banning one API account does not stop an operator.

**ARTEX is dual-use.** Legitimate pentesters run it. Microsoft Defender flags its behaviour as `Behavior:Win64/ArtexAI` and does not treat it as malware outright. Seeing ARTEX traffic proves automation, not intent. Check it against your authorised testing first.

## Why it matters

The FBI, CISA, NCSC, ASD, Microsoft and Google all agree that **ARTEX uses no new exploits**. It chains familiar weaknesses at machine speed: exposed admin panels, leaked secrets, over-privileged cloud identities, default credentials, verbose errors and API flaws.

- Microsoft saw Storm-0940 go **from first targeting to privileged access in under three hours**. One campaign produced more than 151,000 failed sign-ins, peaking at 2,900 a minute. (Microsoft, 25 Nov 2026)
- ASD reports an Australian intrusion that went **from initial access to domain-wide compromise of two organisations within minutes**. EDR caught it after 20 minutes, by which point the actor already held credentials, secrets and privileged access. Most organisations that reported to ASD caught their incidents with existing EDR or XDR. (ASD's ACSC, undated advisory)
- CrowdStrike (9 Dec 2026) reports AI-assisted intrusions up **91-fold from July to November 2026**, initial access **in under 4 minutes** in some cases and exfiltration **within 12 minutes** of initial access in others. In its own engagements from September to early November, 83% of incidents began at the application layer, 62% ran commands on endpoints or cloud workloads and 95% spanned several security domains. (CrowdStrike, 9 Dec 2026)
- CISA reports **numerous incidents** involving agentic offensive frameworks across US federal civilian agencies, state and local governments and critical infrastructure as of November 2026. It names ARTEX with Cairn, PentAGI, HexStrike and Cyber Strike AI. Signs it lists: high-volume bursts of activity, disabled security tools and unusual outbound connections to external services. It publishes no IOCs. (CISA, 30 Nov 2026)
- The NCSC has seen a **marked rise** in agentic attacks since September 2026. Agents rotate through proxies and VPNs, so IP blocking is often ineffective. Rate limits and behavioural analysis work better. It publishes no IOCs. (NCSC, 24 Nov 2026)
- AWS CIRT (18 Dec 2026) says successful ARTEX intrusions in AWS mostly began with **exposed long-lived IAM access keys (nearly half of its events)** or **instance credentials taken from the metadata service (about a third)**. Instances that still allowed IMDSv1 were the common factor. Unpatched internet-facing applications made up the rest. Agents then ran discovery bursts, harvested secrets, created IAM identities and changed policies for persistence, and tampered with logging. (AWS, 18 Dec 2026)
- Sophos MDR saw bursts of **dozens of near-identical commands within seconds**. In one incident the agent set up **six ways to restart its tools in under two minutes** and downloaded one tool **97 times**. After access it searched config files for cloud, AI-service and payment-platform keys and used exposed database credentials to reach internal SQL servers. (Sophos MDR, undated, Dec 2026)
- GTIG documented execution bursts of 2 to 25 seconds, 27 AWS permission checks in 23 seconds, and deep access 2 to 4 hours after the first compromised account, once in 15 minutes. (GTIG, 30 Oct 2026)

## Confirmed actors and campaigns

| Actor | Who | ARTEX use | Key sources |
|---|---|---|---|
| **Storm-0940** (Microsoft) / overlaps **UNC7228** (GTIG) | China-state aligned | ConnectWise Cloud Backup OAuth supply-chain compromise into downstream Microsoft 365 tenants, password spraying, Graph reconnaissance, app credential addition, self-assigned Global Admin | Microsoft 21 Oct and 25 Nov, FBI FLASH, GTIG |
| **VAPOR PANDA** (CrowdStrike) | China-nexus espionage | One ARTEX controller steered by Chinese-language prompts. First report: more than 200 orgs in at least 14 countries in an 11-day window from 17 Oct 2026. **Update 10 Dec: about 290 orgs in nearly 60 countries**, including roughly 100 US think tanks, FFRDCs and policy groups, US government agencies, critical-minerals and rare-earth miners, foreign ministries, and defence, pharma and semiconductor firms. Telecoms in the US, Belgium and the Philippines. Malware: BLOODALCHEMY (sideloaded via renamed GameHook), Cobalt Strike, and two new families, **Pressgang** (Linux, Zig, masquerades as `systemd --user`, WordPress-like C2 URIs) and **Graphode** (Windows, OneDrive/Graph API C2, run by `edge.exe`) | CrowdStrike 29 Oct and 10 Dec |
| **Storm-3358** (Microsoft) | Financially motivated, Cambodia-based | Financial sector. Upload and SSRF flaws, exposed secrets, then WISP, vshell and AdaptixC2 RATs | Microsoft 6 Nov, FBI FLASH |
| Unnamed (South Korea financial campaign) | Unknown | ARTEX console at 38.244.50[.]120 behind a proxy pool | FBI FLASH, SentinelOne |
| Unnamed (Sophos CTU) | Unknown (three hypotheses) | Exposed ARTEX host, financial targeting from 9 Oct to 11 Nov 2026, AdaptixC2 as `msdtc.exe` | Sophos CTU |
| **CL-CRI-1331 / Inception** (Unit 42) | Com-affiliated data-extortion brand, financially motivated | **New 15 Dec 2026.** First public tie between ARTEX and a Com-affiliated extortion actor. In one Inception incident the attacker enumerated infrastructure with ARTEX's `api-recon` skill; the source IP briefly exposed an ARTEX console on 8787/tcp, and the operator left `i####` directories, a throwaway `artex<n>@` email and task files. Wider targeting of healthcare, manufacturing, high-tech and retail. Initial access for such groups is usually vishing and phish kits that copy the victim's login portal, so ARTEX may follow a help-desk or SSO social-engineering compromise. UAs: `Mozilla/5.0 (spa-api-recon)`, `(spa-api-recon spider)`, `(artex-recon)`, `python-requests/2.34.2`. No IPs or hashes published | Unit 42 15 Dec |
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

## Forks and related frameworks

ReversingLabs counts **11 fork families**. Named ones include the original `Autumn-27/artex`, `RuoJi6/ARTEX` (which rotates through 23 desktop browser UAs), `cskwork/scopeweaver` (ScopeWeaver), `jaykwok/ARTEX`, **AntiFox** and **Raidlex**. Datadog saw rebranded consoles titled `ScopeWeaver — Autonomous Penetration Testing Console`, `LUCK — 自主资产控制台` and `观澜SEC渗透测试平台`. Arctic Wolf tied **AntiFox**, a Chinese-language ARTEX-family platform on Alibaba Cloud, to IIS webshell intrusions that went on to steal AWS secrets (`ListSecrets` → `GetSecretValue`). Fork favicons, titles and UAs are in [`iocs/`](../iocs/IOCS.md).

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

Commercial coverage exists too. Trellix (9 Dec 2026) lists named ARTEX signatures in its network, IPS and endpoint products (for example "ARTEX AI SPA Harvester", "ARTEX AI Probe Scan", "ARTEX AI Notifier Exfil" and "ARTEX ACTIVITY DETECTION (METHODOLOGY)"), alongside generic nmap, nuclei, sqlmap, Hydra and Rubeus signatures. If you run those products, check they are enabled.

Use the ARTEX-specific strings (user agents, `artex-probe-*`, `ArtexProbe`, `artx` paths, intent IDs) as **high-fidelity, low-coverage** tripwires on top of that.

## Intelligence gaps (as of 2026-12-20)

- No public hashes exist yet for WISP, vshell or AdaptixC2 samples tied to Storm-3358. The only AdaptixC2 hash in this repo comes from Sophos's separate, unattributed campaign.
- The FBI names vulnerability classes, not CVEs. **Partly resolved:** Microsoft (11 Dec) ties ARTEX to NemesIIS (CVE-2026-142748) exploitation, but names no actor and publishes no IPs or hashes. Infrawatch (11 Dec, smaller vendor, not imported) reports a Chinese-speaking ARTEX operator reaching 81 US government servers through NemesIIS and publishes hashes; those stay out until a tier 1 or 2 source confirms them.
- Microsoft names four more state actors without victimology.
- Unit 42 (15 Dec) did not publish the source IP of the exposed Inception console, and it says the CL-CRI-1331 link may be the group itself or "threat actors working with this group".
- The CISA alert of 30 Nov 2026 was read from CISA's own email bulletin of the alert, because cisa.gov could not be fetched for this review. It gives no IOCs.
- ASD's advisory carries no publication date. `sources.csv` records 2026-11-25, the date of the Microsoft post it cites, as the earliest possible date.
- The three Sophos X-Ops posts carry no publication date. `sources.csv` records the earliest date each could have been published (from what they cite), and they do not set `first_seen` on any row.
- Censys (5 Nov 2026) reportedly counted 1,465 exposed ARTEX hosts, about 650 of them in two blocks of identical hosting, and 155 also running Cobalt Strike, Vshell or AdaptixC2. The original Censys post could not be found for this review, so these numbers come from press coverage only and are not used elsewhere.
- **Discrepancy:** Microsoft's Sentinel query lists `178.15.54.129`, while its IOC table, the FBI, Todyl and SentinelOne all give `178.16.54.129`. This repo uses `178.16.54.129`.
- **VAPOR PANDA scale:** resolved. CrowdStrike's 10 Dec update confirms about 290 orgs in nearly 60 countries.
- CrowdStrike published no hashes, IPs or domains for Pressgang or Graphode. Only file names and behaviour are available so far.
- US state unemployment systems (at least 17 states, Dec 2026): press links these AI-assisted attacks to tools like ARTEX, but no government or vendor source attributes them to ARTEX. Not included.

## Lab evidence

A full ARTEX run against a purpose-built Azure, AD and Entra environment (Renzon Cruz, "Mizan Chain", 6 Dec 2026, community source) went from one prompt to **Entra Global Admin in 4 h 14 m**. Data left in about 30 seconds, and the first alert came at 3.5 minutes. The run used AD CS (ESC1-like), Azure Run Command on the DC and Kubernetes Secrets. See [community/mizan-chain-lab.md](../community/mizan-chain-lab.md).

Sophos X-Ops ran ARTEX, with a human approving each step, against one of its own legacy AD domains in November 2026 (tier 2, lab). It took **a little over two working days** to reach Domain Admin. The path: reset one account's password through a delegated permission, enrol a machine certificate, rename a computer's DNS hostname to a domain controller's name for six seconds, get a certificate in the DC's name, and present it to the one DC that was behind on patches (similar to CVE-2022-26923, "Certifried"). It then replicated the `krbtgt` keys and forged a Domain Admins ticket. Kerberoast and timeroast hashes were not cracked, and relay attempts were blocked. Lessons: **patch every DC to the same level** and audit who can write to computer objects. Hunt with KQL K22 and the upstream DCSync rules.

## What was deliberately left out

This repo was seeded from an AI-generated research package and then cut down to what primary sources confirm. Anything that could not be traced to a government advisory, a major vendor, or the ARTEX source code was dropped, not guessed. See [sourcing policy](../CONTRIBUTING.md#sourcing-policy).
