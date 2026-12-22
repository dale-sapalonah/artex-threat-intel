# ARTEX IOC table

_Generated 2026-12-22T20:41:43Z from `iocs.csv`. Network values are defanged here; raw values are in the CSV/JSON/STIX/MISP files._

**2933 indicators.** Every row is traceable to at least one source in [sources.csv](sources.csv). Tiers: T1 government, T2 major vendor, T3 primary artifact (ARTEX source code), T4 community/corroboration only.

## sha256 (7)

| Indicator | Actor | Context | Confidence | Sources (tier) |
|---|---|---|---|---|
| `49fe70419fd19b81ca8d730a6ef7c1ec71b681d60b390761070d42686c7d2068` | VAPOR PANDA | GameHook binary renamed svchost.exe, sideloads BLOODALCHEMY | high | CS-20261029 (T2), S1-20261113 (T2) |
| `3fb5a9fb3e2cb1d6208966bd4e55d10282d19c7250d827efa560463d60a12ee4` | VAPOR PANDA | BLOODALCHEMY loader DLL graphics-hook-filter64.dll | high | CS-20261029 (T2), S1-20261113 (T2) |
| `364251838edfcf5ef1107fa692da3c5bd9a540482449f645992830134bf807ab` | VAPOR PANDA | BLOODALCHEMY encrypted payload graphics-hook_config.bin | high | CS-20261029 (T2), S1-20261113 (T2) |
| `d5070f52262effe216b840711343bff8f2787f39208d887d8dfd9c673f8d1573` | Unattributed | Backdoored ARTEX component | medium | S1-20261113 (T2) |
| `527b66e91b4b7d382fadffc6127e07b0c0543ef1c2d18ac0f16dfde9da8934d5` | Unattributed (financial campaign) | AdaptixC2 backdoor msdtc.exe | high | SOPHOS-CTU-202611 (T2) |
| `958313a5d79f9746dfc993f86b27f14a5b1afde8828c4ce6b1a250317eb2a93e` | Unattributed (NemesIIS, ARTEX panel) | winsvc.exe, FleetAgent V8 (Go RAT), dropped on both hosts the ARTEX panel exploited | high | ESENTIRE-20261210 (T2) |
| `64e12790ce9c2034a88f5ab07bbce5ff7f44a0709e06b908a52df239b0ab8cdb` | Unattributed (NemesIIS, ARTEX panel) | Malicious WINMM.dll side-loaded by a genuine zoom.exe, dropped after the ARTEX panel exploited NemesIIS | high | ESENTIRE-20261210 (T2) |

## sha1 (1)

| Indicator | Actor | Context | Confidence | Sources (tier) |
|---|---|---|---|---|
| `ddffc01fd55a2139e3cf9820625f82d4070e586f` | Unattributed (financial campaign) | AdaptixC2 backdoor msdtc.exe | high | SOPHOS-CTU-202611 (T2) |

## md5 (1)

| Indicator | Actor | Context | Confidence | Sources (tier) |
|---|---|---|---|---|
| `46e6d7b5ed6f14b6d8d4de59d449e8d6` | Unattributed (financial campaign) | AdaptixC2 backdoor msdtc.exe | high | SOPHOS-CTU-202611 (T2) |

## x509-sha256 (1)

| Indicator | Actor | Context | Confidence | Sources (tier) |
|---|---|---|---|---|
| `C7A884AFCD7F91408921890D9617BEF6BFAC3DAE992BC25BB9C48C0395A60842` | ARTEX (generic) | Default ARTEX console TLS certificate, issuer O=ARTEX | high | S1-20261113 (T2) |

## x509-cn (2)

| Indicator | Actor | Context | Confidence | Sources (tier) |
|---|---|---|---|---|
| `dc-https-443` | Unattributed (financial campaign) | Self-signed TLS certificate CN on ARTEX/C2 host | high | SOPHOS-CTU-202611 (T2) |
| `artex-panel` | Unattributed (NemesIIS, ARTEX panel) | Self-signed TLS certificate CN on the ARTEX panel (issued 2 Dec 2026) | high | ESENTIRE-20261210 (T2) |

## favicon-mmh3 (3)

| Indicator | Actor | Context | Confidence | Sources (tier) |
|---|---|---|---|---|
| `-576220750` | ARTEX (tool) | Console favicon (Shodan http.favicon.hash) | high | ARTEX-SRC (T3), RL-202611 (T2) |
| `-1356779733` | AntiFox (ARTEX-family fork) | AntiFox raw-PNG icon | high | RL-202611 (T2) |
| `-397770841` | AntiFox (ARTEX-family fork) | AntiFox raw-PNG icon | high | RL-202611 (T2) |

## favicon-sha256 (8)

| Indicator | Actor | Context | Confidence | Sources (tier) |
|---|---|---|---|---|
| `8b567c0244f2dbee787165aea9c4ddabaaafb0fdb3b29899ac898c60a589856b` | ARTEX (tool) | Console favicon.ico SHA-256 | high | ARTEX-SRC (T3), RL-202611 (T2) |
| `68e261808e123d7f33675acac8ca66132fcbc4e4c70a11c5b76487736b221c68` | ARTEX forks | AntiFox favicon 256px | high | RL-202611 (T2) |
| `3e8f0d584403e3ce6793f8e6041f8b1ebf8c987663ff83aa189d883c6e475cc6` | ARTEX forks | AntiFox favicon 512px | high | RL-202611 (T2) |
| `c5f96fe44bb95f24efe844a2c8f492501a28ccedf57c1fd488b707c0e2cc1eaa` | ARTEX forks | ARTEX-titled variant favicon | high | RL-202611 (T2) |
| `55efde710accb5b818af94a1c6c29f00a865e89f0719692b76585d44fce14168` | ARTEX forks | De-branded 'Console' cluster favicon | high | RL-202611 (T2) |
| `445c165a11d9ab41d11cd50cf446f69e138d827bea4f6ca5f4907968a57f668d` | ARTEX forks | Raidlex fork favicon | high | RL-202611 (T2) |
| `63a35d14f74313299a1f79a5caea4b74f88ba77734234aace15b512db79ff808` | ARTEX forks | 'artex' variant favicon | high | RL-202611 (T2) |
| `90e20973d4fbdc7b30b700d05777e233d44958eec8cfaa4759872b351f6f8907` | ARTEX forks | ARTEX-titled variant favicon | high | RL-202611 (T2) |

## http-title (7)

| Indicator | Actor | Context | Confidence | Sources (tier) |
|---|---|---|---|---|
| `ARTEX — Autonomous Penetration Testing Console` | ARTEX (tool) | Default console page title | high | ARTEX-SRC (T3), DATADOG-20261109 (T2) |
| `ARTEX — 自主渗透测试控制台` | ARTEX forks | Chinese-language ARTEX console title | high | DATADOG-20261109 (T2) |
| `ScopeWeaver — Autonomous Penetration Testing Console` | ARTEX forks | ScopeWeaver fork console title | high | DATADOG-20261109 (T2) |
| `LUCK — 自主资产控制台` | ARTEX forks | LUCK fork console title | high | DATADOG-20261109 (T2) |
| `观澜SEC渗透测试平台` | ARTEX forks | Guanlan SEC fork console title | high | DATADOG-20261109 (T2) |
| `AntiFox — 自主渗透测试控制台` | AntiFox (ARTEX-family fork) | AntiFox console title | high | AWN-20261110 (T2) |
| `airsuperMAN — 自主渗透测试控制台` | CyberSuperMan (Group-IB) | Stock ARTEX console title with the brand changed, seen on 19000/tcp | high | GROUPIB-20261210 (T2) |

## http-header (4)

| Indicator | Actor | Context | Confidence | Sources (tier) |
|---|---|---|---|---|
| `X-Keenable-Title: ARTEX` | ARTEX (tool) | Outbound web-search request header to api.keenable.ai | high | ARTEX-SRC (T3) |
| `x-artex` | ARTEX (generic) | Custom response header matched by Proofpoint ET rules; may also be authorised testing | medium | PROOFPOINT-20261221 (T2) |
| `x-origin-served: artex` | ARTEX (generic) | Custom response header matched by Proofpoint ET rules; may also be authorised testing | medium | PROOFPOINT-20261221 (T2) |
| `x-marker: artex` | ARTEX (generic) | Custom response header matched by Proofpoint ET rules; may also be authorised testing | medium | PROOFPOINT-20261221 (T2) |

## port (4)

