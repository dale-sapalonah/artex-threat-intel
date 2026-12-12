# ARTEX IOC table

_Generated 2026-12-12T22:31:45Z from `iocs.csv`. Network values are defanged here; raw values are in the CSV/JSON/STIX/MISP files._

**236 indicators.** Every row is traceable to at least one primary source listed in [sources.csv](sources.csv).

## sha256 (5)

| Indicator | Actor | Context | Confidence | Sources |
|---|---|---|---|---|
| `49fe70419fd19b81ca8d730a6ef7c1ec71b681d60b390761070d42686c7d2068` | VAPOR PANDA | GameHook binary renamed svchost.exe, sideloads BLOODALCHEMY | high | CS-20261029, S1-20261113 |
| `3fb5a9fb3e2cb1d6208966bd4e55d10282d19c7250d827efa560463d60a12ee4` | VAPOR PANDA | BLOODALCHEMY loader DLL graphics-hook-filter64.dll | high | CS-20261029, S1-20261113 |
| `364251838edfcf5ef1107fa692da3c5bd9a540482449f645992830134bf807ab` | VAPOR PANDA | BLOODALCHEMY encrypted payload graphics-hook_config.bin | high | CS-20261029, S1-20261113 |
| `d5070f52262effe216b840711343bff8f2787f39208d887d8dfd9c673f8d1573` | Unattributed | Backdoored ARTEX component | medium | S1-20261113 |
| `527b66e91b4b7d382fadffc6127e07b0c0543ef1c2d18ac0f16dfde9da8934d5` | Unattributed (financial campaign) | AdaptixC2 backdoor msdtc.exe | high | SOPHOS-CTU-202611 |

## sha1 (1)

| Indicator | Actor | Context | Confidence | Sources |
|---|---|---|---|---|
| `ddffc01fd55a2139e3cf9820625f82d4070e586f` | Unattributed (financial campaign) | AdaptixC2 backdoor msdtc.exe | high | SOPHOS-CTU-202611 |

## md5 (1)

| Indicator | Actor | Context | Confidence | Sources |
|---|---|---|---|---|
| `46e6d7b5ed6f14b6d8d4de59d449e8d6` | Unattributed (financial campaign) | AdaptixC2 backdoor msdtc.exe | high | SOPHOS-CTU-202611 |

## x509-sha256 (1)

| Indicator | Actor | Context | Confidence | Sources |
|---|---|---|---|---|
| `C7A884AFCD7F91408921890D9617BEF6BFAC3DAE992BC25BB9C48C0395A60842` | ARTEX (generic) | Default ARTEX console TLS certificate, issuer O=ARTEX | high | S1-20261113 |

## x509-cn (1)

| Indicator | Actor | Context | Confidence | Sources |
|---|---|---|---|---|
| `dc-https-443` | Unattributed (financial campaign) | Self-signed TLS certificate CN on ARTEX/C2 host | high | SOPHOS-CTU-202611 |

## favicon-mmh3 (1)

| Indicator | Actor | Context | Confidence | Sources |
|---|---|---|---|---|
| `-576220750` | ARTEX (tool) | Console favicon (Shodan http.favicon.hash) | high | ARTEX-SRC-7faef39 |

## favicon-sha256 (1)

| Indicator | Actor | Context | Confidence | Sources |
|---|---|---|---|---|
| `8b567c0244f2dbee787165aea9c4ddabaaafb0fdb3b29899ac898c60a589856b` | ARTEX (tool) | Console favicon.ico SHA-256 | high | ARTEX-SRC-7faef39 |

## http-title (1)

| Indicator | Actor | Context | Confidence | Sources |
|---|---|---|---|---|
| `ARTEX — Autonomous Penetration Testing Console` | ARTEX (tool) | Default console page title | high | ARTEX-SRC-7faef39 |

## http-header (1)

| Indicator | Actor | Context | Confidence | Sources |
|---|---|---|---|---|
| `X-Keenable-Title: ARTEX` | ARTEX (tool) | Outbound web-search request header to api.keenable.ai | high | ARTEX-SRC-7faef39 |

## port (3)

| Indicator | Actor | Context | Confidence | Sources |
|---|---|---|---|---|
| `8787/tcp` | ARTEX (tool) | Console web UI/API default port (also reported by SentinelOne) | medium | ARTEX-SRC-7faef39 |
| `8788/tcp` | ARTEX (tool) | Traffic-recording proxy default port | medium | ARTEX-SRC-7faef39 |
| `8789/tcp` | ARTEX (tool) | artex-runner default port | medium | ARTEX-SRC-7faef39 |

## string (3)

| Indicator | Actor | Context | Confidence | Sources |
|---|---|---|---|---|
| `artex-probe:open` | ARTEX (tool) | Network-isolation self-test output in worker pods (also artex-probe:blocked/noenv/error) | high | ARTEX-SRC-7faef39 |
| `github.com/Autumn-27/artex` | ARTEX (tool) | Go module path embedded in ARTEX binaries (survives -trimpath) | high | ARTEX-SRC-7faef39 |
| `github.com/Autumn-27/norma` | ARTEX (tool) | Go module path of the norma agent SDK embedded in ARTEX binaries | high | ARTEX-SRC-7faef39 |

## domain (7)

