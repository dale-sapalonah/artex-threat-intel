# MITRE ATT&CK mapping

_Techniques observed in ARTEX-driven intrusions, with the source that reports each. "Detect" points to content in this repo._

| Tactic | Technique | ARTEX behaviour | Source | Detect |
|---|---|---|---|---|
| Reconnaissance | T1595 Active Scanning (.002 Vulnerability Scanning, .003 Wordlist Scanning) | Machine-speed probing of 500+ paths and extensions, over 60 SSO route variants, nuclei/ffuf/nmap | Microsoft 21 Oct, GTIG | `hunting/*/web-burst-*`, Sigma `web_high_error_burst` |
| Reconnaissance | T1596.003 Search Open Technical Databases: Digital Certificates | Certificate Transparency subdomain enumeration | FBI PSA 261205 | n/a (pre-compromise) |
| Resource Development | T1588.002 Obtain Capabilities: Tool | ARTEX, forks and commercial "ARTEX PRO" | FBI FLASH | YARA `ARTEX_Go_Binary` |
| Initial Access | T1190 Exploit Public-Facing Application | Upload flaws, SSRF, SQL injection, MySQL `general_log` webshell, Weaver OA | GTIG, Microsoft 6 Nov, FBI FLASH | Sigma `webserver_spawns_shell`, `mysql_general_log_webshell` |
| Initial Access | T1078.004 Valid Accounts: Cloud Accounts | Password spray against Microsoft 365, leaked GitHub/OAuth secrets | Microsoft 21 Oct and 25 Nov | KQL `entra-spray-from-ioc`, SPL `password-spray-burst` |
| Initial Access | T1195 Supply Chain Compromise / T1199 Trusted Relationship | ConnectWise Cloud Backup app used to pivot into downstream tenants | Microsoft 21 Oct | KQL `sp-multi-app-signin` |
| Execution | T1059.001 / .003 / .004 PowerShell, Windows cmd, Unix shell | `sqlservr.exe` → cmd as SYSTEM, `powershell -NoProfile -EncodedCommand`, `/app/artex` → `sh -c` | Huntress, SentinelOne | Sigma `sqlservr_spawns_shell`, `artex_marker_commands` |
| Execution | T1053 Scheduled Task/Job (SQL Agent) | Failed SQL Agent jobs named `zz201_*` (Event ID 208) | Huntress | SPL/KQL `sql-agent-zz-jobs` |
| Persistence | T1505.003 Server Software Component: Web Shell | `cl1217.jsp`, `f1219a.jsp`, `z1219.jsp`, `/tmp/zz*.jsp`, `artex-probe-*` uploads | GTIG, Huntress | Sigma `artex_webshell_names`, YARA `ARTEX_JSP_Probe_Webshell` |
| Persistence | T1136 Create Account | `ArtexProbe` accounts with plaintext passwords; accounts created within seconds | GTIG, FBI PSA | KQL/SPL `artexprobe-accounts` |
| Initial Access | T1195.002 Compromise Software Supply Chain | Breached vendor update host pushed payloads through the DEUTZ SerDia updater (AOF potentially ARTEX-derived) | Microsoft 14 Dec | Sigma `deutz_updater_zz9911_supply_chain`, KQL K38, SPL H29, S1 S18 |
| Persistence | T1547.001 Registry Run Keys / Startup Folder | `zz9911*.vbs`, `zz9911.exe`, `zz9911.lnk` in the all-users Startup folder; `zz9911gpo.vbs` in the GPO Startup scripts folder | Microsoft 14 Dec | Sigma `deutz_updater_zz9911_supply_chain`, KQL K38 |
| Credential Access | T1555.003 / T1555.004 Credentials from Web Browsers / Windows Credential Manager | VBScript, PowerShell and `zzd32/zzd64.dll` DPAPI key recovery, Credential Manager and browser stores | Microsoft 14 Dec | KQL K38, YARA `ARTEX_AOF_DEUTZ_Updater_zz9911_Scripts` |
| Exfiltration | T1048.002 Exfiltration Over Asymmetric Encrypted Non-C2 Protocol | Text and Base64 file chunks POSTed to `/zz9911b/c.php` | Microsoft 14 Dec | Suricata 9926027, KQL K38 |
| Discovery | T1087 / T1110 Account Discovery, Brute Force | Canary login as a nonexistent `zz...` user, then `admin` one second later; OAuth authorize requests with unregistered redirect URIs across many client IDs | Unit 42 30 Oct | KQL K39, SPL H30 |
| Persistence | T1543.002 Systemd Service / T1036.005 Masquerading | ZQAgent runs with dbus-daemon-like arguments but `--noform` | CISA Sigma 261455 | Sigma `zqagent_dbus_noform_masquerade` |
| Persistence | T1098.001 Additional Cloud Credentials | Agent adds secrets or certs to OAuth apps | Microsoft 21 Oct | KQL `app-cred-then-role` |
| Privilege Escalation | T1098.003 Additional Cloud Roles | App assigns itself Global Administrator | Microsoft 21 Oct and 25 Nov | KQL `app-cred-then-role` |
| Defense Evasion | T1574.002 DLL Side-Loading | GameHook renamed `svchost.exe` loads `graphics-hook-filter64.dll` (BLOODALCHEMY) | CrowdStrike | Sigma `bloodalchemy_gamehook_sideload` |
| Defense Evasion | T1036.005 Masquerading: Match Legitimate Name | `svchost.exe` outside System32, AdaptixC2 as `msdtc.exe` | CrowdStrike, Sophos | Sigma `masquerade_svchost_msdtc` |
| Credential Access | T1528 Steal Application Access Token | Token theft through compromised OAuth apps | Microsoft 21 Oct | KQL `sp-multi-app-signin` |
| Credential Access | T1555.006 Cloud Secrets Management Stores | Bulk Key Vault secret reads | Microsoft 21 Oct | KQL `keyvault-bulk-read` |
| Credential Access | T1552.001 Unsecured Credentials: Credentials in Files | Commands reading three or more kinds of secret files (.env, web.config, credentials) | Microsoft 25 Nov | Sigma `secret_file_sweep` |
| Credential Access | T1110.003 Password Spraying | Up to 2,900 failed sign-ins a minute | Microsoft 25 Nov | SPL/KQL `password-spray-burst` |
| Credential Access | T1558.003 Kerberoasting | Defender alert "Possible Kerberoasting attack" | Microsoft 25 Nov, Unit 42 21 Dec (AOF guide) | KQL K48, SPL H36 |
| Discovery | T1135 / T1069 / T1087 Share, Group and Account Discovery | More than 30 file-share destinations in five minutes, or the `srvsvc`, `lsarpc` and `samr` pipes hit from one source in under a minute. Detection guidance for agentic frameworks in general | Unit 42 21 Dec (AOF guide) | KQL K49, SPL H37 |
| Discovery | T1087.004 Cloud Account Discovery / T1580 Cloud Infrastructure Discovery | Graph reconnaissance, 27 AWS permission checks in 23 s, 8 s ARM `deployments/validate` sweep | Microsoft 21 Oct, GTIG | SPL `aws-permission-burst`, KQL `arm-validate-sweep` |
| Discovery | T1087.002 Domain Account Discovery | More than 110,000 AD objects enumerated | GTIG | (LDAP volume detections) |
| Lateral Movement | T1021 Remote Services | WISP, vshell and AdaptixC2 RATs, SMB toolkit | Microsoft 6 Nov, SentinelOne | IOC IPs, Suricata |
| Command and Control | T1572 Protocol Tunneling | Chisel, SoftEther | FBI FLASH, CrowdStrike | Sigma `tunnel_tools` |
| Command and Control | T1090 Proxy | Residential proxies, VPNs, Tor | FBI FLASH and PSA | IOC IPs (short-lived) |
| Command and Control | T1102 Web Service | Rotating `webhook.site` URLs (491 in one case) | GTIG, FBI FLASH | Sigma/Suricata `webhook_site_from_server` |
| Exfiltration | T1567 Exfiltration Over Web Service | Structured data over HTTPS to webhook.site | FBI FLASH | same |
| Impact | T1534 Internal Spearphishing (adjacent) | Email broadcast to more than 1,300 internal users | GTIG | (mail-flow volume detections) |
| Initial Access | T1566.002 Phishing: Spearphishing Link / T1528 Steal Application Access Token | Phishing page abusing the Microsoft 365 device code flow | CrowdStrike 10 Dec | Sigma `entra_device_code_signin`, KQL K26 |
| Initial Access | T1190 Exploit Public-Facing Application | Blind XXE through an Oracle WebLogic upload function (server sent hostname and machine ID) | CrowdStrike 10 Dec | (WAF/WebLogic logs; no rule here) |
| Persistence | T1505.003 Server Software Component: Web Shell | Inconspicuous web shell names and drop locations on EDR-covered hosts; AntSword attempts | CrowdStrike 10 Dec | upstream SigmaHQ webshell rules |
| Defense Evasion | T1574.002 DLL Side-Loading | `acrobat_compat.dll` with renamed Nitro Pro; `jcef_helper.exe` loading `libcef.dll` (Cobalt Strike) | CrowdStrike 10 Dec | Sigma `vapor_panda_sideload_loaders`, KQL K28 |
| Defense Evasion | T1036.005 Masquerading: Match Legitimate Name | Pressgang runs as `systemd --user`; Graphode run by `edge.exe` | CrowdStrike 10 Dec | Sigma `vapor_panda_pressgang_systemd_masquerade`, KQL K28 |
| Discovery | T1518.001 Security Software Discovery | Checked every Windows host for the Falcon sensor through the victim's cloud management system | CrowdStrike 10 Dec | KQL K29, S1 S14 |
| Credential Access | T1606.002 Forge Web Credentials: SAML Tokens / T1552.001 Credentials in Files | Signed SAML responses harvested from verbose SSO debug logs | CrowdStrike 10 Dec | (disable IdP SAML debug logging) |
| Credential Access | T1558.001 Golden Ticket | Golden ticket forged from the `krbtgt` hash | CrowdStrike 10 Dec | (use your existing golden ticket detections) |
| Credential Access | T1110.003 Password Spraying | 11-minute spray locked 129 of 135 accounts; more than 3 million attempts in one task | CrowdStrike 10 Dec | KQL K25, SPL H20 |
| Command and Control | T1102.002 Web Service: Bidirectional Communication | Graphode uses OneDrive and the Graph API for C2 | CrowdStrike 10 Dec | Sigma `vapor_panda_graphode_edge_exe`, KQL K27, SPL H21 |
| Command and Control | T1090.002 External Proxy | Since November, several VPNs and proxies sit between agent servers and targets. Agent servers and proxies share Interactsh and wildcard DNS such as `sslip.io` | JPCERT/CC 14 Dec | KQL K47, SPL H35, S1 S21 |
| Command and Control | T1071.001 Web Protocols | Pressgang mimics WordPress URIs in C2 requests | CrowdStrike 10 Dec | (no public URIs yet) |
| Command and Control | T1572 Protocol Tunneling | Reverse SSH tunnel to adversary infrastructure to reach a likely DC | CrowdStrike 10 Dec | Sigma `tunnel_tools` (partial) |
| Persistence | T1556.006 Modify Authentication Process: Multi-Factor Authentication / T1098.005 Device Registration | New Authenticator app about 3 min after first sign-in, then a registered device | Arctic Wolf 3 Dec | KQL K41 |
| Collection | T1213.002 Data from Information Repositories: SharePoint | 1,000+ SharePoint searches in under an hour for secrets and payment terms, then file downloads | Arctic Wolf 3 Dec | KQL K40 |
| Persistence | T1505.003 Server Software Component: Web Shell | `artex_p2.aspx`, `artex_sh.aspx`, `artex_t.aspx` on IIS | Arctic Wolf 2 Dec | Sigma `artex_prefixed_aspx_and_b64_output`, KQL K42, S1 S19 |
| Persistence | T1505.003 Server Software Component: Web Shell | Kaiyang fork: UA `Mozilla/5.0 (KAIYANG)` on web shell commands, `echo kaiyang_probe_<16 hex>` checks (source code, no reported use in an attack) | Kaiyang source | Sigma `artex_user_agent`, `artex_marker_commands`, Suricata 9926056 |
| Collection | T1074.001 Local Data Staging | Command output written to `%TEMP%\artex_*.b64` | Arctic Wolf 2 Dec | Sigma `artex_prefixed_aspx_and_b64_output`, KQL K42 |
| Reconnaissance | T1595 Active Scanning | Made-up per-task user agents such as `PterodactylScan/2.0` and `c211-sweep` | Arctic Wolf 2 Dec | Sigma `artex_task_specific_user_agents`, Suricata 9926029, SPL H32 |
| Reconnaissance | T1595.002 Vulnerability Scanning | Built-in GraphQL and OAuth/OIDC checks that send `zqkvxwjqpzk` and `redirect-check.invalid` | ARTEX v0.7.3 source | Sigma `artex_builtin_probe_strings`, Suricata 9926049 and 9926050, KQL K53, SPL H40 |
| Initial Access | T1190 Exploit Public-Facing Application | Blind SSRF, XXE and code execution confirmed through ARTEX's own DNS and HTTP callback listener | ARTEX v0.7.3 source | Sigma `artex_oob_dns_callback`, Suricata 9926047 and 9926048, KQL K52, SPL H40, S1 S23 |
| Resource Development | T1584.004 Compromise Infrastructure: Server | Other people's exposed LLM servers added to the operator's model pool | Unit 42 21 Dec | SPL H31, Suricata 9926030 |
| Initial Access | T1190 Exploit Public-Facing Application | NemesIIS (CVE-2026-142748) in classic ASP.NET under IIS; first ARTEX command ~1 s after `vbc.exe` compile | Microsoft 11 Dec | KQL K32, SPL H24, S1 S15 |
| Execution | T1059.003 Windows Command Shell | `cmd /c echo artex-7421` marker (framework name plus intent number) | Microsoft 11 Dec | Sigma `artex_marker_commands`, KQL K32 |
| Credential Access | T1552.001 Credentials in Files / T1552.004 Private Keys | `machineKey`, Vault references, tokens and connection strings searched from the IIS worker | Microsoft 11 Dec | KQL K33, SPL H24, S1 S15 |
| Privilege Escalation | T1134 Access Token Manipulation | PrintSpoofer and GodPotato fetched after NemesIIS entry | Microsoft 11 Dec | KQL K33 |
| Persistence | T1505.003 Server Software Component: Web Shell | `srv.exe` writing `sh.aspx` under an Office Web Apps web root | Microsoft 11 Dec | upstream SigmaHQ `file_event_win_webshell_creation_detect`; Sigma `iis_w3wp_creates_aspx` if w3wp.exe writes it |
| Lateral Movement | T1021.002 SMB/Windows Admin Shares | IPC$, NETLOGON and SYSVOL access from a web server | Microsoft 11 Dec | KQL K33 |
| Initial Access | T1566.004 Phishing: Spearphishing Voice / T1566.002 Spearphishing Link | Com-affiliated clusters like CL-CRI-1331 usually get in by vishing and phish kits that copy the victim's login portal, then ARTEX enumerates with `api-recon` | Unit 42 15 Dec | KQL K35, SPL H26 (throwaway `artex<n>@` addresses); Sigma `artex_user_agent` (`spa-api-recon`) |
| Initial Access | T1078.004 Valid Accounts: Cloud Accounts / T1552.005 Cloud Instance Metadata API | Exposed long-lived IAM keys (nearly half of AWS CIRT events) and instance credentials taken from IMDSv1 (about a third) | AWS 18 Dec | KQL K36, SPL H27, GuardDuty `InstanceCredentialExfiltration` |
| Persistence | T1136.003 Create Account: Cloud Account / T1098 Account Manipulation | New IAM users and roles named `artex*`/`artx*` (e.g. `artx864-durable-admin`) and policy changes | AWS 18 Dec | Sigma `aws_cloudtrail_artex_names`, KQL K36, SPL H27 |
| Defense Evasion | T1562.008 Impair Defenses: Disable or Modify Cloud Logs | Logging tampering after access | AWS 18 Dec | GuardDuty `Stealth:IAMUser/CloudTrailLoggingDisabled` |
| Persistence | T1543 / T1053 Create or Modify System Process / Scheduled Task | Six restart mechanisms for tools set up in under two minutes | Sophos MDR (Dec) | (service and task creation bursts; KQL K37 for file names) |
| Execution | T1059 Command and Scripting Interpreter | `i<intentID>[variant]_<purpose>.<ext>` tooling files and `ARTX123`/`MARKER123` markers | Sophos X-Ops | Sigma `artex_marker_commands`, KQL K37, SPL H28, S1 S17 |
| Privilege Escalation | T1649 Steal or Forge Authentication Certificates / T1003.006 DCSync | Certificate issued in a DC's name after a 6 s hostname swap, then `krbtgt` replication (lab) | Sophos X-Ops lab | KQL K18, K22, upstream SigmaHQ DCSync rules |
| Initial Access | T1078.001 Valid Accounts: Default Accounts | Internet-facing test Grafana with its default admin password | Chainstack (via Wiz) | (hardening: no default credentials) |
| Persistence | T1053.003 Cron / T1543.002 Systemd Service | `/etc/cron.d/artx-ngx` runs a chisel tunnel; `artx-guard.timer` calls `/artx-beacon` | Chainstack (via Wiz) | Sigma `artx_linux_node_persistence`, KQL K50, SPL H38, S1 S22, Suricata 9926042 |
| Persistence | T1136 Create Account / T1610 Deploy Container | Kubernetes service account `artx-sa` with a long-lived token; `artx-*` pods for database queries and relaying | Chainstack (via Wiz) | Sigma `artx_kubernetes_attacker_objects`, KQL K51 |
| Collection | T1185 Browser Session Hijacking (script injection) | ConfigMaps `artex-i<number>-*` mounted over a web app's JavaScript to load a second script | Chainstack (via Wiz) | Sigma `artx_kubernetes_attacker_objects`, Suricata 9926043 |
| Persistence | T1053.005 Scheduled Task | `WinWatchdog` runs `C:\ProgramData\winsvc.exe` (FleetAgent V8) every five minutes, about four minutes after an ARTEX panel first connected | eSentire 10 Dec | Sigma `fleetagent_winwatchdog_persistence`, KQL K43, SPL H33, S1 S20 |
| Defense Evasion | T1562.001 Disable or Modify Tools | `avkiller_2d.zip`, a tool that stops security products, downloaded a minute before FleetAgent V8 | Check Point 16 Dec | KQL K43, SPL H33, S1 S20 |
| Persistence | T1547.001 Registry Run Keys / Startup Folder | `WinComponent.lnk` in the Startup folder and Run keys, next to three scheduled tasks | Check Point 16 Dec | KQL K43, SPL H33, S1 S20 |
| Execution | T1648 Serverless Execution | Worker scripts named `artex-*` created in a customer's Cloudflare account with a stolen CI/CD token | Cloudflare 13 Nov | SPL H39 |
| Command and Control | T1572 Protocol Tunneling | KESTREL fork drops a chisel client in `/tmp/.kestrel-<8 hex>/` (source code, not seen in an attack) | KESTREL source | Sigma `kestrel_fork_victim_files` |
| Defense Evasion | T1574.002 DLL Side-Loading | Genuine `zoom.exe` loads a malicious `WINMM.dll` from `C:\Windows\Temp` | eSentire 10 Dec | Sigma `zoom_winmm_sideload_from_temp`, KQL K43 |
| Command and Control | T1105 Ingress Tool Transfer | Hidden encoded PowerShell fetches the kit from a `nip.io` hostname on 443 | eSentire 10 Dec | Suricata 9926036, KQL K43 |
| Privilege Escalation | T1098.003 Additional Cloud Roles | Vendor service principal adds itself to Global Administrator | Huntress 16 Oct | KQL K44 |
| Initial Access | T1199 Trusted Relationship / T1078.004 Valid Accounts: Cloud Accounts | Client secrets customers stored in Ivanti ITSM used for app-only sign-in to their Entra tenants (AOF, not named as ARTEX) | Microsoft 22 Dec | KQL K45, K03, SPL H34 |
| Persistence | T1098.001 Additional Cloud Credentials | An app adds secrets (expiring December 2028) and certificates (January 2027) to other apps | Microsoft 22 Dec | KQL K46, K04 |
| Credential Access | T1552.008 Unsecured Credentials: Chat Messages | App-only Graph `$search` of mailboxes for `password`, `secret`, `connection string` and similar | Microsoft 22 Dec | KQL K46 |
| Collection | T1114.002 Remote Email Collection / T1119 Automated Collection | Selected messages fetched by ID through Graph | Microsoft 22 Dec | KQL K46 |