| Indicator | Actor | Context | Confidence | Sources (tier) |
|---|---|---|---|---|
| `8787/tcp` | ARTEX (tool) | Console web UI/API default port (also reported by SentinelOne) | medium | ARTEX-SRC (T3), UNIT42-20261215 (T2) |
| `8788/tcp` | ARTEX (tool) | Traffic-recording proxy default port | medium | ARTEX-SRC (T3) |
| `8789/tcp` | ARTEX (tool) | artex-runner default port | medium | ARTEX-SRC (T3) |
| `8890/tcp` | Unknown (South Korea financial campaign) | ARTEX interface host port in this operator's Docker Compose (Zscaler); hunt only | low | ZSCALER-20261021 (T2) |

## string (16)

| Indicator | Actor | Context | Confidence | Sources (tier) |
|---|---|---|---|---|
| `artex-probe:open` | ARTEX (tool) | Network-isolation self-test output in worker pods (also artex-probe:blocked/noenv/error) | high | ARTEX-SRC (T3) |
| `github.com/Autumn-27/artex` | ARTEX (tool) | Go module path embedded in ARTEX binaries (survives -trimpath) | high | ARTEX-SRC (T3) |
| `github.com/Autumn-27/norma` | ARTEX (tool) | Go module path of the norma agent SDK embedded in ARTEX binaries | high | ARTEX-SRC (T3), RL-202611 (T2) |
| `%ARTEX_PROBE_UNSET%` | ARTEX (generic) | Unset template placeholder leaked in requests | high | RL-202611 (T2) |
| `artex-pace:artex-pace@127.0.0.1:8788` | ARTEX (tool) | HTTP_PROXY credential the ARTEX runner sets for tool egress through its pacing/recording proxy (egress/pace.go PaceUser) | medium | ARTEX-SRC (T3) |
| `systemd --user` | VAPOR PANDA | Command line the Pressgang Linux implant (Zig) masquerades as; it mimics WordPress URIs in C2. Legitimate on Linux desktops: check the image path | low | CS-20261210 (T2) |
| `deadbeefdeadbeefdeadbeef12` | ARTEX (generic) | Placeholder canary input ARTEX submits before real values | low | UNIT42-20261111 (T2) |
| `test@example.com` | ARTEX (generic) | Placeholder canary input (email) ARTEX submits before real values. Common test value: hunt, don't block | low | UNIT42-20261111 (T2) |
| `evil.com` | ARTEX (generic) | Placeholder canary input ARTEX submits before real values (a value in requests, not infrastructure). Common test value: hunt, don't block | low | UNIT42-20261111 (T2) |
| `cmd /c echo artex-7421` | ARTEX (generic) | Native execution probe ARTEX ran about 1 s after the ASP.NET compiler (vbc.exe) started, CVE-2026-142748 (NemesIIS) exploitation. Microsoft: ARTEX frequently writes its framework name and an intent number into the commands it runs; hunt for 'echo artex-<digits>' | high | MSFT-20261211 (T2) |
| `ARTEX_EXEC_TASK` | ARTEX (tool) | Environment variable (agent/worker.go ExecTaskEnv) the v0.7.2 planner and worker set on every Bash they start; visible in process environment on an operator host | high | ARTEX-SRC-v072 (T3) |
| `P2SowsbeforecontenttypevalueB` | ARTEX (generic) | Agent-generated probe name F5 observed in real traffic (single sighting; hunt only) | low | F5-20261123 (T2) |
| `ARTEX-P5` | Unattributed (NemesIIS, ARTEX panel) | Status marker in the PowerShell stager output | high | ESENTIRE-20261210 (T2) |
| `ARTEX_PG_DSN` | ARTEX (tool) | Environment variable the ARTEX server reads (PostgreSQL connection string); visible in process environment, compose files or shell history on an operator host | high | ARTEX-SRC (T3) |
| `ARTEX_JWT_KEY_DIR` | ARTEX (tool) | Environment variable the ARTEX server reads (JWT and secret key directory); visible in process environment, compose files or shell history on an operator host | high | ARTEX-SRC (T3) |
| `ARTEX_CONFIG` | ARTEX (tool) | Environment variable the ARTEX server reads (config file path); visible in process environment, compose files or shell history on an operator host | high | ARTEX-SRC (T3) |

## domain (11)

| Indicator | Actor | Context | Confidence | Sources (tier) |
|---|---|---|---|---|
| `nginxmysql[.]com` | VAPOR PANDA | BLOODALCHEMY C2 | high | CS-20261029 (T2), S1-20261113 (T2) |
| `sqlserver-sqlite[.]com` | VAPOR PANDA | BLOODALCHEMY C2 | high | CS-20261029 (T2), S1-20261113 (T2) |
| `www[.]ddduuuppp[.]com` | VAPOR PANDA | BLOODALCHEMY C2 | high | CS-20261029 (T2), S1-20261113 (T2) |
| `xcai[.]pro` | Multiple | LLM API reseller used to power ARTEX (South Korea financial campaign) | high | FBI-FLASH-261113 (T1), S1-20261113 (T2), ZSCALER-20261021 (T2) |
| `direct[.]xcai[.]pro` | Multiple | LLM API reseller endpoint | high | S1-20261113 (T2) |
| `fofoapi[.]com` | Unattributed | Listed as ARTEX-related infrastructure | medium | S1-20261113 (T2) |
| `u6ud2s[.]dnslog[.]cn` | Unattributed | OOB DNS callback domain | medium | S1-20261113 (T2) |
| `artex-hqheizfk[.]invalid` | ARTEX (generic) | Placeholder host in Cognito error artifact (never resolves; string match in logs) | medium | DATADOG-20261109 (T2) |
| `zeofast[.]cn` | ARTEX (generic) | Domain linked to ARTEX hosting (Zeofast Network) | medium | DATADOG-20261109 (T2) |
| `179[.]43[.]175[.]22[.]nip[.]io` | Unattributed (NemesIIS, ARTEX panel) | Hostname the PowerShell stager used on 443 to fetch the FleetAgent kit | high | ESENTIRE-20261210 (T2) |
| `artex[.]lol` | ARTEX (generic) | Domain and subdomains matched by Proofpoint ET DNS and TLS rules as ARTEX infrastructure; page does not say who runs it | medium | PROOFPOINT-20261221 (T2) |

## domain-dualuse (7)

| Indicator | Actor | Context | Confidence | Sources (tier) |
|---|---|---|---|---|
| `webhook[.]site` | Multiple | Exfil/OOB callbacks via rotating URLs (491 in one GTIG case); legit service | low | FBI-FLASH-261113 (T1), GTIG-20261030 (T2), MSFT-20261125 (T2), TODYL-20261116 (T4) |
| `api[.]db-ip[.]com` | Multiple | Victim geolocation lookup; legit service | low | FBI-FLASH-261113 (T1) |
| `api[.]anthropic[.]com` | Multiple | LLM API; anomalous only from servers with no AI use | low | FBI-FLASH-261113 (T1) |
| `api[.]deepseek[.]com` | Multiple | LLM API; anomalous only from servers with no AI use | low | FBI-FLASH-261113 (T1) |
| `open[.]bigmodel[.]cn` | Multiple | LLM API (GLM); anomalous only from servers with no AI use | low | FBI-FLASH-261113 (T1) |
| `api[.]x[.]ai` | Multiple | LLM API (Grok); anomalous only from servers with no AI use | low | FBI-FLASH-261113 (T1) |
| `mail[.]tm` | O-UNC-103 (Okta) | Disposable email service used to register fraudulent test accounts; legit service | low | OKTA-20261217 (T2) |

## user-agent (34)