| Indicator | Actor | Context | Confidence | Sources |
|---|---|---|---|---|
| `nginxmysql[.]com` | VAPOR PANDA | BLOODALCHEMY C2 | high | CS-20261029, S1-20261113 |
| `sqlserver-sqlite[.]com` | VAPOR PANDA | BLOODALCHEMY C2 | high | CS-20261029, S1-20261113 |
| `www[.]ddduuuppp[.]com` | VAPOR PANDA | BLOODALCHEMY C2 | high | CS-20261029, S1-20261113 |
| `xcai[.]pro` | Multiple | LLM API reseller used to power ARTEX (South Korea financial campaign) | high | FBI-FLASH-261113, S1-20261113 |
| `direct[.]xcai[.]pro` | Multiple | LLM API reseller endpoint | high | S1-20261113 |
| `fofoapi[.]com` | Unattributed | Listed as ARTEX-related infrastructure | medium | S1-20261113 |
| `u6ud2s[.]dnslog[.]cn` | Unattributed | OOB DNS callback domain | medium | S1-20261113 |

## domain-dualuse (6)

| Indicator | Actor | Context | Confidence | Sources |
|---|---|---|---|---|
| `webhook[.]site` | Multiple | Exfil/OOB callbacks via rotating URLs (491 in one GTIG case); legit service | low | FBI-FLASH-261113, GTIG-20261030, TODYL-20261116 |
| `api[.]db-ip[.]com` | Multiple | Victim geolocation lookup; legit service | low | FBI-FLASH-261113 |
| `api[.]anthropic[.]com` | Multiple | LLM API; anomalous only from servers with no AI use | low | FBI-FLASH-261113 |
| `api[.]deepseek[.]com` | Multiple | LLM API; anomalous only from servers with no AI use | low | FBI-FLASH-261113 |
| `open[.]bigmodel[.]cn` | Multiple | LLM API (GLM); anomalous only from servers with no AI use | low | FBI-FLASH-261113 |
| `api[.]x[.]ai` | Multiple | LLM API (Grok); anomalous only from servers with no AI use | low | FBI-FLASH-261113 |

## user-agent (20)

| Indicator | Actor | Context | Confidence | Sources |
|---|---|---|---|---|
| `artex-auth-pentest` | ARTEX (generic) | ARTEX/agent user-agent (substring match) | high | FBI-PSA-261205 |
| `artex-enrich/` | ARTEX (generic) | ARTEX/agent user-agent (substring match) | high | MSFT-20261125 |
| `norma/` | ARTEX (generic) | ARTEX/agent user-agent (substring match) | medium | MSFT-20261125, TODYL-20261116 |
| `artex-readonly/1.0` | ARTEX (generic) | ARTEX/agent user-agent (substring match) | high | S1-20261113 |
| `artex-pentest/1.0` | ARTEX (generic) | ARTEX/agent user-agent (substring match) | high | S1-20261113 |
| `artex-audit/1.0` | ARTEX (generic) | ARTEX/agent user-agent (substring match) | high | S1-20261113 |
| `artex-spawn/1` | ARTEX (generic) | ARTEX/agent user-agent (substring match) | high | S1-20261113 |
| `artex-verify/1.0` | ARTEX (generic) | ARTEX/agent user-agent (substring match) | high | S1-20261113 |
| `ARTEX-worker/1.0` | ARTEX (generic) | ARTEX/agent user-agent (substring match) | high | S1-20261113 |
| `artex-i21861-canary` | ARTEX (generic) | ARTEX/agent user-agent (substring match) | high | S1-20261113 |
| `Mozilla/5.0 ARTeX` | ARTEX (generic) | ARTEX/agent user-agent (substring match) | high | S1-20261113 |
| `ARTeX-authorized-pentest` | ARTEX (generic) | ARTEX/agent user-agent (substring match) | high | S1-20261113 |
| `ReconProbe/1.0` | Storm-0940 | ARTEX/agent user-agent (substring match) | medium | TODYL-20261116 |
| `azure-toolkit/1.0` | Storm-0940 | Generic tool UA, only meaningful with burst behaviour | low | MSFT-20261021 |
| `python-requests/2.34.2` | Storm-0940 | Generic tool UA, only meaningful with burst behaviour | low | MSFT-20261021, TODYL-20261116 |
| `python-requests/2.31.0` | Storm-0940 | Generic tool UA, only meaningful with burst behaviour | low | MSFT-20261021 |
| `Python-urllib/3.12` | Storm-0940 | Generic tool UA, only meaningful with burst behaviour | low | MSFT-20261021, TODYL-20261116 |
| `curl/7.88.1` | Storm-0940 | Generic tool UA, only meaningful with burst behaviour | low | MSFT-20261021, TODYL-20261116 |
| `ARTEX-Assessment/1.0` | ARTEX (tool) | Opt-in assessment UA; may carry '(engagement=<ref>)'. Seen = ARTEX that chose to identify itself | high | ARTEX-SRC-7faef39 |
| `artex-update-check` | ARTEX (tool) | ARTEX console update check to api.github.com | high | ARTEX-SRC-7faef39 |

## entra-app-id (3)

