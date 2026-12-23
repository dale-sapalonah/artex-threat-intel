# Tested, free detection content you can use against ARTEX

This page collects **free detection content that someone has already tested**, mapped to the ARTEX behaviours in [How to detect ARTEX](../intel/how-to-detect-artex.md). It covers vendor and open-source rule sets: Splunk, SigmaHQ, Elastic, Microsoft and community labs.

> **Remember the framing.** ARTEX automates well-known tools, so most of this content was never written "for ARTEX". It detects what ARTEX drives: web shells, sprays, curl, NTDS dumps, AD CS abuse and cloud discovery bursts. The ARTEX-specific signal is **tempo**: many of these firing on one host or identity within minutes. Correlate them. Don't triage them one at a time.

## What "tested" means here

| Level | Meaning | Where |
|---|---|---|
| **A. Tested against ARTEX** | A tier-2 vendor ran ARTEX (or traffic shaped like it) in a lab and reported this detection firing | Splunk (Rod Soto, 10 Dec 2026), Microsoft Sentinel community queries checked against the ARTEX source (see below) |
| **B. Unit-tested** | The rule ships with a replayable attack dataset and passes CI upstream | Splunk `security_content` production detections (each has an `attack_data` test) |
| **C. Regression-tested** | SigmaHQ runs the rule against its regression dataset | SigmaHQ rules marked "regression" below |
| **D. Production / community-reviewed** | Released by the vendor or merged upstream after review, with no public test data | Elastic production rules, other SigmaHQ `test` rules |
| **E. Community lab result** | An individual ran ARTEX and published results. **Tier 4: leads only** | silexi, jsik22, ja1sh (see [community/](../community/README.md)) |

**None of this replaces testing in your own environment.** Field names, log sources and baselines differ. Run each rule in alert-only mode for a week before you page anyone on it.

## A. Tested against ARTEX

