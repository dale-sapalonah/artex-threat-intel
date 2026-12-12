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
| Persistence | T1098.001 Additional Cloud Credentials | Agent adds secrets or certs to OAuth apps | Microsoft 21 Oct | KQL `app-cred-then-role` |
| Privilege Escalation | T1098.003 Additional Cloud Roles | App assigns itself Global Administrator | Microsoft 21 Oct and 25 Nov | KQL `app-cred-then-role` |
| Defense Evasion | T1574.002 DLL Side-Loading | GameHook renamed `svchost.exe` loads `graphics-hook-filter64.dll` (BLOODALCHEMY) | CrowdStrike | Sigma `bloodalchemy_gamehook_sideload` |
| Defense Evasion | T1036.005 Masquerading: Match Legitimate Name | `svchost.exe` outside System32, AdaptixC2 as `msdtc.exe` | CrowdStrike, Sophos | Sigma `masquerade_svchost_msdtc` |
| Credential Access | T1528 Steal Application Access Token | Token theft through compromised OAuth apps | Microsoft 21 Oct | KQL `sp-multi-app-signin` |
| Credential Access | T1555.006 Cloud Secrets Management Stores | Bulk Key Vault secret reads | Microsoft 21 Oct | KQL `keyvault-bulk-read` |
| Credential Access | T1552.001 Unsecured Credentials: Credentials in Files | Commands reading three or more kinds of secret files (.env, web.config, credentials) | Microsoft 25 Nov | Sigma `secret_file_sweep` |
| Credential Access | T1110.003 Password Spraying | Up to 2,900 failed sign-ins a minute | Microsoft 25 Nov | SPL/KQL `password-spray-burst` |
| Credential Access | T1558.003 Kerberoasting | Defender alert "Possible Kerberoasting attack" | Microsoft 25 Nov | (use your existing Kerberoast detections) |
| Discovery | T1087.004 Cloud Account Discovery / T1580 Cloud Infrastructure Discovery | Graph reconnaissance, 27 AWS permission checks in 23 s, 8 s ARM `deployments/validate` sweep | Microsoft 21 Oct, GTIG | SPL `aws-permission-burst`, KQL `arm-validate-sweep` |
| Discovery | T1087.002 Domain Account Discovery | More than 110,000 AD objects enumerated | GTIG | (LDAP volume detections) |
| Lateral Movement | T1021 Remote Services | WISP, vshell and AdaptixC2 RATs, SMB toolkit | Microsoft 6 Nov, SentinelOne | IOC IPs, Suricata |
| Command and Control | T1572 Protocol Tunneling | Chisel, SoftEther | FBI FLASH, CrowdStrike | Sigma `tunnel_tools` |
| Command and Control | T1090 Proxy | Residential proxies, VPNs, Tor | FBI FLASH and PSA | IOC IPs (short-lived) |
| Command and Control | T1102 Web Service | Rotating `webhook.site` URLs (491 in one case) | GTIG, FBI FLASH | Sigma/Suricata `webhook_site_from_server` |
| Exfiltration | T1567 Exfiltration Over Web Service | Structured data over HTTPS to webhook.site | FBI FLASH | same |
| Impact | T1534 Internal Spearphishing (adjacent) | Email broadcast to more than 1,300 internal users | GTIG | (mail-flow volume detections) |