| Indicator | Actor | Context | Confidence | Sources |
|---|---|---|---|---|
| `506e08f9-6e9a-4da4-942b-a099a03644ae` | Storm-0940 | ConnectWise Cloud Backup app abused for downstream tenant access; review, do not blindly block (legit vendor app) | medium | MSFT-20261021, S1-20261113 |
| `24205314-2b89-4e07-a2a4-579e898a5640` | Storm-0940 | ConnectWise MS Teams app; review, do not blindly block (legit vendor app) | medium | MSFT-20261021, S1-20261113 |
| `0de14c77-b9b0-4137-9360-34878a929827` | Storm-0940 | ConnectWise MS Graph app; review, do not blindly block (legit vendor app) | medium | MSFT-20261021, S1-20261113 |

## filename (11)

| Indicator | Actor | Context | Confidence | Sources |
|---|---|---|---|---|
| `cl1217.jsp` | Unattributed | JSP webshell | high | GTIG-20261030, TODYL-20261116 |
| `f1219a.jsp` | Unattributed | JSP webshell | high | GTIG-20261030, TODYL-20261116 |
| `z1219.jsp` | Unattributed | JSP webshell written via MySQL general_log poisoning | high | GTIG-20261030, TODYL-20261116 |
| `graphics-hook-filter64.dll` | VAPOR PANDA | BLOODALCHEMY loader | high | CS-20261029 |
| `graphics-hook_config.bin` | VAPOR PANDA | BLOODALCHEMY payload | high | CS-20261029 |
| `artex-exec-wrap` | ARTEX (tool) | Worker command wrapper binary /usr/local/bin/artex-exec-wrap | high | ARTEX-SRC-7faef39 |
| `artex-runner` | ARTEX (tool) | Sandbox runner binary | high | ARTEX-SRC-7faef39 |
| `artex-egress-proxy` | ARTEX (tool) | Egress proxy binary | high | ARTEX-SRC-7faef39 |
| `artex-mcp-server` | ARTEX (tool) | MCP server binary | high | ARTEX-SRC-7faef39 |
| `artex-mcp-bridge` | ARTEX (tool) | MCP bridge binary | high | ARTEX-SRC-7faef39 |
| `msdtc.exe` | Unattributed (financial campaign) | AdaptixC2 backdoor name (masquerades as MSDTC; check path/signature) | medium | SOPHOS-CTU-202611 |

## filename-pattern (1)

| Indicator | Actor | Context | Confidence | Sources |
|---|---|---|---|---|
| `artex-probe-*` | ARTEX (generic) | Probe files written during upload/capability tests (5-digit incrementing suffix) | high | GTIG-20261030, TODYL-20261116, S1-20261113 |

## path (8)