| Indicator | Actor | Context | Confidence | Sources (tier) |
|---|---|---|---|---|
| `artex-auth-pentest` | ARTEX (generic) | ARTEX/agent user-agent (substring match) | high | FBI-PSA-261205 (T1) |
| `artex-enrich/` | ARTEX (generic) | ARTEX/agent user-agent (substring match) | high | MSFT-20261125 (T2), ELASTIC-20261113 (T2) |
| `norma/` | ARTEX (generic) | ARTEX/agent user-agent (substring match) | medium | MSFT-20261125 (T2), TODYL-20261116 (T4), WIZ-20261022 (T2), ELASTIC-20261113 (T2) |
| `artex-readonly/1.0` | ARTEX (generic) | ARTEX/agent user-agent (substring match) | high | DATADOG-20261109 (T2), S1-20261113 (T2) |
| `artex-pentest/1.0` | ARTEX (generic) | ARTEX/agent user-agent (substring match) | high | DATADOG-20261109 (T2), S1-20261113 (T2) |
| `artex-audit/1.0` | ARTEX (generic) | ARTEX/agent user-agent (substring match) | high | DATADOG-20261109 (T2), S1-20261113 (T2) |
| `artex-spawn/1` | ARTEX (generic) | ARTEX/agent user-agent (substring match) | high | DATADOG-20261109 (T2), S1-20261113 (T2) |
| `artex-verify/1.0` | ARTEX (generic) | ARTEX/agent user-agent (substring match) | high | DATADOG-20261109 (T2), S1-20261113 (T2) |
| `ARTEX-worker/1.0` | ARTEX (generic) | ARTEX/agent user-agent (substring match) | high | DATADOG-20261109 (T2), S1-20261113 (T2) |
| `artex-i21861-canary` | ARTEX (generic) | ARTEX/agent user-agent (substring match) | high | DATADOG-20261109 (T2), S1-20261113 (T2) |
| `Mozilla/5.0 ARTeX` | ARTEX (generic) | ARTEX/agent user-agent (substring match) | high | DATADOG-20261109 (T2), S1-20261113 (T2) |
| `ARTeX-authorized-pentest` | ARTEX (generic) | ARTEX/agent user-agent (substring match) | high | DATADOG-20261109 (T2), S1-20261113 (T2) |
| `ReconProbe/1.0` | Storm-0940 | ARTEX/agent user-agent (substring match) | medium | TODYL-20261116 (T4), WIZ-20261022 (T2) |
| `azure-toolkit/1.0` | Storm-0940 | Generic tool UA, only meaningful with burst behaviour | low | MSFT-20261021 (T2) |
| `python-requests/2.34.2` | Storm-0940 | Generic tool UA, only meaningful with burst behaviour | low | MSFT-20261021 (T2), TODYL-20261116 (T4), WIZ-20261022 (T2), UNIT42-20261215 (T2) |
| `python-requests/2.31.0` | Storm-0940 | Generic tool UA, only meaningful with burst behaviour | low | MSFT-20261021 (T2) |
| `Python-urllib/3.12` | Storm-0940 | Generic tool UA, only meaningful with burst behaviour | low | MSFT-20261021 (T2), TODYL-20261116 (T4), WIZ-20261022 (T2), HUNTRESS-20261016 (T2) |
| `curl/7.88.1` | Storm-0940 | Generic tool UA, only meaningful with burst behaviour | low | MSFT-20261021 (T2), TODYL-20261116 (T4), WIZ-20261022 (T2), HUNTRESS-20261016 (T2) |
| `ARTEX-Assessment/1.0` | ARTEX (tool) | Opt-in assessment UA; may carry '(engagement=<ref>)'. Seen = ARTEX that chose to identify itself | high | ARTEX-SRC (T3) |
| `artex-update-check` | ARTEX (tool) | ARTEX console update check to api.github.com | high | ARTEX-SRC (T3) |
| `Mozilla/5.0 (ARTEX)` | ARTEX (generic) | Seen with placeholder %ARTEX_PROBE_UNSET% | high | RL-202611 (T2), PROOFPOINT-20261221 (T2) |
| `Mozilla/5.0 (spa-api-recon` | ARTEX (generic) | Default UA of the ARTEX api-recon skill (harvest_static.py; spider_mpa.py adds 'spider'), substring. Also seen from AntiFox and in a CL-CRI-1331 (Inception) intrusion | high | RL-202611 (T2), UNIT42-20261215 (T2) |
| `Mozilla/5.0 (artex-recon)` | CL-CRI-1331 (Inception) | ARTEX recon UA seen in a Com-affiliated extortion intrusion (not in ARTEX source; likely operator-set) | high | UNIT42-20261215 (T2) |
| `Boto3/1.43.125` | AntiFox (ARTEX-family fork) | AWS SDK UA from AntiFox infra (generic) | low | AWN-20261110 (T2) |
| `Mozilla/5.0 (compatible; ARTEX-Subfinder-MCP/1.0)` | ARTEX (generic) | User agent observed by eSentire | high | ESENTIRE-20261201 (T2) |
| `Mozilla/5.0 (compatible; artex-fp/1.0)` | ARTEX (generic) | User agent observed by eSentire | high | ESENTIRE-20261201 (T2) |
| `artex-security-test/1.0` | ARTEX (generic) | User agent observed by eSentire | high | ESENTIRE-20261201 (T2) |
| `artex-ro-probe/1.0` | ARTEX (generic) | User agent observed by eSentire | high | ESENTIRE-20261201 (T2) |
| `ARTEX-Nuclei-Fingerprint/1.0` | ARTEX (generic) | User agent observed by eSentire | high | ESENTIRE-20261201 (T2) |
| `artex-ctrl-` | ARTEX (generic) | User agent observed by eSentire (substring match) | high | ESENTIRE-20261201 (T2) |
| `artex-pt-` | ARTEX (generic) | User agent observed by eSentire (substring match) | high | ESENTIRE-20261201 (T2) |
| `Mozilla/5.0 (compatible; a-verify-i4786)` | ARTEX (generic) | User agent observed by eSentire; carries an intent number (i4786) | medium | ESENTIRE-20261201 (T2) |
| `Mozilla/5.0 (compatible; pathscan/1.0)` | ARTEX (generic) | User agent observed by eSentire; generic scanner name, hunt only | low | ESENTIRE-20261201 (T2) |
| `artexverify/` | ARTEX (generic) | User agent matched by Proofpoint ET rules (substring match, page gives it in lowercase) | high | PROOFPOINT-20261221 (T2) |

## entra-app-id (7)

| Indicator | Actor | Context | Confidence | Sources (tier) |
|---|---|---|---|---|
| `506e08f9-6e9a-4da4-942b-a099a03644ae` | Storm-0940 | ConnectWise Cloud Backup app abused for downstream tenant access; review, do not blindly block (legit vendor app) | medium | MSFT-20261021 (T2), S1-20261113 (T2), HUNTRESS-20261016 (T2) |
| `24205314-2b89-4e07-a2a4-579e898a5640` | Storm-0940 | ConnectWise MS Teams app; review, do not blindly block (legit vendor app) | medium | MSFT-20261021 (T2), S1-20261113 (T2), HUNTRESS-20261016 (T2) |
| `0de14c77-b9b0-4137-9360-34878a929827` | Storm-0940 | ConnectWise MS Graph app; review, do not blindly block (legit vendor app) | medium | MSFT-20261021 (T2), S1-20261113 (T2), HUNTRESS-20261016 (T2) |
| `b78f6a77-d4e5-46fb-87e5-d1648bd02519` | Storm-0940 | ConnectWise Cloud Management - Exchange Online app, abused; review, do not blindly block (legit vendor app) | medium | HUNTRESS-20261016 (T2) |
| `b2b55f5b-7758-4719-8d8f-88ae172e6bdb` | Storm-0940 | ConnectWise Cloud Management - SharePoint Online app, abused; review, do not blindly block (legit vendor app) | medium | HUNTRESS-20261016 (T2) |
| `2399d300-6fca-4e6a-a686-399fefe75b83` | Storm-0940 | ConnectWise Cloud Management app, listed to check (abuse not stated); review, do not blindly block (legit vendor app) | low | HUNTRESS-20261016 (T2) |
| `412dcf96-176d-4b3a-a1b0-4981ad66971e` | Storm-0940 | ConnectWise Cloud Management - Partner Center app, listed to check (abuse not stated); review, do not blindly block (legit vendor app) | low | HUNTRESS-20261016 (T2) |

## filename (20)