### Splunk Threat Research (10 Dec 2026)
[Using Splunk to Monitor and Defend Against Autonomous Offensive Frameworks](https://www.splunk.com/en_us/blog/artificial-intelligence/using-splunk-to-monitor-and-defend-against-autonomous-offensive-frameworks.html) by Rod Soto. Splunk ran ARTEX and another agentic framework in a lab. Two existing ESCU detections fired:

| Detection | ARTEX behaviour |
|---|---|
| [Internal Vertical Port Scan](https://research.splunk.com/network/40d2dc41-9bbf-421a-a34b-8611271a6770/) | Recon fan-out at machine speed |
| [Windows Multiple Users Remotely Failed To Authenticate From Host](https://research.splunk.com/endpoint/80f9d53e-9ca1-11eb-b0d6-acde48001122/) | Credential spray from one host |

The post also describes runtime hunts built from that lab (failed logon bursts, NGINX path enumeration, Linux SSH spray, sustained Windows credential guessing, correlated Linux recon). It also lists other FBI-mapped candidate detections, but Splunk does not claim those matched lab telemetry. Our hunts H01–H16 cover the same behaviours.

### Microsoft Sentinel community hunting queries (imported, MIT)
Six hunting queries from [Azure/Azure-Sentinel](https://github.com/Azure/Azure-Sentinel/tree/master/Hunting%20Queries) (MIT licence). They are copied unchanged into [`hunting/kql/upstream-microsoft-sentinel/`](../hunting/kql/upstream-microsoft-sentinel/). They are **Community** support tier in Sentinel, not Microsoft-authored detections.

| File | Author | What it finds |
|---|---|---|
| `ARTEXAgentFrameworkOnHost.yaml` | Anton Guzhevskiy | ARTEX runtime on a host. We checked its strings against the ARTEX source @7faef393: the `artex-pace` proxy credential (`egress/pace.go`), the `artex-exec-` temp dir (`server/execpriv_unix.go`) and the api-recon skill scripts all exist |
| `AgenticOffensiveFrameworkToolBurst.yaml` | Syed Ishrar Ali | Many distinct offensive tools started on one host in a short window. This is the tempo signal |
| `PasswordSprayAtFixedRhythm.yaml` | Anton Guzhevskiy | Spray with machine-regular spacing |
| `ServicePrincipalTokensForManyResources.yaml` | Anton Guzhevskiy | One service principal requesting tokens for many resources quickly |
| `AIModelApiTrafficFromServers.yaml` | Anton Guzhevskiy | Servers that shouldn't call LLM APIs doing so (planner traffic) |
| `McpServerSpawnsCredentialAccessOrDownload.yaml` | Syed Ishrar Ali | An MCP server process spawning credential access or downloads |

### Microsoft Threat Intelligence advanced hunting (5 Nov 2026)
[Threat actors use agentic AI tooling to find and abuse exposed secrets](https://www.microsoft.com/en-us/security/blog/2026/11/05/threat-actors-use-agentic-ai-tooling-to-find-and-abuse-exposed-secrets/) has five Defender XDR KQL hunts. They cover service principal sign-ins, Graph API requests, CloudAppEvents, CloudAuditEvents control-plane operations and storage exfiltration from the campaign IPs. They're linked, not copied (Microsoft blog terms). The post's four IPs were already in `iocs.csv` from SentinelOne and now cite Microsoft as a second source. Watch the sign-in errors **AADSTS7000215** (invalid secret) and **AADSTS7000222** (expired secret) from unknown IPs: they show someone holding a leaked app credential.

## B. Splunk security_content: unit-tested production detections

Apache-2.0, pinned to commit `619baa8673`. Every row is `status: production` and ships an `attack_data` dataset that Splunk replays in CI. Install them through ESCU or copy the SPL. Only behaviours ARTEX drives are listed.

| ARTEX behaviour | Detection | Status | Test dataset |
|---|---|---|---|
| Web/DB server spawns shell | [Windows Shell or Script Execution From IIS Directory](https://github.com/splunk/security_content/blob/619baa8673/detections/endpoint/windows_shell_or_script_execution_from_iis_directory.yml) | production | yes: `attack_techniques/T1190/snapattack/snapattack.log` |
| Web/DB server spawns shell | [Windows Sqlservr Spawning Shell](https://github.com/splunk/security_content/blob/619baa8673/detections/endpoint/windows_sqlservr_spawning_shell.yml) | production | yes: `attack_techniques/T1505.001/simulation/sqlservr-windows_sysmon.log` |
| Web/DB server spawns shell | [Windows SQL Server xp_cmdshell Config Change](https://github.com/splunk/security_content/blob/619baa8673/detections/endpoint/windows_sql_server_xp_cmdshell_config_change.yml) | production | yes: `attack_techniques/T1505.001/simulation/windows-application.log` |
| Identity fan-out / spray | [Detect Password Spray Attempts](https://github.com/splunk/security_content/blob/619baa8673/detections/application/detect_password_spray_attempts.yml) | production | yes: `attack_techniques/T1110.003/purplesharp_invalid_users_kerberos_xml/windows-security.log` |
| Identity fan-out / spray | [Azure AD Multiple Users Failing To Authenticate From Ip](https://github.com/splunk/security_content/blob/619baa8673/detections/cloud/azure_ad_multiple_users_failing_to_authenticate_from_ip.yml) | production | yes: `attack_techniques/T1110.003/password_spraying_azuread/azuread_signin.log` |
| Identity fan-out / spray | [O365 Multiple Users Failing To Authenticate From Ip](https://github.com/splunk/security_content/blob/619baa8673/detections/cloud/o365_multiple_users_failing_to_authenticate_from_ip.yml) | production | yes: `attack_techniques/T1110.003/o365_multiple_users_from_ip/o365_multiple_users_from_ip.log` |
| Identity fan-out / spray | [AWS Multiple Users Failing To Authenticate From Ip](https://github.com/splunk/security_content/blob/619baa8673/detections/cloud/aws_multiple_users_failing_to_authenticate_from_ip.yml) | production | yes: `attack_techniques/T1110.003/aws_mulitple_failed_console_login/aws_cloudtrail.json` |
| Credential then role | [Azure AD Service Principal New Client Credentials](https://github.com/splunk/security_content/blob/619baa8673/detections/cloud/azure_ad_service_principal_new_client_credentials.yml) | production | yes: `attack_techniques/T1098.001/azure_ad_service_principal_credentials/azure-audit.log` |
| Credential then role | [Azure AD Global Administrator Role Assigned](https://github.com/splunk/security_content/blob/619baa8673/detections/cloud/azure_ad_global_administrator_role_assigned.yml) | production | yes: `attack_techniques/T1098.003/azure_ad_assign_global_administrator/azure-audit.log` |
| Credential then role | [Azure AD Privileged Role Assigned to Service Principal](https://github.com/splunk/security_content/blob/619baa8673/detections/cloud/azure_ad_privileged_role_assigned_to_service_principal.yml) | production | yes: `attack_techniques/T1098.003/azure_ad_privileged_role_serviceprincipal/azure-audit.log` |
| Credential then role | [O365 Service Principal New Client Credentials](https://github.com/splunk/security_content/blob/619baa8673/detections/cloud/o365_service_principal_new_client_credentials.yml) | production | yes: `attack_techniques/T1098.001/o365_service_principal_credentials/o365_service_principal_credentials.log` |
| Cloud discovery burst | [AWS Identity Verification Followed by IAM Discovery](https://github.com/splunk/security_content/blob/619baa8673/detections/cloud/aws_identity_verification_followed_by_iam_discovery.yml) | production | yes: `attack_techniques/T1087.004/aws_iam_discovery_sequence/aws_iam_discovery_sequence.json` |
| Cloud discovery burst | [AWS IAM AccessDenied Discovery Events](https://github.com/splunk/security_content/blob/619baa8673/detections/cloud/aws_iam_accessdenied_discovery_events.yml) | production | yes: `attack_techniques/T1580/aws_iam_accessdenied_discovery_events/aws_iam_accessdenied_discovery_events.json` |
| Cloud discovery burst | [AWS Excessive Security Scanning](https://github.com/splunk/security_content/blob/619baa8673/detections/cloud/aws_excessive_security_scanning.yml) | production | yes: `attack_techniques/T1526/aws_security_scanner/aws_security_scanner.json` |
| Domain takeover (Mizan Chain path) | [Ntdsutil Export NTDS](https://github.com/splunk/security_content/blob/619baa8673/detections/endpoint/ntdsutil_export_ntds.yml) | production | yes: `attack_techniques/T1003.003/atomic_red_team/windows-sysmon.log` |
| Domain takeover (Mizan Chain path) | [SecretDumps Offline NTDS Dumping Tool](https://github.com/splunk/security_content/blob/619baa8673/detections/endpoint/secretdumps_offline_ntds_dumping_tool.yml) | production | yes: `honeypots/casper/datasets1/windows-sysmon.log` |
| Domain takeover (Mizan Chain path) | [Windows Steal Authentication Certificates - ESC1 Abuse](https://github.com/splunk/security_content/blob/619baa8673/detections/endpoint/windows_steal_authentication_certificates___esc1_abuse.yml) | production | yes: `attack_techniques/T1649/certify_abuse/certify_esc1_abuse_winsecurity.log` |
| Domain takeover (Mizan Chain path) | [Windows Steal Authentication Certificates - ESC1 Authentication](https://github.com/splunk/security_content/blob/619baa8673/detections/endpoint/windows_steal_authentication_certificates___esc1_authentication.yml) | production | yes: `attack_techniques/T1649/certify_abuse/certify_esc1_abuse_winsecurity.log` |
| Domain takeover (Mizan Chain path) | [Kerberoasting spn request with RC4 encryption](https://github.com/splunk/security_content/blob/619baa8673/detections/endpoint/kerberoasting_spn_request_with_rc4_encryption.yml) | production | yes: `attack_techniques/T1558.003/kerberoasting_spn_request_with_rc4_encryption/windows-xml.log` |
| Tunnels and downloads | [Windows SoftEther VPN Masquerading as Legitimate Binary](https://github.com/splunk/security_content/blob/619baa8673/detections/endpoint/windows_softether_vpn_masquerading_as_legitimate_binary.yml) | production | yes: `attack_techniques/T1036/snapattack/snapattack.log` |
| Tunnels and downloads | [Linux Ingress Tool Transfer with Curl](https://github.com/splunk/security_content/blob/619baa8673/detections/endpoint/linux_ingress_tool_transfer_with_curl.yml) | production | yes: `attack_techniques/T1105/atomic_red_team/curl-linux-sysmon.log` |
| Tunnels and downloads | [Windows Curl Download to Suspicious Path](https://github.com/splunk/security_content/blob/619baa8673/detections/endpoint/windows_curl_download_to_suspicious_path.yml) | production | yes: `attack_techniques/T1105/atomic_red_team/windows-sysmon_curl.log` |
| Tunnels and downloads | [Windows Curl Upload to Remote Destination](https://github.com/splunk/security_content/blob/619baa8673/detections/endpoint/windows_curl_upload_to_remote_destination.yml) | production | yes: `attack_techniques/T1105/atomic_red_team/windows-sysmon_curl_upload.log` |

## C/D. SigmaHQ rules (imported, DRL 1.1)

25 rules copied unchanged from [SigmaHQ/sigma](https://github.com/SigmaHQ/sigma) @ `97a340da81` into [`detections/sigma/upstream-sigmahq/`](sigma/upstream-sigmahq/). Licence and authors: see [`NOTICE.md`](sigma/upstream-sigmahq/NOTICE.md). Convert them with `sigma convert -t splunk|kusto|...` (pySigma).

| ARTEX behaviour | Rule | Tested |
|---|---|---|
| Web shell / web server spawns shell | Suspicious Process By Web Server Process; Webshell Detection With Command Line Keywords; Webshell Hacking Activity Patterns; Webshell Tool Reconnaissance Activity; Linux Webshell Indicators; Potential Webshell Creation On Static Website | D |
| MS-SQL abuse | Suspicious Child Process Of SQL Server; Detection of PowerShell Execution via Sqlps.exe | D |
| IIS secrets | Microsoft IIS Connection Strings Decryption | D |
| NTDS dump (Mizan Chain path) | **Suspicious Process Patterns NTDS.DIT Exfil**; NTDS.DIT Creation By Uncommon Process; Suspicious Usage Of Active Directory Diagnostic Tool (ntdsutil.exe) | C (bold) / D |
| DCSync, remote secretsdump | Active Directory Replication from Non Machine Account - DcSync Indicator; Possible Impacket SecretDump Remote Activity | D |
| Saved credential / DPAPI theft | Credential Manager Access By Uncommon Applications; Access To Windows DPAPI Master Keys By Uncommon Applications | D |
| AD CS and Kerberos | HackTool - Certipy Execution; Kerberoasting Activity - Initial Query | D |
| Tunnels | PUA - Chisel Tunneling Tool Execution; HackTool - SharpChisel Execution | D |
| curl-driven download and custom UA | **Curl Web Request With Potential Custom User-Agent**; **File Download From IP URL Via Curl.EXE**; **Suspicious Curl.EXE Download** | C |
| Cloud identity / K8s | Password Spray Activity (Entra ID Protection); Kubernetes Secrets Enumeration | D |

All 25 are SigmaHQ status `test`. Our own rules in `detections/sigma/*.yml` remain the ARTEX-specific layer (UAs, console titles, tool paths).

## D. Elastic production rules (link only, Elastic License 2.0)

ELv2 doesn't allow redistribution here, so these are links. All are `production` rules by Elastic in [elastic/detection-rules](https://github.com/elastic/detection-rules).

| Rule | File | ARTEX behaviour |
|---|---|---|
| Potential Agentic Offensive Frameworks User Agent | [`rules/cross-platform/initial_access_llm_pentest_framework_user_agent.toml`](https://github.com/elastic/detection-rules/blob/main/rules/cross-platform/initial_access_llm_pentest_framework_user_agent.toml) | Known framework UAs |
| Curl and Multiple HTTP Client Families from One External IP | [`rules/cross-platform/reconnaissance_curl_multiple_http_client_families.toml`](https://github.com/elastic/detection-rules/blob/main/rules/cross-platform/reconnaissance_curl_multiple_http_client_families.toml) | Many tools from one source: the tempo signal |
| Multiple Elastic Defend Alerts from an Agentic Attack | [`rules/cross-platform/execution_multiple_endpoint_alerts_agentic_intent_id.toml`](https://github.com/elastic/detection-rules/blob/main/rules/cross-platform/execution_multiple_endpoint_alerts_agentic_intent_id.toml) | Alert clustering per intent |
| Microsoft Graph Application Directory Reconnaissance with Denied Requests | [`rules/integrations/azure/discovery_graph_application_directory_reconnaissance.toml`](https://github.com/elastic/detection-rules/blob/main/rules/integrations/azure/discovery_graph_application_directory_reconnaissance.toml) | Graph discovery with error loops |
| Azure Key Vault Multi-Vault Secret Retrieval Burst by Application | [`rules/integrations/azure/credential_access_key_vault_secret_burst_by_application.toml`](https://github.com/elastic/detection-rules/blob/main/rules/integrations/azure/credential_access_key_vault_secret_burst_by_application.toml) | Secret-harvest burst |

Elastic Security Labs also published an ES|QL hunt: count UA families per source IP per minute, alerting at 3 or more families and 20 or more requests. See [Agentic offensive frameworks detection: ARTEX](https://www.elastic.co/security-labs/threat-command/agentic-offensive-frameworks-detection-artex) (Mika Ayenson, 13 Nov 2026). Elastic says it did not test against a live ARTEX lab, so this is level D.

## E. Community lab results (tier 4, leads only)

These people ran ARTEX themselves. Their results are useful for tuning, but they're not vendor-verified. Details and licences are in [community/README.md](../community/README.md).

- [silexi/ai-pentest-agent-detection](https://github.com/silexi/ai-pentest-agent-detection) (MIT): Sigma and Suricata with lab-run results.
- [jsik22/anti-artex](https://github.com/jsik22/anti-artex) (no licence, link only): ARTEX run against Juice Shop, testing public rules for hits and false positives.
- [ja1sh/artex-defense](https://github.com/ja1sh/artex-defense) (MIT): offline replay harness with fixtures. Useful to regression-test your own rules.
- [noodlemctwoodle/artex-beta-detections](https://github.com/noodlemctwoodle/artex-beta-detections) (Apache-2.0): Sentinel and Defender XDR rules written against the author's ARTEX runs. **Seven are copied** into [`upstream-artex-beta-detections/`](../hunting/kql/upstream-artex-beta-detections/), with setup notes and limits: source scoring, web traps, managed identity token theft and reuse, and lateral movement from an IIS web shell.
- [Renzon Cruz, ARTEX vs Mizan Chain](https://huggingface.co/datasets/r3nzsec/air-ds-2026-001-artex-mizan-chain) (CC BY-NC): see our [summary](../community/mizan-chain-lab.md).

## Not found (checked 12 Dec 2026)
No ARTEX-specific content yet in SentinelOne's public hunting repos, CrowdStrike's public repos, Mandiant/GTIG public rules, or Neo23x0 signature-base. The daily update will keep checking.