| Indicator | Actor | Context | Confidence | Sources |
|---|---|---|---|---|
| `C:\ProgramData\artx5v\` | VAPOR PANDA | ARTEX working directory | high | CS-20261029, S1-20261113 |
| `C:\Windows\Temp\artx_*` | Unattributed | artx_ prefixed files | high | HUNTRESS-20261207 |
| `C:\Users\Public\artx*.ps1` | Unattributed | artx prefixed PowerShell scripts | high | HUNTRESS-20261207 |
| `/tmp/zz*.jsp` | Unattributed | zz-prefixed JSP files (Tomcat intrusion) | high | HUNTRESS-20261207 |
| `/tmp/zzorig.txt` | Unattributed | Staging file deleted by attacker | high | HUNTRESS-20261207 |
| `/app/artex` | ARTEX (generic) | ARTEX container binary; parent of sh -c | high | S1-20261113 |
| `/opt/artex/` | ARTEX (tool) | Install/data directory (/opt/artex/keys, /opt/artex/data/tasks); also seen by Sophos | high | ARTEX-SRC-7faef39 |
| `/etc/ispip.clang.cn/all_cn.txt` | Unattributed (financial campaign) | File on ARTEX host | medium | SOPHOS-CTU-202611 |

## account-pattern (1)

| Indicator | Actor | Context | Confidence | Sources |
|---|---|---|---|---|
| `ArtexProbe` | ARTEX (generic) | Accounts created by ARTEX with plaintext passwords | high | GTIG-20261030, TODYL-20261116 |

## sql-agent-job (1)

| Indicator | Actor | Context | Confidence | Sources |
|---|---|---|---|---|
| `zz201_*` | Unattributed | SQL Server Agent job name pattern (SQLSERVERAGENT Event ID 208) | high | HUNTRESS-20261207 |

## intent-id (1)

| Indicator | Actor | Context | Confidence | Sources |
|---|---|---|---|---|
| `i<digits> (e.g. i34211)` | ARTEX (generic) | Leaked ARTEX planner intent ID in command telemetry | high | HUNTRESS-20261207 |

## docker-image (3)

| Indicator | Actor | Context | Confidence | Sources |
|---|---|---|---|---|
| `tomicdd/artex` | ARTEX (generic) | Docker image of ARTEX; treat internal pulls as suspicious | high | S1-20261113 |
| `congdonglinux/artex` | ARTEX (generic) | Docker image of ARTEX; treat internal pulls as suspicious | high | S1-20261113 |
| `ghcr.io/baarai/artex` | ARTEX (tool) | Official console image (also -runner, -worker, -egress-proxy) | high | ARTEX-SRC-7faef39 |

## av-detection (1)

| Indicator | Actor | Context | Confidence | Sources |
|---|---|---|---|---|
| `Behavior:Win64/ArtexAI` | ARTEX (generic) | Microsoft Defender Antivirus behavioural detection | high | MSFT-20261125 |

## ipv4 (154)

| Indicator | Actor | Context | Confidence | Sources |
|---|---|---|---|---|
| `144[.]172[.]64[.]60` | Storm-0940 | ConnectWise campaign infrastructure / password spray | high | MSFT-20261021, FBI-FLASH-261113, TODYL-20261116, S1-20261113 |
| `144[.]172[.]64[.]99` | Storm-0940 | ConnectWise campaign infrastructure / password spray | high | MSFT-20261021, FBI-FLASH-261113, TODYL-20261116, S1-20261113 |
| `144[.]172[.]64[.]128` | Storm-0940 | ConnectWise campaign infrastructure / password spray | high | MSFT-20261021, FBI-FLASH-261113, TODYL-20261116, S1-20261113 |
| `187[.]15[.]88[.]186` | Storm-0940 | Transient VPN IPs, Graph API via compromised apps (Oct 15-16 2026) | medium | MSFT-20261021, FBI-FLASH-261113, S1-20261113 |
| `187[.]15[.]89[.]186` | Storm-0940 | Transient VPN IPs, Graph API via compromised apps (Oct 15-16 2026) | medium | MSFT-20261021, FBI-FLASH-261113, S1-20261113 |
| `187[.]15[.]90[.]217` | Storm-0940 | Transient VPN IPs, Graph API via compromised apps (Oct 15-16 2026) | medium | MSFT-20261021, FBI-FLASH-261113, S1-20261113 |
| `104[.]194[.]150[.]21` | Storm-0940 | Per Wiz (via Todyl) | medium | TODYL-20261116 |
| `167[.]88[.]172[.]97` | Storm-0940 | Per Wiz (via Todyl) | medium | TODYL-20261116 |
| `199[.]19[.]95[.]66` | Storm-3358 | WISP C2 nodes | high | MSFT-20261106, FBI-FLASH-261113, TODYL-20261116, S1-20261113 |
| `199[.]19[.]95[.]67` | Storm-3358 | WISP C2 nodes | high | MSFT-20261106, FBI-FLASH-261113, TODYL-20261116, S1-20261113 |
| `199[.]19[.]95[.]68` | Storm-3358 | WISP C2 nodes | high | MSFT-20261106, FBI-FLASH-261113, TODYL-20261116, S1-20261113 |
| `91[.]92[.]240[.]238` | Storm-3358 | ARTEX servers | high | MSFT-20261106, FBI-FLASH-261113, TODYL-20261116, S1-20261113 |
| `85[.]11[.]168[.]45` | Storm-3358 | ARTEX servers | high | MSFT-20261106, FBI-FLASH-261113, TODYL-20261116, S1-20261113 |
| `178[.]16[.]54[.]129` | Storm-3358 | ARTEX servers | high | MSFT-20261106, FBI-FLASH-261113, TODYL-20261116, S1-20261113 |
| `31[.]77[.]229[.]35` | Storm-3358 | ARTEX servers | high | MSFT-20261106, FBI-FLASH-261113, TODYL-20261116, S1-20261113 |
| `85[.]11[.]167[.]52` | Storm-3358 | C2 server | high | MSFT-20261106, FBI-FLASH-261113, TODYL-20261116, S1-20261113 |
| `38[.]244[.]50[.]120` | Unknown (South Korea financial campaign) | ARTEX console (ports 443, 8090) | high | FBI-FLASH-261113, S1-20261113 |
| `101[.]53[.]80[.]20` | Unknown (South Korea financial campaign) | Proxy | medium | FBI-FLASH-261113, S1-20261113 |
| `205[.]214[.]59[.]31` | Unknown (South Korea financial campaign) | Proxy | medium | FBI-FLASH-261113, S1-20261113 |
| `124[.]155[.]252[.]63` | Unknown (South Korea financial campaign) | Proxy | medium | FBI-FLASH-261113, S1-20261113 |
| `154[.]201[.]79[.]246` | Unknown (South Korea financial campaign) | Proxy | medium | FBI-FLASH-261113, S1-20261113 |
| `23[.]248[.]249[.]90` | Unknown (South Korea financial campaign) | Proxy | medium | FBI-FLASH-261113, S1-20261113 |
| `23[.]158[.]220[.]98` | Unknown (South Korea financial campaign) | Proxy | medium | FBI-FLASH-261113, S1-20261113 |
| `103[.]248[.]148[.]84` | Unknown (South Korea financial campaign) | Proxy | medium | FBI-FLASH-261113, S1-20261113 |
| `203[.]160[.]133[.]172` | Unknown (South Korea financial campaign) | Proxy | medium | FBI-FLASH-261113, S1-20261113 |
| `209[.]209[.]85[.]38` | Unknown (South Korea financial campaign) | Proxy | medium | FBI-FLASH-261113, S1-20261113 |
| `45[.]153[.]126[.]223` | VAPOR PANDA | BLOODALCHEMY C2 resolution | high | CS-20261029, S1-20261113 |
| `89[.]46[.]234[.]50` | VAPOR PANDA | BLOODALCHEMY C2 resolution | high | CS-20261029, S1-20261113 |
| `192[.]121[.]47[.]20` | VAPOR PANDA | BLOODALCHEMY C2 resolution | high | CS-20261029, S1-20261113 |
| `102[.]216[.]154[.]102` | ARTEX (generic) | ARTEX in AWS | medium | S1-20261113 |
| `103[.]54[.]154[.]32` | ARTEX (generic) | ARTEX in AWS | medium | S1-20261113 |
| `103[.]54[.]154[.]40` | ARTEX (generic) | ARTEX in AWS | medium | S1-20261113 |
| `118[.]107[.]47[.]11` | ARTEX (generic) | Open directory :9999 | medium | S1-20261113 |
| `130[.]94[.]31[.]86` | ARTEX (generic) | Open directory :18888, ARTEX panel :878 | medium | S1-20261113 |
| `149[.]88[.]85[.]20` | ARTEX (generic) | Open directory :8899 | medium | S1-20261113 |
| `154[.]36[.]136[.]197` | ARTEX (generic) | ARTEX in AWS | medium | S1-20261113 |
| `154[.]36[.]136[.]23` | ARTEX (generic) | ARTEX in AWS | medium | S1-20261113 |
| `154[.]64[.]252[.]77` | ARTEX (generic) | ARTEX in AWS | medium | S1-20261113 |
| `156[.]251[.]11[.]39` | ARTEX (generic) | ARTEX panel :8787, SMB toolkit | medium | S1-20261113 |
| `157[.]22[.]126[.]128` | ARTEX (generic) | Recon against Azure AI workloads | medium | S1-20261113 |
| `169[.]128[.]55[.]214` | ARTEX (generic) | ARTEX in AWS | medium | S1-20261113 |
| `199[.]19[.]77[.]18` | ARTEX (generic) | Tor exit node | medium | S1-20261113 |
| `199[.]19[.]77[.]84` | ARTEX (generic) | Suspected ARTEX use | medium | S1-20261113 |
| `202[.]95[.]14[.]60` | ARTEX (generic) | Open directory :18090 | medium | S1-20261113 |
| `212[.]129[.]221[.]26` | ARTEX (generic) | Open directory :8080 | medium | S1-20261113 |
| `23[.]248[.]226[.]250` | ARTEX (generic) | Jump server, open directory :18099, JNDI/LDAP :8001 | medium | S1-20261113 |
| `45[.]145[.]228[.]25` | ARTEX (generic) | ARTEX in AWS | medium | S1-20261113 |
| `65[.]87[.]223[.]26` | ARTEX (generic) | Shell commands in user agents | medium | S1-20261113 |
| `82[.]158[.]88[.]233` | ARTEX (generic) | ARTEX in AWS | medium | S1-20261113 |
| `88[.]229[.]22[.]232` | ARTEX (generic) | ARTEX in AWS | medium | S1-20261113 |
| `103[.]158[.]45[.]246` | ARTEX (generic) | FBI PSA source IP (proxy/VPN, may be reassigned) | medium | FBI-PSA-261205 |
| `185[.]152[.]181[.]15` | ARTEX (generic) | FBI PSA source IP (proxy/VPN, may be reassigned) | medium | FBI-PSA-261205 |
| `193[.]86[.]97[.]83` | ARTEX (generic) | FBI PSA source IP (proxy/VPN, may be reassigned) | medium | FBI-PSA-261205 |
| `220[.]134[.]98[.]202` | ARTEX (generic) | FBI PSA source IP (proxy/VPN, may be reassigned) | medium | FBI-PSA-261205 |
| `80[.]78[.]226[.]43` | ARTEX (generic) | FBI PSA source IP (proxy/VPN, may be reassigned) | medium | FBI-PSA-261205 |
| `109[.]120[.]37[.]30` | ARTEX (generic) | FBI PSA source IP (proxy/VPN, may be reassigned) | medium | FBI-PSA-261205 |
| `185[.]160[.]21[.]61` | ARTEX (generic) | FBI PSA source IP (proxy/VPN, may be reassigned) | medium | FBI-PSA-261205 |
| `193[.]86[.]97[.]86` | ARTEX (generic) | FBI PSA source IP (proxy/VPN, may be reassigned) | medium | FBI-PSA-261205 |
| `220[.]174[.]100[.]46` | ARTEX (generic) | FBI PSA source IP (proxy/VPN, may be reassigned) | medium | FBI-PSA-261205 |
| `81[.]177[.]186[.]247` | ARTEX (generic) | FBI PSA source IP (proxy/VPN, may be reassigned) | medium | FBI-PSA-261205 |
| `109[.]237[.]233[.]52` | ARTEX (generic) | FBI PSA source IP (proxy/VPN, may be reassigned) | medium | FBI-PSA-261205 |
| `185[.]19[.]2[.]152` | ARTEX (generic) | FBI PSA source IP (proxy/VPN, may be reassigned) | medium | FBI-PSA-261205 |
| `193[.]86[.]97[.]89` | ARTEX (generic) | FBI PSA source IP (proxy/VPN, may be reassigned) | medium | FBI-PSA-261205 |
| `220[.]83[.]251[.]183` | ARTEX (generic) | FBI PSA source IP (proxy/VPN, may be reassigned) | medium | FBI-PSA-261205 |
| `84[.]245[.]108[.]83` | ARTEX (generic) | FBI PSA source IP (proxy/VPN, may be reassigned) | medium | FBI-PSA-261205 |
| `112[.]120[.]34[.]17` | ARTEX (generic) | FBI PSA source IP (proxy/VPN, may be reassigned) | medium | FBI-PSA-261205 |
| `185[.]25[.]249[.]207` | ARTEX (generic) | FBI PSA source IP (proxy/VPN, may be reassigned) | medium | FBI-PSA-261205 |
| `194[.]1[.]227[.]97` | ARTEX (generic) | FBI PSA source IP (proxy/VPN, may be reassigned) | medium | FBI-PSA-261205 |
| `23[.]227[.]197[.]229` | ARTEX (generic) | FBI PSA source IP (proxy/VPN, may be reassigned) | medium | FBI-PSA-261205 |
| `87[.]229[.]96[.]242` | ARTEX (generic) | FBI PSA source IP (proxy/VPN, may be reassigned) | medium | FBI-PSA-261205 |
| `121[.]143[.]99[.]191` | ARTEX (generic) | FBI PSA source IP (proxy/VPN, may be reassigned) | medium | FBI-PSA-261205 |
| `185[.]52[.]173[.]122` | ARTEX (generic) | FBI PSA source IP (proxy/VPN, may be reassigned) | medium | FBI-PSA-261205 |
| `197[.]248[.]143[.]246` | ARTEX (generic) | FBI PSA source IP (proxy/VPN, may be reassigned) | medium | FBI-PSA-261205 |
| `23[.]227[.]198[.]206` | ARTEX (generic) | FBI PSA source IP (proxy/VPN, may be reassigned) | medium | FBI-PSA-261205 |
| `87[.]255[.]201[.]8` | ARTEX (generic) | FBI PSA source IP (proxy/VPN, may be reassigned) | medium | FBI-PSA-261205 |
| `122[.]117[.]135[.]202` | ARTEX (generic) | FBI PSA source IP (proxy/VPN, may be reassigned) | medium | FBI-PSA-261205 |
| `185[.]67[.]78[.]178` | ARTEX (generic) | FBI PSA source IP (proxy/VPN, may be reassigned) | medium | FBI-PSA-261205 |
| `202[.]126[.]93[.]163` | ARTEX (generic) | FBI PSA source IP (proxy/VPN, may be reassigned) | medium | FBI-PSA-261205 |
| `31[.]31[.]226[.]238` | ARTEX (generic) | FBI PSA source IP (proxy/VPN, may be reassigned) | medium | FBI-PSA-261205 |
| `89[.]203[.]148[.]103` | ARTEX (generic) | FBI PSA source IP (proxy/VPN, may be reassigned) | medium | FBI-PSA-261205 |
| `122[.]45[.]170[.]63` | ARTEX (generic) | FBI PSA source IP (proxy/VPN, may be reassigned) | medium | FBI-PSA-261205 |
| `185[.]74[.]60[.]80` | ARTEX (generic) | FBI PSA source IP (proxy/VPN, may be reassigned) | medium | FBI-PSA-261205 |
| `211[.]21[.]221[.]71` | ARTEX (generic) | FBI PSA source IP (proxy/VPN, may be reassigned) | medium | FBI-PSA-261205 |
| `34[.]156[.]218[.]56` | ARTEX (generic) | FBI PSA source IP (proxy/VPN, may be reassigned) | medium | FBI-PSA-261205 |
| `89[.]28[.]166[.]14` | ARTEX (generic) | FBI PSA source IP (proxy/VPN, may be reassigned) | medium | FBI-PSA-261205 |
| `128[.]0[.]182[.]166` | ARTEX (generic) | FBI PSA source IP (proxy/VPN, may be reassigned) | medium | FBI-PSA-261205 |
| `185[.]90[.]164[.]218` | ARTEX (generic) | FBI PSA source IP (proxy/VPN, may be reassigned) | medium | FBI-PSA-261205 |
| `211[.]73[.]189[.]137` | ARTEX (generic) | FBI PSA source IP (proxy/VPN, may be reassigned) | medium | FBI-PSA-261205 |
| `45[.]161[.]237[.]184` | ARTEX (generic) | FBI PSA source IP (proxy/VPN, may be reassigned) | medium | FBI-PSA-261205 |
| `91[.]103[.]248[.]111` | ARTEX (generic) | FBI PSA source IP (proxy/VPN, may be reassigned) | medium | FBI-PSA-261205 |
| `146[.]70[.]100[.]98` | ARTEX (generic) | FBI PSA source IP (proxy/VPN, may be reassigned) | medium | FBI-PSA-261205 |
| `185[.]90[.]164[.]4` | ARTEX (generic) | FBI PSA source IP (proxy/VPN, may be reassigned) | medium | FBI-PSA-261205 |
| `211[.]73[.]189[.]140` | ARTEX (generic) | FBI PSA source IP (proxy/VPN, may be reassigned) | medium | FBI-PSA-261205 |
| `45[.]172[.]90[.]130` | ARTEX (generic) | FBI PSA source IP (proxy/VPN, may be reassigned) | medium | FBI-PSA-261205 |
| `91[.]205[.]93[.]210` | ARTEX (generic) | FBI PSA source IP (proxy/VPN, may be reassigned) | medium | FBI-PSA-261205 |
| `149[.]255[.]35[.]138` | ARTEX (generic) | FBI PSA source IP (proxy/VPN, may be reassigned) | medium | FBI-PSA-261205 |
| `185[.]93[.]93[.]158` | ARTEX (generic) | FBI PSA source IP (proxy/VPN, may be reassigned) | medium | FBI-PSA-261205 |
| `211[.]75[.]35[.]49` | ARTEX (generic) | FBI PSA source IP (proxy/VPN, may be reassigned) | medium | FBI-PSA-261205 |
| `45[.]5[.]45[.]97` | ARTEX (generic) | FBI PSA source IP (proxy/VPN, may be reassigned) | medium | FBI-PSA-261205 |
| `91[.]234[.]162[.]115` | ARTEX (generic) | FBI PSA source IP (proxy/VPN, may be reassigned) | medium | FBI-PSA-261205 |
| `151[.]237[.]57[.]129` | ARTEX (generic) | FBI PSA source IP (proxy/VPN, may be reassigned) | medium | FBI-PSA-261205 |
| `187[.]103[.]56[.]47` | ARTEX (generic) | FBI PSA source IP (proxy/VPN, may be reassigned) | medium | FBI-PSA-261205 |
| `212[.]158[.]152[.]157` | ARTEX (generic) | FBI PSA source IP (proxy/VPN, may be reassigned) | medium | FBI-PSA-261205 |
| `45[.]71[.]45[.]246` | ARTEX (generic) | FBI PSA source IP (proxy/VPN, may be reassigned) | medium | FBI-PSA-261205 |
| `91[.]92[.]103[.]116` | ARTEX (generic) | FBI PSA source IP (proxy/VPN, may be reassigned) | medium | FBI-PSA-261205 |
| `167[.]250[.]91[.]129` | ARTEX (generic) | FBI PSA source IP (proxy/VPN, may be reassigned) | medium | FBI-PSA-261205 |
| `187[.]15[.]92[.]155` | ARTEX (generic) | FBI PSA source IP (proxy/VPN, may be reassigned) | medium | FBI-PSA-261205 |
| `212[.]158[.]152[.]61` | ARTEX (generic) | FBI PSA source IP (proxy/VPN, may be reassigned) | medium | FBI-PSA-261205 |
| `46[.]167[.]234[.]222` | ARTEX (generic) | FBI PSA source IP (proxy/VPN, may be reassigned) | medium | FBI-PSA-261205 |
| `93[.]183[.]128[.]31` | ARTEX (generic) | FBI PSA source IP (proxy/VPN, may be reassigned) | medium | FBI-PSA-261205 |
| `172[.]82[.]66[.]119` | ARTEX (generic) | FBI PSA source IP (proxy/VPN, may be reassigned) | medium | FBI-PSA-261205 |
| `187[.]15[.]95[.]47` | ARTEX (generic) | FBI PSA source IP (proxy/VPN, may be reassigned) | medium | FBI-PSA-261205 |
| `212[.]49[.]22[.]46` | ARTEX (generic) | FBI PSA source IP (proxy/VPN, may be reassigned) | medium | FBI-PSA-261205 |
| `46[.]175[.]172[.]34` | ARTEX (generic) | FBI PSA source IP (proxy/VPN, may be reassigned) | medium | FBI-PSA-261205 |
| `146[.]70[.]143[.]155` | ARTEX (generic) | FBI PSA source IP (proxy/VPN, may be reassigned) | medium | FBI-PSA-261205 |
| `176[.]121[.]7[.]75` | ARTEX (generic) | FBI PSA source IP (proxy/VPN, may be reassigned) | medium | FBI-PSA-261205 |
| `188[.]120[.]212[.]214` | ARTEX (generic) | FBI PSA source IP (proxy/VPN, may be reassigned) | medium | FBI-PSA-261205 |
| `212[.]81[.]208[.]106` | ARTEX (generic) | FBI PSA source IP (proxy/VPN, may be reassigned) | medium | FBI-PSA-261205 |
| `46[.]23[.]55[.]118` | ARTEX (generic) | FBI PSA source IP (proxy/VPN, may be reassigned) | medium | FBI-PSA-261205 |
| `89[.]40[.]206[.]70` | ARTEX (generic) | FBI PSA source IP (proxy/VPN, may be reassigned) | medium | FBI-PSA-261205 |
| `176[.]226[.]140[.]53` | ARTEX (generic) | FBI PSA source IP (proxy/VPN, may be reassigned) | medium | FBI-PSA-261205 |
| `188[.]130[.]130[.]111` | ARTEX (generic) | FBI PSA source IP (proxy/VPN, may be reassigned) | medium | FBI-PSA-261205 |
| `213[.]184[.]245[.]27` | ARTEX (generic) | FBI PSA source IP (proxy/VPN, may be reassigned) | medium | FBI-PSA-261205 |
| `46[.]23[.]55[.]171` | ARTEX (generic) | FBI PSA source IP (proxy/VPN, may be reassigned) | medium | FBI-PSA-261205 |
| `178[.]77[.]217[.]52` | ARTEX (generic) | FBI PSA source IP (proxy/VPN, may be reassigned) | medium | FBI-PSA-261205 |
| `176[.]62[.]228[.]82` | ARTEX (generic) | FBI PSA source IP (proxy/VPN, may be reassigned) | medium | FBI-PSA-261205 |
| `188[.]75[.]131[.]212` | ARTEX (generic) | FBI PSA source IP (proxy/VPN, may be reassigned) | medium | FBI-PSA-261205 |
| `213[.]191[.]117[.]153` | ARTEX (generic) | FBI PSA source IP (proxy/VPN, may be reassigned) | medium | FBI-PSA-261205 |
| `46[.]33[.]102[.]18` | ARTEX (generic) | FBI PSA source IP (proxy/VPN, may be reassigned) | medium | FBI-PSA-261205 |
| `181[.]188[.]202[.]22` | ARTEX (generic) | FBI PSA source IP (proxy/VPN, may be reassigned) | medium | FBI-PSA-261205 |
| `176[.]62[.]229[.]206` | ARTEX (generic) | FBI PSA source IP (proxy/VPN, may be reassigned) | medium | FBI-PSA-261205 |
| `188[.]75[.]152[.]58` | ARTEX (generic) | FBI PSA source IP (proxy/VPN, may be reassigned) | medium | FBI-PSA-261205 |
| `213[.]81[.]174[.]19` | ARTEX (generic) | FBI PSA source IP (proxy/VPN, may be reassigned) | medium | FBI-PSA-261205 |
| `49[.]238[.]57[.]250` | ARTEX (generic) | FBI PSA source IP (proxy/VPN, may be reassigned) | medium | FBI-PSA-261205 |
| `193[.]228[.]206[.]214` | ARTEX (generic) | FBI PSA source IP (proxy/VPN, may be reassigned) | medium | FBI-PSA-261205 |
| `177[.]129[.]204[.]54` | ARTEX (generic) | FBI PSA source IP (proxy/VPN, may be reassigned) | medium | FBI-PSA-261205 |
| `189[.]1[.]185[.]123` | ARTEX (generic) | FBI PSA source IP (proxy/VPN, may be reassigned) | medium | FBI-PSA-261205 |
| `216[.]183[.]125[.]200` | ARTEX (generic) | FBI PSA source IP (proxy/VPN, may be reassigned) | medium | FBI-PSA-261205 |
| `59[.]126[.]49[.]238` | ARTEX (generic) | FBI PSA source IP (proxy/VPN, may be reassigned) | medium | FBI-PSA-261205 |
| `193[.]86[.]97[.]133` | ARTEX (generic) | FBI PSA source IP (proxy/VPN, may be reassigned) | medium | FBI-PSA-261205 |
| `177[.]52[.]118[.]155` | ARTEX (generic) | FBI PSA source IP (proxy/VPN, may be reassigned) | medium | FBI-PSA-261205 |
| `190[.]47[.]106[.]10` | ARTEX (generic) | FBI PSA source IP (proxy/VPN, may be reassigned) | medium | FBI-PSA-261205 |
| `216[.]183[.]125[.]201` | ARTEX (generic) | FBI PSA source IP (proxy/VPN, may be reassigned) | medium | FBI-PSA-261205 |
| `60[.]249[.]180[.]219` | ARTEX (generic) | FBI PSA source IP (proxy/VPN, may be reassigned) | medium | FBI-PSA-261205 |
| `220[.]132[.]193[.]35` | ARTEX (generic) | FBI PSA source IP (proxy/VPN, may be reassigned) | medium | FBI-PSA-261205 |
| `178[.]72[.]246[.]229` | ARTEX (generic) | FBI PSA source IP (proxy/VPN, may be reassigned) | medium | FBI-PSA-261205 |
| `191[.]187[.]225[.]252` | ARTEX (generic) | FBI PSA source IP (proxy/VPN, may be reassigned) | medium | FBI-PSA-261205 |
| `220[.]117[.]140[.]186` | ARTEX (generic) | FBI PSA source IP (proxy/VPN, may be reassigned) | medium | FBI-PSA-261205 |
| `66[.]165[.]246[.]73` | ARTEX (generic) | FBI PSA source IP (proxy/VPN, may be reassigned) | medium | FBI-PSA-261205 |
| `220[.]133[.]207[.]128` | ARTEX (generic) | FBI PSA source IP (proxy/VPN, may be reassigned) | medium | FBI-PSA-261205 |
| `80[.]250[.]56[.]25` | ARTEX (generic) | FBI PSA source IP (proxy/VPN, may be reassigned) | medium | FBI-PSA-261205 |
| `80[.]253[.]237[.]154` | ARTEX (generic) | FBI PSA source IP (proxy/VPN, may be reassigned) | medium | FBI-PSA-261205 |
| `85[.]202[.]161[.]25` | Unattributed (financial campaign) | Primary ARTEX host | high | SOPHOS-CTU-202611 |
| `45[.]249[.]89[.]172` | Unattributed (financial campaign) | Second ARTEX host, AdaptixC2 listeners, malformed SSH banner :54444 | high | SOPHOS-CTU-202611 |
