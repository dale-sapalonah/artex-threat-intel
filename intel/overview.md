# ARTEX threat overview

_Last reviewed: 2026-12-12 (community-source review added). TLP:CLEAR._

## What ARTEX is

ARTEX is an open-source, LLM-driven autonomous penetration testing framework. It is written in Go and has a Next.js web console backed by PostgreSQL. It was first published on GitHub by the developer `Autumn-27`, and the current public repository is [BaaRai/ARTEX](https://github.com/BaaRai/ARTEX). It turns a natural-language goal into multi-step offensive work across cooperating agents: a **planner** splits the goal into "intents", **workers** run real shell tools inside disposable containers (nmap, curl, ffuf, nuclei, sqlmap, Playwright), and a **reporter** writes up findings. (FBI FLASH 261113, GTIG, Microsoft, source code)

ARTEX ships **without a built-in model**. Operators connect it to Anthropic, OpenAI or OpenAI-compatible APIs. In malicious campaigns these are often Chinese-origin or open-weight models (DeepSeek, GLM, Grok), reached through resellers such as `xcai[.]pro` (FBI FLASH 261113). Model and key failover pools mean that banning one API account does not stop an operator.

**ARTEX is dual-use.** Legitimate pentesters run it. Microsoft Defender flags its behaviour as `Behavior:Win64/ArtexAI` and does not treat it as malware outright. Seeing ARTEX traffic proves automation, not intent. Check it against your authorised testing first.

## Why it matters

The FBI, NCSC, ASD, Microsoft and Google all agree that **ARTEX uses no new exploits**. It chains familiar weaknesses at machine speed: exposed admin panels, leaked secrets, over-privileged cloud identities, default credentials, verbose errors and API flaws.

- Microsoft saw Storm-0940 go **from first targeting to privileged access in under three hours**. One campaign produced more than 151,000 failed sign-ins, peaking at 2,900 a minute. (Microsoft, 25 Nov 2026)
- ASD reports an Australian intrusion that went **from initial access to domain-wide compromise of two organisations within minutes**. EDR caught it after 20 minutes. (ASD)
- GTIG documented execution bursts of 2 to 25 seconds, 27 AWS permission checks in 23 seconds, and deep access 2 to 4 hours after the first compromised account, once in 15 minutes. (GTIG, 30 Oct 2026)

## Confirmed actors and campaigns

| Actor | Who | ARTEX use | Key sources |
|---|---|---|---|
| **Storm-0940** (Microsoft) / overlaps **UNC7228** (GTIG) | China-state aligned | ConnectWise Cloud Backup OAuth supply-chain compromise into downstream Microsoft 365 tenants, password spraying, Graph reconnaissance, app credential addition, self-assigned Global Admin | Microsoft 21 Oct and 25 Nov, FBI FLASH, GTIG |
| **VAPOR PANDA** (CrowdStrike) | China-nexus espionage | One ARTEX controller steered by Chinese-language prompts. More than 200 orgs in at least 14 countries in an 11-day window from 17 Oct 2026, post-exploitation confirmed at 9. Telecoms in the US, Belgium and the Philippines, plus foreign ministries. BLOODALCHEMY backdoor sideloaded through a renamed GameHook binary | CrowdStrike 29 Oct |
| **Storm-3358** (Microsoft) | Financially motivated, Cambodia-based | Financial sector. Upload and SSRF flaws, exposed secrets, then WISP, vshell and AdaptixC2 RATs | Microsoft 6 Nov, FBI FLASH |
| Unnamed (South Korea financial campaign) | Unknown | ARTEX console at 38.244.50[.]120 behind a proxy pool | FBI FLASH, SentinelOne |
| Unnamed (Sophos CTU) | Unknown (three hypotheses) | Exposed ARTEX host, financial targeting from 9 Oct to 11 Nov 2026, AdaptixC2 as `msdtc.exe` | Sophos CTU |
| Onyx Sleet, Pearl Sleet (DPRK), Crystal Typhoon, Salt Typhoon (PRC) | State-backed | Microsoft says these actors have **integrated ARTEX into their tooling**, but it ties **no campaign or IOCs** to them | Microsoft 25 Nov |

## Forks and related frameworks

ReversingLabs counts **11 fork families**. Named ones include the original `Autumn-27/artex`, `RuoJi6/ARTEX` (which rotates through 23 desktop browser UAs), `cskwork/scopeweaver` (ScopeWeaver), `jaykwok/ARTEX`, **AntiFox** and **Raidlex**. Datadog saw rebranded consoles titled `ScopeWeaver — Autonomous Penetration Testing Console`, `LUCK — 自主资产控制台` and `观澜SEC渗透测试平台`. Arctic Wolf tied **AntiFox**, a Chinese-language ARTEX-family platform on Alibaba Cloud, to IIS webshell intrusions that went on to steal AWS secrets (`ListSecrets` → `GetSecretValue`). Fork favicons, titles and UAs are in [`iocs/`](../iocs/IOCS.md).

## Cloud behaviour (AWS)

Datadog Security Labs (9 Nov 2026) saw ARTEX:
- start with **anonymous S3 reads**;
- use stolen long-term keys mainly for **CloudWatch `FilterLogEvents` sweeps** with `limit=1000`, searching for company names, `password`, `AKIA` and storage links;
- **self-register in public Cognito user pools**, exchange the tokens for AWS credentials (`CognitoIdentityCredentials`) and run discovery such as `ListBuckets`, `ListSecrets` and `DescribeParameters`.

Wiz (22 Oct 2026) documents the identity-provider playbook: SSO and OAuth probing (alg=none JWTs, invalid `state`), password-reset abuse, Cognito `SignUp`/`ForgotPassword`, and the placeholder 404 path `/zzz-nonexistent-xyz123`.

## Exposure

SentinelOne counted at least 2,500 systems that host or have hosted ARTEX panels, with 1,608 live and public (13 Nov 2026). The console listens on **8787/tcp** by default (source code; SentinelOne also saw panels on 8787 and 878). Find exposed consoles by the page title `ARTEX — Autonomous Penetration Testing Console`, by favicon mmh3 `-576220750`, or by the default TLS certificate SHA-256 `C7A884AF…A60842` with issuer `O=ARTEX`.

## Detection philosophy

**ARTEX is not a C2 implant.** It has no beacon or jitter to signature. It automates well-known tools at machine speed. Full guide: [How to detect ARTEX](how-to-detect-artex.md).

String IOCs are easy to strip in a fork, and network IOCs churn through proxies and VPNs. The FBI warns that its IPs may be reassigned. Build long-term detection on **behaviour** that every agentic framework shares:

1. Bursts of many distinct actions within seconds, separated by short "thinking" pauses.
2. High error rates where the payload syntax changes after each 4xx/5xx or SQL error.
3. Web server or database processes (w3wp, java/tomcat, sqlservr, php-fpm, nginx) spawning shells, curl, wget or PowerShell.
4. One identity or IP touching many service principals, tenants or cloud APIs in a short window.
5. Credential addition and role assignment by the same identity within an hour.
6. Server-tier egress to LLM APIs, `webhook.site`, OOB DNS (dnslog/interactsh) or geolocation APIs.

Use the ARTEX-specific strings (user agents, `artex-probe-*`, `ArtexProbe`, `artx` paths, intent IDs) as **high-fidelity, low-coverage** tripwires on top of that.

## Intelligence gaps (as of 2026-12-12)

- No public hashes exist yet for WISP, vshell or AdaptixC2 samples tied to Storm-3358. The only AdaptixC2 hash in this repo comes from Sophos's separate, unattributed campaign.
- The FBI names vulnerability classes, not CVEs. No public source yet ties ARTEX to a specific CVE campaign.
- Microsoft names four more state actors without victimology.
- The CISA alert of 30 Nov 2026 could not be retrieved for this release. It will be added when it can be verified.
- **Discrepancy:** Microsoft's Sentinel query lists `178.15.54.129`, while its IOC table, the FBI, Todyl and SentinelOne all give `178.16.54.129`. This repo uses `178.16.54.129`.
- **VAPOR PANDA scale:** CrowdStrike's 29 Oct post says more than 200 orgs in at least 14 countries. Some secondary reporting cites about 290 orgs in nearly 60 countries. That figure is not confirmed from a primary source here.

## Lab evidence

A full ARTEX run against a purpose-built Azure, AD and Entra environment (Renzon Cruz, "Mizan Chain", 6 Dec 2026, community source) went from one prompt to **Entra Global Admin in 4 h 14 m**. Data left in about 30 seconds, and the first alert came at 3.5 minutes. The run used AD CS (ESC1-like), Azure Run Command on the DC and Kubernetes Secrets. See [community/mizan-chain-lab.md](../community/mizan-chain-lab.md).

## What was deliberately left out

This repo was seeded from an AI-generated research package and then cut down to what primary sources confirm. Anything that could not be traced to a government advisory, a major vendor, or the ARTEX source code was dropped, not guessed. See [sourcing policy](../CONTRIBUTING.md#sourcing-policy).