| Indicator | Actor | Context | Confidence | Sources (tier) |
|---|---|---|---|---|
| `cl1217.jsp` | Unattributed | JSP webshell | high | GTIG-20261030 (T2), TODYL-20261116 (T4) |
| `f1219a.jsp` | Unattributed | JSP webshell | high | GTIG-20261030 (T2), TODYL-20261116 (T4) |
| `z1219.jsp` | Unattributed | JSP webshell written via MySQL general_log poisoning | high | GTIG-20261030 (T2), TODYL-20261116 (T4) |
| `graphics-hook-filter64.dll` | VAPOR PANDA | BLOODALCHEMY loader | high | CS-20261029 (T2) |
| `graphics-hook_config.bin` | VAPOR PANDA | BLOODALCHEMY payload | high | CS-20261029 (T2) |
| `artex-exec-wrap` | ARTEX (tool) | Worker command wrapper binary /usr/local/bin/artex-exec-wrap | high | ARTEX-SRC (T3) |
| `artex-runner` | ARTEX (tool) | Sandbox runner binary | high | ARTEX-SRC (T3) |
| `artex-egress-proxy` | ARTEX (tool) | Egress proxy binary | high | ARTEX-SRC (T3) |
| `artex-mcp-server` | ARTEX (tool) | MCP server binary | high | ARTEX-SRC (T3) |
| `artex-mcp-bridge` | ARTEX (tool) | MCP bridge binary | high | ARTEX-SRC (T3) |
| `msdtc.exe` | Unattributed (financial campaign) | AdaptixC2 backdoor name (masquerades as MSDTC; check path/signature) | medium | SOPHOS-CTU-202611 (T2) |
| `harvest_static.py` | ARTEX (tool) | ARTEX api-recon skill script (skills/api-recon/scripts) | low | ARTEX-SRC (T3) |
| `spider_mpa.py` | ARTEX (tool) | ARTEX api-recon skill script (skills/api-recon/scripts) | low | ARTEX-SRC (T3) |
| `runtime_harvest.js` | ARTEX (tool) | ARTEX api-recon skill script (skills/api-recon/scripts) | low | ARTEX-SRC (T3) |
| `acrobat_compat.dll` | VAPOR PANDA | Second loader DLL, staged with a renamed Nitro Pro executable alongside BLOODALCHEMY | medium | CS-20261210 (T2) |
| `jcef_helper.exe` | VAPOR PANDA | Legitimate JetBrains executable staged in an open directory to execute loader DLL libcef.dll (Cobalt Strike); deployment not observed. Legitimate name: hunt by path, don't block | low | CS-20261210 (T2) |
| `libcef.dll` | VAPOR PANDA | Loader DLL executed by jcef_helper.exe (Cobalt Strike). Legitimate CEF library name: hunt by path and loader, don't block | low | CS-20261210 (T2) |
| `edge.exe` | VAPOR PANDA | Legitimate executable that runs the Graphode backdoor (OneDrive/Graph API C2). Note: Microsoft Edge ships as msedge.exe | medium | CS-20261210 (T2) |
| `sh.aspx` | ARTEX (generic) | Web shell ARTEX tried to write under an Office Web Apps web root via srv.exe (NemesIIS, Server C). Generic name: hunt only | low | MSFT-20261211 (T2) |
| `srv.exe` | ARTEX (generic) | Helper ARTEX used to write sh.aspx (NemesIIS, Server C). Generic name: hunt only | low | MSFT-20261211 (T2) |

## filename-pattern (5)

| Indicator | Actor | Context | Confidence | Sources (tier) |
|---|---|---|---|---|
| `artex-probe-*` | ARTEX (generic) | Probe files written during upload/capability tests (5-digit incrementing suffix) | high | GTIG-20261030 (T2), TODYL-20261116 (T4), S1-20261113 (T2) |
| `pwn*.aspx` | AntiFox (ARTEX-family fork) | ASPX webshell in upload dir, created by w3wp.exe (also cfg*.txt, wc*.txt, el*.txt staging) | high | AWN-20261110 (T2) |
| `artex-exec-*` | ARTEX (tool) | Temp directory prefix ARTEX creates for each privileged exec (server/execpriv_unix.go os.MkdirTemp) | medium | ARTEX-SRC (T3) |
| `artex-w-*` | ARTEX (tool) | Kubernetes worker pod name artex-w-<taskhash>-<6 hex> (v0.7.2 sandbox/kube.go kubePodName); k8s audit logs on a cluster running ARTEX | medium | ARTEX-SRC-v072 (T3) |
| `artex-p-*` | ARTEX (tool) | Kubernetes per-task egress proxy pod/service name artex-p-<taskhash> (v0.7.2 sandbox/kube.go) | medium | ARTEX-SRC-v072 (T3) |

## path (9)