## MITRE's own ARTEX entry (S9069)

MITRE added ARTEX to ATT&CK on 22 December 2026 as [software S9069](https://attack.mitre.org/software/S9069/) (type: tool, version 1.0), with 84 technique links. It is built from reports this repo already uses (FBI FLASH, Microsoft 21 Oct and 25 Nov, CrowdStrike 29 Oct and 10 Dec, Unit 42 11 Nov, Elastic 13 Nov, Censys 5 Nov), so it is not independent confirmation. It names no groups or campaigns. Use the ID to tag cases and to load ARTEX as a layer in ATT&CK Navigator.

The techniques below are in S9069 but not in the table above.

| Tactic area | Techniques in S9069 | What MITRE describes | Detect |
|---|---|---|---|
| Lateral movement | T1021.001 RDP, T1021.004 SSH, T1021.006 WinRM, T1550.002 Pass the Hash, T1550.003 Pass the Ticket | Reused or captured credentials, then attempts on domain controllers | (existing lateral movement detections; look for several methods from one source in minutes) |
| Credential access | T1003.008 /etc/shadow, T1110.001 Password Guessing, T1110.002 Password Cracking, T1212 Exploitation for Credential Access, T1557 Adversary-in-the-Middle | SQL injection to dump database credentials; Hydra, John the Ripper and hashcat added by operators; mitmproxy to inspect traffic | SPL/KQL `password-spray-burst` for guessing |
| Cloud and identity | T1059.009 Cloud API, T1651 Cloud Administration Command, T1526 Cloud Service Discovery, T1069.003 Cloud Groups, T1671 Cloud Application Integration, T1550.001 Application Access Token | Commands through Kudu, Graph API enumeration, credentials added to applications to stay in | KQL K04, K17 |
| Persistence and privilege | T1098.004 SSH Authorized Keys, T1078.003 Local Accounts, T1543.005 Container Service | SSH key pairs created; root gained in a production container environment | (file and container audit logs) |
| Discovery | T1049 Network Connections, T1057 Process Discovery, T1083 File and Directory Discovery | `netcat`, `tasklist` and folder listing, partly to find hosts without EDR | KQL K29, S1 S14 |
| Collection and exfiltration | T1213.003 Code Repositories, T1213.006 Databases, T1530 Data from Cloud Storage, T1567.004 Exfiltration Over Webhook | Mass reads from cloud storage, database extraction, rotating webhook URLs | Sigma/Suricata `webhook_site_from_server` |
| Command and control | T1008 Fallback Channels, T1090.003 Multi-hop Proxy, T1571 Non-Standard Port | Rotating webhook.site URLs, Tor and SOCKS chains, console on 8787 and 8790 | IOC IPs (short-lived) |
| Execution | T1059.006 Python, T1059.007 JavaScript | Scripts written at run time | (web or DB server process starting Python) |
| Before the intrusion | T1586.003, T1587, T1588.007, T1590.004, T1593, T1593.003, T1594, T1595.001, T1596.002, T1596.005, T1683.001, T1683.002 | Reconnaissance, tooling and use of commercial LLMs | n/a (mostly outside your logs) |
| Command and control (forks only) | T1071.001 Web Protocols, T1573.001 Symmetric Cryptography | Not from MITRE: implants built into NeuroArtex, Pojun and Artex Strike, read in their source code. No reported use in an attack | Sigma `artex_fork_builtin_implant`, KQL K54, SPL H41, S1 S24, Suricata 9926052 to 9926054 |

_ATT&CK content: © 2026 The MITRE Corporation. This work is reproduced and distributed with the permission of The MITRE Corporation._