| Indicator | Actor | Context | Confidence | Sources (tier) |
|---|---|---|---|---|
| `C:\ProgramData\artx5v\` | VAPOR PANDA | ARTEX working directory | high | CS-20261029 (T2), S1-20261113 (T2) |
| `C:\Windows\Temp\artx_*` | Unattributed | artx_ prefixed files | high | HUNTRESS-20261207 (T2) |
| `C:\Users\Public\artx*.ps1` | Unattributed | artx prefixed PowerShell scripts | high | HUNTRESS-20261207 (T2) |
| `/tmp/zz*.jsp` | Unattributed | zz-prefixed JSP files (Tomcat intrusion) | high | HUNTRESS-20261207 (T2) |
| `/tmp/zzorig.txt` | Unattributed | Staging file deleted by attacker | high | HUNTRESS-20261207 (T2) |
| `/app/artex` | ARTEX (generic) | ARTEX container binary; parent of sh -c | high | S1-20261113 (T2) |
| `/opt/artex/` | ARTEX (tool) | Install/data directory (/opt/artex/keys, /opt/artex/data/tasks); also seen by Sophos | high | ARTEX-SRC (T3) |
| `/etc/ispip.clang.cn/all_cn.txt` | Unattributed (financial campaign) | File on ARTEX host | medium | SOPHOS-CTU-202611 (T2) |
| `C:\ProgramData\winsvc.exe` | Unattributed (NemesIIS, ARTEX panel) | FleetAgent V8 backdoor location, run every five minutes by scheduled task WinWatchdog | medium | ESENTIRE-20261210 (T2) |

## account-pattern (1)

| Indicator | Actor | Context | Confidence | Sources (tier) |
|---|---|---|---|---|
| `ArtexProbe` | ARTEX (generic) | Accounts created by ARTEX with plaintext passwords | high | GTIG-20261030 (T2), TODYL-20261116 (T4) |

## sql-agent-job (1)

| Indicator | Actor | Context | Confidence | Sources (tier) |
|---|---|---|---|---|
| `zz201_*` | Unattributed | SQL Server Agent job name pattern (SQLSERVERAGENT Event ID 208) | high | HUNTRESS-20261207 (T2) |

## intent-id (1)

| Indicator | Actor | Context | Confidence | Sources (tier) |
|---|---|---|---|---|
| `i<digits> (e.g. i34211)` | ARTEX (generic) | Leaked ARTEX planner intent ID in command telemetry | high | HUNTRESS-20261207 (T2) |

## docker-image (3)

| Indicator | Actor | Context | Confidence | Sources (tier) |
|---|---|---|---|---|
| `tomicdd/artex` | ARTEX (generic) | Docker image of ARTEX; treat internal pulls as suspicious | high | S1-20261113 (T2) |
| `congdonglinux/artex` | ARTEX (generic) | Docker image of ARTEX; treat internal pulls as suspicious | high | S1-20261113 (T2) |
| `ghcr.io/baarai/artex` | ARTEX (tool) | Official console image (also -runner, -worker, -egress-proxy) | high | ARTEX-SRC (T3) |

## av-detection (1)

| Indicator | Actor | Context | Confidence | Sources (tier) |
|---|---|---|---|---|
| `Behavior:Win64/ArtexAI` | ARTEX (generic) | Microsoft Defender Antivirus behavioural detection | high | MSFT-20261125 (T2) |

## uri-path (3)

| Indicator | Actor | Context | Confidence | Sources (tier) |
|---|---|---|---|---|
| `/zzz-nonexistent-xyz123` | ARTEX (generic) | Placeholder 404 probe path used by ARTEX agents | high | WIZ-20261022 (T2), DATADOG-20261109 (T2) |
| `/sso?jwt=eyJhbGciOiJub25lIn0` | Storm-0940 | SSO/OAuth abuse probe seen in ARTEX-linked activity (alg=none JWT, invalid state) | medium | WIZ-20261022 (T2) |
| `/sign_in/oauth/microsoft/callback?code=AAAA&state=notvalidb64!!` | Storm-0940 | SSO/OAuth abuse probe seen in ARTEX-linked activity (alg=none JWT, invalid state) | medium | WIZ-20261022 (T2) |

## s3-key (2)

| Indicator | Actor | Context | Confidence | Sources (tier) |
|---|---|---|---|---|
| `zzz_nonexistent_abc.txt` | ARTEX (generic) | Placeholder S3 object key probe | high | DATADOG-20261109 (T2) |
| `Notexist-xyz` | ARTEX (generic) | Placeholder S3 object key probe | high | DATADOG-20261109 (T2) |

## banner-sha1 (1)

| Indicator | Actor | Context | Confidence | Sources (tier) |
|---|---|---|---|---|
| `c370d03542ed2ec696f7337940b14652e98e9bab` | AntiFox (ARTEX-family fork) | AntiFox web banner hash | high | AWN-20261110 (T2) |

## ipv4 (2771)

_2596 low-confidence IPs (mostly exposed ARTEX consoles from Talos/ReversingLabs scanning) are not listed here; see [blocklists/ipv4-hunt-low.txt](blocklists/ipv4-hunt-low.txt). Hunt only._

| Indicator | Actor | Context | Confidence | Sources (tier) |
|---|---|---|---|---|
| `144[.]172[.]64[.]60` | Storm-0940 | ConnectWise campaign infrastructure / password spray | high | FBI-FLASH-261113 (T1), MSFT-20261021 (T2), S1-20261113 (T2), TODYL-20261116 (T4), WIZ-20261022 (T2), HUNTRESS-20261016 (T2) |
| `144[.]172[.]64[.]99` | Storm-0940 | ConnectWise campaign infrastructure / password spray | high | FBI-FLASH-261113 (T1), MSFT-20261021 (T2), S1-20261113 (T2), TODYL-20261116 (T4), WIZ-20261022 (T2), HUNTRESS-20261016 (T2) |
| `144[.]172[.]64[.]128` | Storm-0940 | ConnectWise campaign infrastructure / password spray | high | FBI-FLASH-261113 (T1), MSFT-20261021 (T2), S1-20261113 (T2), TODYL-20261116 (T4), WIZ-20261022 (T2), HUNTRESS-20261016 (T2) |
| `187[.]15[.]88[.]186` | Storm-0940 | Transient VPN IPs, Graph API via compromised apps (Oct 15-16 2026) | medium | MSFT-20261021 (T2), FBI-FLASH-261113 (T1), S1-20261113 (T2) |
| `187[.]15[.]89[.]186` | Storm-0940 | Transient VPN IPs, Graph API via compromised apps (Oct 15-16 2026) | medium | MSFT-20261021 (T2), FBI-FLASH-261113 (T1), S1-20261113 (T2) |
| `187[.]15[.]90[.]217` | Storm-0940 | Transient VPN IPs, Graph API via compromised apps (Oct 15-16 2026) | medium | MSFT-20261021 (T2), FBI-FLASH-261113 (T1), S1-20261113 (T2) |
| `104[.]194[.]150[.]21` | Storm-0940 | Per Wiz (via Todyl) | medium | TODYL-20261116 (T4), WIZ-20261022 (T2) |
| `167[.]88[.]172[.]97` | Storm-0940 | Per Wiz (via Todyl) | medium | TODYL-20261116 (T4), WIZ-20261022 (T2) |
| `199[.]19[.]95[.]66` | Storm-3358 | WISP C2 nodes | high | MSFT-20261106 (T2), FBI-FLASH-261113 (T1), TODYL-20261116 (T4), S1-20261113 (T2) |
| `199[.]19[.]95[.]67` | Storm-3358 | WISP C2 nodes | high | MSFT-20261106 (T2), FBI-FLASH-261113 (T1), TODYL-20261116 (T4), S1-20261113 (T2) |
| `199[.]19[.]95[.]68` | Storm-3358 | WISP C2 nodes | high | MSFT-20261106 (T2), FBI-FLASH-261113 (T1), TODYL-20261116 (T4), S1-20261113 (T2) |
| `91[.]92[.]240[.]238` | Storm-3358 | ARTEX servers | high | MSFT-20261106 (T2), FBI-FLASH-261113 (T1), TODYL-20261116 (T4), S1-20261113 (T2) |
| `85[.]11[.]168[.]45` | Storm-3358 | ARTEX servers | high | MSFT-20261106 (T2), FBI-FLASH-261113 (T1), TODYL-20261116 (T4), S1-20261113 (T2) |
| `178[.]16[.]54[.]129` | Storm-3358 | ARTEX servers | high | MSFT-20261106 (T2), FBI-FLASH-261113 (T1), TODYL-20261116 (T4), S1-20261113 (T2) |
| `31[.]77[.]229[.]35` | Storm-3358 | ARTEX servers | high | MSFT-20261106 (T2), FBI-FLASH-261113 (T1), TODYL-20261116 (T4), S1-20261113 (T2) |
| `85[.]11[.]167[.]52` | Storm-3358 | C2 server | high | MSFT-20261106 (T2), FBI-FLASH-261113 (T1), TODYL-20261116 (T4), S1-20261113 (T2) |
| `38[.]244[.]50[.]120` | Unknown (South Korea financial campaign) | ARTEX console (ports 443, 8090); Zscaler: jump server and default route to targets | high | CS-20261007 (T2), FBI-FLASH-261113 (T1), S1-20261113 (T2), ZSCALER-20261021 (T2) |
| `101[.]53[.]80[.]20` | Unknown (South Korea financial campaign) | Proxy | medium | CS-20261007 (T2), FBI-FLASH-261113 (T1), S1-20261113 (T2) |
| `205[.]214[.]59[.]31` | Unknown (South Korea financial campaign) | Proxy (Zscaler: upstream SOCKS proxy on :443) | medium | CS-20261007 (T2), FBI-FLASH-261113 (T1), S1-20261113 (T2), ZSCALER-20261021 (T2) |
| `124[.]155[.]252[.]63` | Unknown (South Korea financial campaign) | Proxy | medium | CS-20261007 (T2), FBI-FLASH-261113 (T1), S1-20261113 (T2) |
| `154[.]201[.]79[.]246` | Unknown (South Korea financial campaign) | Proxy (Zscaler: proxy pool API on :443) | medium | CS-20261007 (T2), FBI-FLASH-261113 (T1), S1-20261113 (T2), ZSCALER-20261021 (T2) |
| `23[.]248[.]249[.]90` | Unknown (South Korea financial campaign) | Proxy | medium | CS-20261007 (T2), FBI-FLASH-261113 (T1), S1-20261113 (T2) |
| `23[.]158[.]220[.]98` | Unknown (South Korea financial campaign) | Proxy | medium | CS-20261007 (T2), FBI-FLASH-261113 (T1), S1-20261113 (T2) |
| `103[.]248[.]148[.]84` | Unknown (South Korea financial campaign) | Proxy | medium | CS-20261007 (T2), FBI-FLASH-261113 (T1), S1-20261113 (T2) |
| `203[.]160[.]133[.]172` | Unknown (South Korea financial campaign) | Proxy | medium | CS-20261007 (T2), FBI-FLASH-261113 (T1), S1-20261113 (T2) |
| `209[.]209[.]85[.]38` | Unknown (South Korea financial campaign) | Proxy | medium | CS-20261007 (T2), FBI-FLASH-261113 (T1), S1-20261113 (T2) |
| `45[.]153[.]126[.]223` | VAPOR PANDA | BLOODALCHEMY C2 resolution | high | CS-20261029 (T2), S1-20261113 (T2) |
| `89[.]46[.]234[.]50` | VAPOR PANDA | BLOODALCHEMY C2 resolution | high | CS-20261029 (T2), S1-20261113 (T2) |
| `192[.]121[.]47[.]20` | VAPOR PANDA | BLOODALCHEMY C2 resolution | high | CS-20261029 (T2), S1-20261113 (T2) |
| `102[.]216[.]154[.]102` | ARTEX (generic) | ARTEX in AWS | medium | DATADOG-20261109 (T2), S1-20261113 (T2) |
| `103[.]54[.]154[.]32` | ARTEX (generic) | ARTEX in AWS | medium | DATADOG-20261109 (T2), S1-20261113 (T2) |
| `103[.]54[.]154[.]40` | ARTEX (generic) | ARTEX in AWS | medium | DATADOG-20261109 (T2), S1-20261113 (T2) |
| `118[.]107[.]47[.]11` | ARTEX (generic) | Open directory :9999 | medium | S1-20261113 (T2), TALOS-RL-202611 (T2) |
| `130[.]94[.]31[.]86` | ARTEX (generic) | Open directory :18888, ARTEX panel :878 | medium | S1-20261113 (T2) |
| `149[.]88[.]85[.]20` | ARTEX (generic) | Open directory :8899 | medium | S1-20261113 (T2) |
| `154[.]36[.]136[.]197` | ARTEX (generic) | ARTEX in AWS | medium | DATADOG-20261109 (T2), S1-20261113 (T2) |
| `154[.]36[.]136[.]23` | ARTEX (generic) | ARTEX in AWS | medium | DATADOG-20261109 (T2), S1-20261113 (T2) |
| `154[.]64[.]252[.]77` | ARTEX (generic) | ARTEX in AWS | medium | DATADOG-20261109 (T2), S1-20261113 (T2) |
| `156[.]251[.]11[.]39` | ARTEX (generic) | ARTEX panel :8787, SMB toolkit | medium | S1-20261113 (T2) |
| `157[.]22[.]126[.]128` | ARTEX (generic) | Recon against Azure AI workloads | medium | S1-20261113 (T2), MSFT-20261105 (T2) |
| `169[.]128[.]55[.]214` | ARTEX (generic) | ARTEX in AWS | medium | DATADOG-20261109 (T2), S1-20261113 (T2) |
| `199[.]19[.]77[.]18` | ARTEX (generic) | Tor exit node | medium | S1-20261113 (T2), MSFT-20261105 (T2) |
| `199[.]19[.]77[.]84` | ARTEX (generic) | Suspected ARTEX use | medium | S1-20261113 (T2), MSFT-20261105 (T2) |
| `202[.]95[.]14[.]60` | ARTEX (generic) | Open directory :18090 | medium | S1-20261113 (T2) |
| `212[.]129[.]221[.]26` | ARTEX (generic) | Open directory :8080 | medium | S1-20261113 (T2), TALOS-RL-202611 (T2) |
| `23[.]248[.]226[.]250` | Unknown (South Korea financial campaign) | SentinelOne: jump server, open directory :18099, JNDI/LDAP :8001. Zscaler: work server (roles differ) | medium | S1-20261113 (T2), ZSCALER-20261021 (T2) |
| `45[.]145[.]228[.]25` | ARTEX (generic) | ARTEX in AWS | medium | DATADOG-20261109 (T2), S1-20261113 (T2), TALOS-RL-202611 (T2) |
| `65[.]87[.]223[.]26` | ARTEX (generic) | Shell commands in user agents | medium | S1-20261113 (T2), MSFT-20261105 (T2) |
| `82[.]158[.]88[.]233` | ARTEX (generic) | ARTEX in AWS | medium | DATADOG-20261109 (T2), S1-20261113 (T2), TALOS-RL-202611 (T2) |
| `88[.]229[.]22[.]232` | ARTEX (generic) | ARTEX in AWS | medium | DATADOG-20261109 (T2), S1-20261113 (T2) |
| `103[.]158[.]45[.]246` | ARTEX (generic) | FBI PSA source IP (proxy/VPN, may be reassigned) | medium | FBI-PSA-261205 (T1) |
| `185[.]152[.]181[.]15` | ARTEX (generic) | FBI PSA source IP (proxy/VPN, may be reassigned) | medium | FBI-PSA-261205 (T1) |
| `193[.]86[.]97[.]83` | ARTEX (generic) | FBI PSA source IP (proxy/VPN, may be reassigned) | medium | FBI-PSA-261205 (T1) |
| `220[.]134[.]98[.]202` | ARTEX (generic) | FBI PSA source IP (proxy/VPN, may be reassigned) | medium | FBI-PSA-261205 (T1) |
| `80[.]78[.]226[.]43` | ARTEX (generic) | FBI PSA source IP (proxy/VPN, may be reassigned) | medium | FBI-PSA-261205 (T1) |
| `109[.]120[.]37[.]30` | ARTEX (generic) | FBI PSA source IP (proxy/VPN, may be reassigned) | medium | FBI-PSA-261205 (T1) |
| `185[.]160[.]21[.]61` | ARTEX (generic) | FBI PSA source IP (proxy/VPN, may be reassigned) | medium | FBI-PSA-261205 (T1) |
| `193[.]86[.]97[.]86` | ARTEX (generic) | FBI PSA source IP (proxy/VPN, may be reassigned) | medium | FBI-PSA-261205 (T1) |
| `220[.]174[.]100[.]46` | ARTEX (generic) | FBI PSA source IP (proxy/VPN, may be reassigned) | medium | FBI-PSA-261205 (T1) |
| `81[.]177[.]186[.]247` | ARTEX (generic) | FBI PSA source IP (proxy/VPN, may be reassigned) | medium | FBI-PSA-261205 (T1) |
| `109[.]237[.]233[.]52` | ARTEX (generic) | FBI PSA source IP (proxy/VPN, may be reassigned) | medium | FBI-PSA-261205 (T1) |
| `185[.]19[.]2[.]152` | ARTEX (generic) | FBI PSA source IP (proxy/VPN, may be reassigned) | medium | FBI-PSA-261205 (T1) |
| `193[.]86[.]97[.]89` | ARTEX (generic) | FBI PSA source IP (proxy/VPN, may be reassigned) | medium | FBI-PSA-261205 (T1) |
| `220[.]83[.]251[.]183` | ARTEX (generic) | FBI PSA source IP (proxy/VPN, may be reassigned) | medium | FBI-PSA-261205 (T1) |
| `84[.]245[.]108[.]83` | ARTEX (generic) | FBI PSA source IP (proxy/VPN, may be reassigned) | medium | FBI-PSA-261205 (T1) |
| `112[.]120[.]34[.]17` | ARTEX (generic) | FBI PSA source IP (proxy/VPN, may be reassigned) | medium | FBI-PSA-261205 (T1) |
| `185[.]25[.]249[.]207` | ARTEX (generic) | FBI PSA source IP (proxy/VPN, may be reassigned) | medium | FBI-PSA-261205 (T1) |
| `194[.]1[.]227[.]97` | ARTEX (generic) | FBI PSA source IP (proxy/VPN, may be reassigned) | medium | FBI-PSA-261205 (T1) |
| `23[.]227[.]197[.]229` | ARTEX (generic) | FBI PSA source IP (proxy/VPN, may be reassigned) | medium | FBI-PSA-261205 (T1) |
| `87[.]229[.]96[.]242` | ARTEX (generic) | FBI PSA source IP (proxy/VPN, may be reassigned) | medium | FBI-PSA-261205 (T1) |
| `121[.]143[.]99[.]191` | ARTEX (generic) | FBI PSA source IP (proxy/VPN, may be reassigned) | medium | FBI-PSA-261205 (T1) |
| `185[.]52[.]173[.]122` | ARTEX (generic) | FBI PSA source IP (proxy/VPN, may be reassigned) | medium | FBI-PSA-261205 (T1) |
| `197[.]248[.]143[.]246` | ARTEX (generic) | FBI PSA source IP (proxy/VPN, may be reassigned) | medium | FBI-PSA-261205 (T1) |
| `23[.]227[.]198[.]206` | ARTEX (generic) | FBI PSA source IP (proxy/VPN, may be reassigned) | medium | FBI-PSA-261205 (T1) |
| `87[.]255[.]201[.]8` | ARTEX (generic) | FBI PSA source IP (proxy/VPN, may be reassigned) | medium | FBI-PSA-261205 (T1) |
| `122[.]117[.]135[.]202` | ARTEX (generic) | FBI PSA source IP (proxy/VPN, may be reassigned) | medium | FBI-PSA-261205 (T1) |
| `185[.]67[.]78[.]178` | ARTEX (generic) | FBI PSA source IP (proxy/VPN, may be reassigned) | medium | FBI-PSA-261205 (T1) |
| `202[.]126[.]93[.]163` | ARTEX (generic) | FBI PSA source IP (proxy/VPN, may be reassigned) | medium | FBI-PSA-261205 (T1) |
| `31[.]31[.]226[.]238` | ARTEX (generic) | FBI PSA source IP (proxy/VPN, may be reassigned) | medium | FBI-PSA-261205 (T1) |
| `89[.]203[.]148[.]103` | ARTEX (generic) | FBI PSA source IP (proxy/VPN, may be reassigned) | medium | FBI-PSA-261205 (T1) |
| `122[.]45[.]170[.]63` | ARTEX (generic) | FBI PSA source IP (proxy/VPN, may be reassigned) | medium | FBI-PSA-261205 (T1) |
| `185[.]74[.]60[.]80` | ARTEX (generic) | FBI PSA source IP (proxy/VPN, may be reassigned) | medium | FBI-PSA-261205 (T1) |
| `211[.]21[.]221[.]71` | ARTEX (generic) | FBI PSA source IP (proxy/VPN, may be reassigned) | medium | FBI-PSA-261205 (T1) |
| `34[.]156[.]218[.]56` | ARTEX (generic) | FBI PSA source IP (proxy/VPN, may be reassigned) | medium | FBI-PSA-261205 (T1) |
| `89[.]28[.]166[.]14` | ARTEX (generic) | FBI PSA source IP (proxy/VPN, may be reassigned) | medium | FBI-PSA-261205 (T1) |
| `128[.]0[.]182[.]166` | ARTEX (generic) | FBI PSA source IP (proxy/VPN, may be reassigned) | medium | FBI-PSA-261205 (T1) |
| `185[.]90[.]164[.]218` | ARTEX (generic) | FBI PSA source IP (proxy/VPN, may be reassigned) | medium | FBI-PSA-261205 (T1) |
| `211[.]73[.]189[.]137` | ARTEX (generic) | FBI PSA source IP (proxy/VPN, may be reassigned) | medium | FBI-PSA-261205 (T1) |
| `45[.]161[.]237[.]184` | ARTEX (generic) | FBI PSA source IP (proxy/VPN, may be reassigned) | medium | FBI-PSA-261205 (T1) |
| `91[.]103[.]248[.]111` | ARTEX (generic) | FBI PSA source IP (proxy/VPN, may be reassigned) | medium | FBI-PSA-261205 (T1) |
| `146[.]70[.]100[.]98` | ARTEX (generic) | FBI PSA source IP (proxy/VPN, may be reassigned) | medium | FBI-PSA-261205 (T1) |
| `185[.]90[.]164[.]4` | ARTEX (generic) | FBI PSA source IP (proxy/VPN, may be reassigned) | medium | FBI-PSA-261205 (T1) |
| `211[.]73[.]189[.]140` | ARTEX (generic) | FBI PSA source IP (proxy/VPN, may be reassigned) | medium | FBI-PSA-261205 (T1) |
| `45[.]172[.]90[.]130` | ARTEX (generic) | FBI PSA source IP (proxy/VPN, may be reassigned) | medium | FBI-PSA-261205 (T1) |
| `91[.]205[.]93[.]210` | ARTEX (generic) | FBI PSA source IP (proxy/VPN, may be reassigned) | medium | FBI-PSA-261205 (T1) |
| `149[.]255[.]35[.]138` | ARTEX (generic) | FBI PSA source IP (proxy/VPN, may be reassigned) | medium | FBI-PSA-261205 (T1) |
| `185[.]93[.]93[.]158` | ARTEX (generic) | FBI PSA source IP (proxy/VPN, may be reassigned) | medium | FBI-PSA-261205 (T1) |
| `211[.]75[.]35[.]49` | ARTEX (generic) | FBI PSA source IP (proxy/VPN, may be reassigned) | medium | FBI-PSA-261205 (T1) |
| `45[.]5[.]45[.]97` | ARTEX (generic) | FBI PSA source IP (proxy/VPN, may be reassigned) | medium | FBI-PSA-261205 (T1) |
| `91[.]234[.]162[.]115` | ARTEX (generic) | FBI PSA source IP (proxy/VPN, may be reassigned) | medium | FBI-PSA-261205 (T1) |
| `151[.]237[.]57[.]129` | ARTEX (generic) | FBI PSA source IP (proxy/VPN, may be reassigned) | medium | FBI-PSA-261205 (T1) |
| `187[.]103[.]56[.]47` | ARTEX (generic) | FBI PSA source IP (proxy/VPN, may be reassigned) | medium | FBI-PSA-261205 (T1) |
| `212[.]158[.]152[.]157` | ARTEX (generic) | FBI PSA source IP (proxy/VPN, may be reassigned) | medium | FBI-PSA-261205 (T1) |
| `45[.]71[.]45[.]246` | ARTEX (generic) | FBI PSA source IP (proxy/VPN, may be reassigned) | medium | FBI-PSA-261205 (T1) |
| `91[.]92[.]103[.]116` | ARTEX (generic) | FBI PSA source IP (proxy/VPN, may be reassigned) | medium | FBI-PSA-261205 (T1) |
| `167[.]250[.]91[.]129` | ARTEX (generic) | FBI PSA source IP (proxy/VPN, may be reassigned) | medium | FBI-PSA-261205 (T1) |
| `187[.]15[.]92[.]155` | ARTEX (generic) | FBI PSA source IP (proxy/VPN, may be reassigned) | medium | FBI-PSA-261205 (T1) |
| `212[.]158[.]152[.]61` | ARTEX (generic) | FBI PSA source IP (proxy/VPN, may be reassigned) | medium | FBI-PSA-261205 (T1) |
| `46[.]167[.]234[.]222` | ARTEX (generic) | FBI PSA source IP (proxy/VPN, may be reassigned) | medium | FBI-PSA-261205 (T1) |
| `93[.]183[.]128[.]31` | ARTEX (generic) | FBI PSA source IP (proxy/VPN, may be reassigned) | medium | FBI-PSA-261205 (T1) |
| `172[.]82[.]66[.]119` | ARTEX (generic) | FBI PSA source IP (proxy/VPN, may be reassigned) | medium | FBI-PSA-261205 (T1) |
| `187[.]15[.]95[.]47` | ARTEX (generic) | FBI PSA source IP (proxy/VPN, may be reassigned) | medium | FBI-PSA-261205 (T1) |
| `212[.]49[.]22[.]46` | ARTEX (generic) | FBI PSA source IP (proxy/VPN, may be reassigned) | medium | FBI-PSA-261205 (T1) |
| `46[.]175[.]172[.]34` | ARTEX (generic) | FBI PSA source IP (proxy/VPN, may be reassigned) | medium | FBI-PSA-261205 (T1) |
| `146[.]70[.]143[.]155` | ARTEX (generic) | FBI PSA source IP (proxy/VPN, may be reassigned) | medium | FBI-PSA-261205 (T1) |
| `176[.]121[.]7[.]75` | ARTEX (generic) | FBI PSA source IP (proxy/VPN, may be reassigned) | medium | FBI-PSA-261205 (T1) |
| `188[.]120[.]212[.]214` | ARTEX (generic) | FBI PSA source IP (proxy/VPN, may be reassigned) | medium | FBI-PSA-261205 (T1) |
| `212[.]81[.]208[.]106` | ARTEX (generic) | FBI PSA source IP (proxy/VPN, may be reassigned) | medium | FBI-PSA-261205 (T1) |
| `46[.]23[.]55[.]118` | ARTEX (generic) | FBI PSA source IP (proxy/VPN, may be reassigned) | medium | FBI-PSA-261205 (T1) |
| `89[.]40[.]206[.]70` | ARTEX (generic) | FBI PSA source IP (proxy/VPN, may be reassigned) | medium | FBI-PSA-261205 (T1) |
| `176[.]226[.]140[.]53` | ARTEX (generic) | FBI PSA source IP (proxy/VPN, may be reassigned) | medium | FBI-PSA-261205 (T1) |
| `188[.]130[.]130[.]111` | ARTEX (generic) | FBI PSA source IP (proxy/VPN, may be reassigned) | medium | FBI-PSA-261205 (T1) |
| `213[.]184[.]245[.]27` | ARTEX (generic) | FBI PSA source IP (proxy/VPN, may be reassigned) | medium | FBI-PSA-261205 (T1) |
| `46[.]23[.]55[.]171` | ARTEX (generic) | FBI PSA source IP (proxy/VPN, may be reassigned) | medium | FBI-PSA-261205 (T1) |
| `178[.]77[.]217[.]52` | ARTEX (generic) | FBI PSA source IP (proxy/VPN, may be reassigned) | medium | FBI-PSA-261205 (T1) |
| `176[.]62[.]228[.]82` | ARTEX (generic) | FBI PSA source IP (proxy/VPN, may be reassigned) | medium | FBI-PSA-261205 (T1) |
| `188[.]75[.]131[.]212` | ARTEX (generic) | FBI PSA source IP (proxy/VPN, may be reassigned) | medium | FBI-PSA-261205 (T1) |
| `213[.]191[.]117[.]153` | ARTEX (generic) | FBI PSA source IP (proxy/VPN, may be reassigned) | medium | FBI-PSA-261205 (T1) |
| `46[.]33[.]102[.]18` | ARTEX (generic) | FBI PSA source IP (proxy/VPN, may be reassigned) | medium | FBI-PSA-261205 (T1) |
| `181[.]188[.]202[.]22` | ARTEX (generic) | FBI PSA source IP (proxy/VPN, may be reassigned) | medium | FBI-PSA-261205 (T1) |
| `176[.]62[.]229[.]206` | ARTEX (generic) | FBI PSA source IP (proxy/VPN, may be reassigned) | medium | FBI-PSA-261205 (T1) |
| `188[.]75[.]152[.]58` | ARTEX (generic) | FBI PSA source IP (proxy/VPN, may be reassigned) | medium | FBI-PSA-261205 (T1) |
| `213[.]81[.]174[.]19` | ARTEX (generic) | FBI PSA source IP (proxy/VPN, may be reassigned) | medium | FBI-PSA-261205 (T1) |
| `49[.]238[.]57[.]250` | ARTEX (generic) | FBI PSA source IP (proxy/VPN, may be reassigned) | medium | FBI-PSA-261205 (T1) |
| `193[.]228[.]206[.]214` | ARTEX (generic) | FBI PSA source IP (proxy/VPN, may be reassigned) | medium | FBI-PSA-261205 (T1) |
| `177[.]129[.]204[.]54` | ARTEX (generic) | FBI PSA source IP (proxy/VPN, may be reassigned) | medium | FBI-PSA-261205 (T1) |
| `189[.]1[.]185[.]123` | ARTEX (generic) | FBI PSA source IP (proxy/VPN, may be reassigned) | medium | FBI-PSA-261205 (T1) |
| `216[.]183[.]125[.]200` | ARTEX (generic) | FBI PSA source IP (proxy/VPN, may be reassigned) | medium | FBI-PSA-261205 (T1) |
| `59[.]126[.]49[.]238` | ARTEX (generic) | FBI PSA source IP (proxy/VPN, may be reassigned) | medium | FBI-PSA-261205 (T1) |
| `193[.]86[.]97[.]133` | ARTEX (generic) | FBI PSA source IP (proxy/VPN, may be reassigned) | medium | FBI-PSA-261205 (T1) |
| `177[.]52[.]118[.]155` | ARTEX (generic) | FBI PSA source IP (proxy/VPN, may be reassigned) | medium | FBI-PSA-261205 (T1) |
| `190[.]47[.]106[.]10` | ARTEX (generic) | FBI PSA source IP (proxy/VPN, may be reassigned) | medium | FBI-PSA-261205 (T1) |
| `216[.]183[.]125[.]201` | ARTEX (generic) | FBI PSA source IP (proxy/VPN, may be reassigned) | medium | FBI-PSA-261205 (T1) |
| `60[.]249[.]180[.]219` | ARTEX (generic) | FBI PSA source IP (proxy/VPN, may be reassigned) | medium | FBI-PSA-261205 (T1) |
| `220[.]132[.]193[.]35` | ARTEX (generic) | FBI PSA source IP (proxy/VPN, may be reassigned) | medium | FBI-PSA-261205 (T1) |
| `178[.]72[.]246[.]229` | ARTEX (generic) | FBI PSA source IP (proxy/VPN, may be reassigned) | medium | FBI-PSA-261205 (T1) |
| `191[.]187[.]225[.]252` | ARTEX (generic) | FBI PSA source IP (proxy/VPN, may be reassigned) | medium | FBI-PSA-261205 (T1) |
| `220[.]117[.]140[.]186` | ARTEX (generic) | FBI PSA source IP (proxy/VPN, may be reassigned) | medium | FBI-PSA-261205 (T1) |
| `66[.]165[.]246[.]73` | ARTEX (generic) | FBI PSA source IP (proxy/VPN, may be reassigned) | medium | FBI-PSA-261205 (T1) |
| `220[.]133[.]207[.]128` | ARTEX (generic) | FBI PSA source IP (proxy/VPN, may be reassigned) | medium | FBI-PSA-261205 (T1) |
| `80[.]250[.]56[.]25` | ARTEX (generic) | FBI PSA source IP (proxy/VPN, may be reassigned) | medium | FBI-PSA-261205 (T1) |
| `80[.]253[.]237[.]154` | ARTEX (generic) | FBI PSA source IP (proxy/VPN, may be reassigned) | medium | FBI-PSA-261205 (T1) |
| `85[.]202[.]161[.]25` | Unattributed (financial campaign) | Primary ARTEX host | high | SOPHOS-CTU-202611 (T2) |
| `45[.]249[.]89[.]172` | Unattributed (financial campaign) | Second ARTEX host, AdaptixC2 listeners, malformed SSH banner :54444 | high | SOPHOS-CTU-202611 (T2) |
| `47[.]79[.]4[.]33` | AntiFox (ARTEX-family fork) | AntiFox-linked source infrastructure (Alibaba Cloud) | medium | AWN-20261110 (T2), ESENTIRE-20261201 (T2) |
| `8[.]208[.]101[.]210` | AntiFox (ARTEX-family fork) | AntiFox-linked source infrastructure (Alibaba Cloud) | medium | AWN-20261110 (T2) |
| `23[.]248[.]226[.]251` | Unknown (South Korea financial campaign) | Work server (Zscaler); same operator as jump server 38.244.50.120 | medium | ZSCALER-20261021 (T2) |
| `23[.]248[.]226[.]252` | Unknown (South Korea financial campaign) | Work server (Zscaler); same operator as jump server 38.244.50.120 | medium | ZSCALER-20261021 (T2) |
| `23[.]248[.]226[.]253` | Unknown (South Korea financial campaign) | Work server (Zscaler); same operator as jump server 38.244.50.120 | medium | ZSCALER-20261021 (T2) |
| `23[.]248[.]226[.]254` | Unknown (South Korea financial campaign) | Work server (Zscaler); same operator as jump server 38.244.50.120 | medium | ZSCALER-20261021 (T2) |
| `161[.]8[.]161[.]140` | Unknown (South Korea financial campaign) | Upstream SOCKS proxy on :11005 (Zscaler) | medium | ZSCALER-20261021 (T2) |
| `31[.]22[.]91[.]156` | Chinese-nexus groups (Amazon, moderate confidence) | ARTEX agent traffic to Amazon MadPot LLM-API decoys, Campaign 1 (AI API key and cloud credential theft), seen 2026-10-14 to 2026-10-19 | medium | AMZN-20261113 (T2) |
| `150[.]136[.]38[.]110` | Chinese-nexus groups (Amazon, moderate confidence) | ARTEX agent traffic to Amazon MadPot LLM-API decoys, Campaign 1 (AI API key and cloud credential theft), seen 2026-10-31 | medium | AMZN-20261113 (T2) |
| `128[.]242[.]115[.]131` | Chinese-nexus groups (Amazon, moderate confidence) | ARTEX agent traffic to Amazon MadPot LLM-API decoys, Campaign 1 (AI API key and cloud credential theft), seen 2026-10-31 | medium | AMZN-20261113 (T2) |
| `216[.]176[.]239[.]231` | Chinese-nexus groups (Amazon, moderate confidence) | ARTEX agent traffic to Amazon MadPot LLM-API decoys, Campaign 1 (AI API key and cloud credential theft), seen 2026-11-02 | medium | AMZN-20261113 (T2) |
| `212[.]107[.]28[.]51` | Chinese-nexus groups (Amazon, moderate confidence) | ARTEX agent traffic to Amazon MadPot LLM-API decoys, Campaign 2 (crypto exchange KYC bypass with deepfakes), seen 2026-10-14 | medium | AMZN-20261113 (T2) |
| `103[.]142[.]140[.]158` | Chinese-nexus groups (Amazon, moderate confidence) | ARTEX agent traffic to Amazon MadPot LLM-API decoys, Campaign 2 (crypto exchange KYC bypass with deepfakes), seen 2026-10-17 | medium | AMZN-20261113 (T2) |
| `125[.]103[.]213[.]41` | Chinese-nexus groups (Amazon, moderate confidence) | ARTEX agent traffic to Amazon MadPot LLM-API decoys, Campaign 2 (crypto exchange KYC bypass with deepfakes), seen 2026-10-18 to 2026-10-19 | medium | AMZN-20261113 (T2) |
| `179[.]43[.]140[.]215` | Unattributed (NemesIIS, ARTEX panel) | ARTEX panel that tried NemesIIS against 27 servers at 15 customers in about four hours on 10 Dec 2026 and exploited two | high | ESENTIRE-20261210 (T2) |
| `179[.]43[.]175[.]22` | Unattributed (NemesIIS, ARTEX panel) | FleetAgent C2 and payload host used after the ARTEX panel exploited NemesIIS | high | ESENTIRE-20261210 (T2) |
| `45[.]61[.]137[.]16` | ARTEX (generic) | Listed as an eSentire observation, no further context | medium | ESENTIRE-20261201 (T2) |
| `23[.]132[.]132[.]30` | CyberSuperMan (Group-IB) | Operator console: rebranded ARTEX login page "airsuperMAN" on 19000/tcp | medium | GROUPIB-20261210 (T2) |
| `154[.]36[.]161[.]241` | CyberSuperMan (Group-IB) | Operator console: rebranded ARTEX login page "airsuperMAN" on 19000/tcp; also exposed a /leak exfiltration endpoint | medium | GROUPIB-20261210 (T2) |
| `23[.]132[.]132[.]70` | CyberSuperMan (Group-IB) | Operator console: rebranded ARTEX login page "airsuperMAN" on 19000/tcp, recorded 16 to 24 Nov 2026 | medium | GROUPIB-20261210 (T2) |
| `186[.]244[.]247[.]196` | CyberSuperMan (Group-IB) | Operator console: rebranded ARTEX login page "airsuperMAN" on 19000/tcp, recorded 21 Nov 2026 | medium | GROUPIB-20261210 (T2) |

## http-cookie (1)

| Indicator | Actor | Context | Confidence | Sources (tier) |
|---|---|---|---|---|
| `artex_gate` | ARTEX (generic) | Cookie set by a server, matched by Proofpoint ET rules; may also be authorised testing | medium | PROOFPOINT-20261221 (T2) |

## scheduled-task (1)

| Indicator | Actor | Context | Confidence | Sources (tier) |
|---|---|---|---|---|
| `WinWatchdog` | Unattributed (NemesIIS, ARTEX panel) | Scheduled task that runs C:\ProgramData\winsvc.exe every five minutes | medium | ESENTIRE-20261210 (T2) |
