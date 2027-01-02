// ARTEX hunting pack: SentinelOne Singularity Data Lake / Deep Visibility PowerQuery (S1QL v2). TLP:CLEAR.
// PRIORITY: ARTEX is automation over well-known tools, not an implant with its own signature. Run the behavioural hunts first; see intel/how-to-detect-artex.md.
// Paste one block at a time into Event Search (PowerQuery mode). Set the time range: start 2026-08-01 for retro hunts.
// Field names follow the S1 OCSF-aligned schema (src.process.*, tgt.process.*, tgt.file.*, event.dns.request, dst.ip.address).

// ===== S01: Web/DB server process spawning shell or downloader =====
event.type = 'Process Creation'
  and src.process.name in:anycase ('w3wp.exe','sqlservr.exe','tomcat9.exe','tomcat.exe','java.exe','httpd.exe','nginx.exe','php-cgi.exe','mysqld.exe','node.exe','php-fpm')
  and tgt.process.name in:anycase ('cmd.exe','powershell.exe','pwsh.exe','curl.exe','certutil.exe','bitsadmin.exe','whoami.exe','sh','bash','curl','wget','nc')
| group count = count(), cmds = array_agg_distinct(tgt.process.cmdline) by endpoint.name, src.process.name, tgt.process.name, src.process.user
| sort -count
| limit 500

// ===== S02: ARTEX marker strings, paths, binaries and images in command lines =====
event.type = 'Process Creation'
  and tgt.process.cmdline contains:anycase ('==EC2==','==WEBCONFIG==','pojun_probe_','artex-strike_probe_','kaiyang_probe_','kestrel_pen_','/tmp/.kestrel','TEMP%\\kestrel_','OKQUOTED','OKENC','artex-probe','artx5v','\\artx_','\\Users\\Public\\artx','ArtexProbe','artex-exec-wrap','/app/artex','ghcr.io/baarai/artex','tomicdd/artex','congdonglinux/artex')
| columns event.time, endpoint.name, src.process.name, src.process.cmdline, tgt.process.name, tgt.process.cmdline, src.process.user
| sort -event.time

// ===== S03: /app/artex spawning sh -c (ARTEX container on Linux) =====
event.type = 'Process Creation'
  and (src.process.image.path contains '/app/artex' or src.process.name in ('artex','artex-runner','artex-exec-wrap'))
| group count = count(), cmds = array_agg_distinct(tgt.process.cmdline) by endpoint.name, src.process.image.path
| sort -count

// ===== S04: ARTEX file artifacts =====
event.category = 'file'
  and ( tgt.file.name contains:anycase 'artex-probe-'
        or tgt.file.name in:anycase ('cl1217.jsp','f1219a.jsp','z1219.jsp','graphics-hook-filter64.dll','graphics-hook_config.bin','zzorig.txt')
        or tgt.file.path contains:anycase ('\\ProgramData\\artx5v\\','\\Windows\\Temp\\artx_','\\Users\\Public\\artx','/opt/artex/','/tmp/.kestrel-','/tmp/.kestrel_')
        or (tgt.file.path contains '/tmp/zz' and tgt.file.name contains:anycase '.jsp') )
| columns event.time, endpoint.name, event.type, tgt.file.path, tgt.file.sha256, src.process.name, src.process.cmdline
| sort -event.time

// ===== S05: Known ARTEX-campaign hashes (process or file) =====
tgt.file.sha256 in ('49fe70419fd19b81ca8d730a6ef7c1ec71b681d60b390761070d42686c7d2068','3fb5a9fb3e2cb1d6208966bd4e55d10282d19c7250d827efa560463d60a12ee4','364251838edfcf5ef1107fa692da3c5bd9a540482449f645992830134bf807ab','d5070f52262effe216b840711343bff8f2787f39208d887d8dfd9c673f8d1573','527b66e91b4b7d382fadffc6127e07b0c0543ef1c2d18ac0f16dfde9da8934d5')
  or src.process.image.sha256 in ('49fe70419fd19b81ca8d730a6ef7c1ec71b681d60b390761070d42686c7d2068','527b66e91b4b7d382fadffc6127e07b0c0543ef1c2d18ac0f16dfde9da8934d5')
| columns event.time, endpoint.name, event.type, src.process.image.path, tgt.file.path, tgt.file.sha256

// ===== S06: BLOODALCHEMY side-load: svchost.exe outside System32 or loading graphics-hook-filter64.dll =====
( event.type = 'Process Creation' and tgt.process.name in:anycase ('svchost.exe','msdtc.exe')
  and not (tgt.process.image.path contains:anycase ('\\Windows\\System32\\','\\Windows\\SysWOW64\\','\\Windows\\WinSxS\\')) )
  or ( event.type = 'Module Load' and module.path contains:anycase 'graphics-hook-filter64.dll' and not (src.process.image.path contains:anycase 'obs-studio') )
| columns event.time, endpoint.name, event.type, tgt.process.image.path, src.process.image.path, module.path, tgt.process.image.sha256

// ===== S07: DNS to webhook.site, OOB DNS, LLM APIs, resellers and BLOODALCHEMY C2 =====
event.type = 'DNS Resolved'
  and event.dns.request contains:anycase ('webhook.site','dnslog.cn','oast.fun','oast.pro','oast.live','interact.sh','xcai.pro','api.deepseek.com','open.bigmodel.cn','api.x.ai','api.db-ip.com','nginxmysql.com','sqlserver-sqlite.com','ddduuuppp.com','fofoapi.com')
| group count = count(), domains = array_agg_distinct(event.dns.request) by endpoint.name, src.process.name, endpoint.os
| sort -count

// ===== S21: Server lookups of wildcard DNS and Interactsh names (JPCERT/CC 14 Dec 2026). Developers use both: start with web and database servers =====
event.type = 'DNS Resolved'
  and event.dns.request matches '(?i)[.](sslip[.]io|nip[.]io|interact[.]sh|oast[.](pro|live|site|online|fun|me))[.]?$'
| group count = count(), domains = array_agg_distinct(event.dns.request) by endpoint.name, src.process.name, endpoint.os
| sort -count

// ===== S08: Connections to ARTEX IOC IPs (high-confidence subset; full list in iocs/blocklists/ipv4.txt) =====
event.category = 'ip'
  and dst.ip.address in ('144.172.64.60','144.172.64.99','144.172.64.128','199.19.95.66','199.19.95.67','199.19.95.68','91.92.240.238','85.11.168.45','178.16.54.129','31.77.229.35','85.11.167.52','38.244.50.120','45.153.126.223','89.46.234.50','192.121.47.20','85.202.161.25','45.249.89.172')
| group count = count(), ports = array_agg_distinct(dst.port.number) by endpoint.name, src.process.name, dst.ip.address
| sort -count

// ===== S09: Secret-file sweep (one process reading 3+ kinds of secret files within minutes) =====
event.type = 'File Read'
  and tgt.file.name in:anycase ('.env','web.config','appsettings.json','credentials','config.json','id_rsa','.git-credentials','wp-config.php','application.properties','settings.py')
| group kinds = estimate_distinct(tgt.file.name), files = array_agg_distinct(tgt.file.path) by endpoint.name, src.process.name, src.process.cmdline
| filter kinds >= 3
| sort -kinds

// ===== S10: Encoded PowerShell children of sqlservr.exe (Huntress) =====
event.type = 'Process Creation'
  and src.process.name in:anycase ('sqlservr.exe','cmd.exe')
  and tgt.process.name in:anycase ('powershell.exe','pwsh.exe')
  and tgt.process.cmdline contains:anycase ('-EncodedCommand','-enc ','-NoProfile -Command Write-Output')
| columns event.time, endpoint.name, src.process.parent.name, src.process.name, tgt.process.cmdline, tgt.process.user

// ===== S11: Machine-speed command burst on one host (>= 25 child processes from one parent in 30 s) =====
event.type = 'Process Creation'
  and src.process.name in:anycase ('w3wp.exe','sqlservr.exe','java.exe','cmd.exe','sh','bash','python3','python')
| let bucket = timebucket(event.time, '30s')
| group n = count(), distinct_cmds = estimate_distinct(tgt.process.cmdline) by endpoint.name, src.process.uid, src.process.name, bucket
| filter n >= 25 and distinct_cmds >= 10
| sort -n

// ===== S12: w3wp.exe writing .aspx / PowerShell parsing web.config (Arctic Wolf, AntiFox fork) =====
( event.category = 'file' and src.process.name = 'w3wp.exe' and tgt.file.name contains:anycase '.aspx' )
  or ( event.type = 'Process Creation' and tgt.process.cmdline contains:anycase ('WebConfigurationManager','WebConfigurationFileMap','VirtualDirectoryMapping','ConnectionStrings.ConnectionStrings') )
| columns event.time, endpoint.name, event.type, src.process.name, tgt.file.path, tgt.process.cmdline
| sort -event.time

// ===== S18: DEUTZ SerDia updater supply chain, zz9911 payloads (Microsoft 14 Dec 2026; AOF potentially ARTEX-derived). Set the time range to start 2026-12-01 =====
( event.type = 'Process Creation' and ( ( tgt.process.name in:anycase ('wscript.exe','cscript.exe','powershell.exe') and tgt.process.cmdline contains:anycase 'zz9911' )
      or ( tgt.process.name = 'rundll32.exe' and tgt.process.cmdline contains:anycase ('zzd32.dll','zzd64.dll') )
      or src.process.name = 'DeutzUpdateTool.exe' ) )
  or ( event.category = 'file' and ( tgt.file.path contains:anycase ('\\ProgramData\\zz9911probe','\\Startup\\zz9911') or tgt.file.name contains:anycase ('zzd32.dll','zzd64.dll','zzd_ran.txt') ) )
  or ( event.category in ('dns','url') and ( event.dns.request contains:anycase 'deutz-diagnose.de' or url.address contains:anycase '/zz9911b/' ) and src.process.name in:anycase ('wscript.exe','cscript.exe','rundll32.exe','powershell.exe') )
| columns event.time, endpoint.name, event.type, src.process.name, tgt.process.cmdline, tgt.file.path, event.dns.request, url.address
| sort -event.time

// ===== S16: NemesIIS (CVE-2026-142748) markers and payload staging under w3wp.exe (Sophos, 9-10 Dec 2026). ARTEX is one of several exploiters. Set the time range to start 2026-12-08 =====
event.type = 'Process Creation' and src.process.name = 'w3wp.exe'
  and ( tgt.process.cmdline contains:anycase 'NEMESIIS'
        or ( tgt.process.name in:anycase ('certutil.exe','curl.exe') and tgt.process.cmdline contains:anycase '.exe' )
        or tgt.process.name in:anycase ('iis2.exe','finalnimagent.exe') )
| columns event.time, endpoint.name, src.process.name, tgt.process.name, tgt.process.cmdline
| sort -event.time

// ===== S13: VAPOR PANDA artifacts (CrowdStrike 10 Dec): acrobat_compat.dll, jcef_helper.exe outside JetBrains, edge.exe to Graph/OneDrive, Pressgang "systemd --user" masquerade =====
( event.type = 'Module Load' and ( tgt.file.name = 'acrobat_compat.dll' or ( src.process.name = 'jcef_helper.exe' and tgt.file.name = 'libcef.dll' and not ( src.process.image.path contains:anycase 'JetBrains' ) ) ) )
  or ( event.category = 'dns' and src.process.name = 'edge.exe' and event.dns.request contains:anycase ('graph.microsoft.com','onedrive.live.com','api.onedrive.com','1drv.ms','1drv.com','sharepoint.com') )
  or ( event.type = 'Process Creation' and tgt.process.cmdline = 'systemd --user' and not ( tgt.process.image.path in ('/usr/lib/systemd/systemd','/lib/systemd/systemd','/usr/bin/systemd','/bin/systemd') ) )
| columns event.time, endpoint.name, event.type, src.process.name, src.process.image.path, tgt.file.path, event.dns.request, tgt.process.cmdline, tgt.process.image.path
| sort -event.time

// ===== S14: Fleet-wide EDR-presence checks from management agents (CrowdStrike 10 Dec: agent checked every Windows host for the Falcon sensor) =====
event.type = 'Process Creation'
  and src.process.name in:anycase ('amazon-ssm-agent.exe','ssm-agent-worker.exe','RunCommandExtension.exe','IntuneManagementExtension.exe','CcmExec.exe','AgentExecutor.exe','LTSvc.exe','ScreenConnect.ClientService.exe','TaniumClient.exe')
  and tgt.process.cmdline contains:anycase ('CSFalconService','csagent','CrowdStrike','SentinelAgent','MsSense','WinDefend','Get-Service','sc query','tasklist')
| let bucket = timebucket(event.time, '1h')
| group hosts = estimate_distinct(endpoint.name), sample = array_agg_distinct(endpoint.name) by tgt.process.cmdline, src.process.name, bucket
| filter hosts >= 10
| sort -hosts

// ===== S19: ARTEX-prefixed ASPX web shells, artex_*.b64 output and ARTEX_PROBE_UNSET (Arctic Wolf 2 Dec) =====
( event.category = 'file' and tgt.file.path matches '(?i)[\\\\/]artex_[^\\\\/]*\\.(aspx|b64)$' )
  or ( event.type = 'Process Creation' and tgt.process.cmdline contains:anycase ('ARTEX_PROBE_UNSET','artex_p2.aspx','artex_sh.aspx','artex_t.aspx') )
| columns event.time, endpoint.name, event.type, src.process.name, tgt.process.cmdline, tgt.file.path
| sort -event.time

// ===== S15: ARTEX "echo artex-<n>" marker and w3wp.exe secret hunting, NemesIIS / CVE-2026-142748 (Microsoft 11 Dec) =====
event.type = 'Process Creation'
  and ( tgt.process.cmdline contains:anycase 'echo artex-'
    or ( src.process.name = 'w3wp.exe' and tgt.process.cmdline contains:anycase ('machineKey','validationKey','VAULT_ADDR','VAULT_TOKEN','hashicorp','connectionString','localhost:40342','127.0.0.1:40342','169.254.169.254','PrintSpoofer','GodPotato','IPC$','NETLOGON','SYSVOL') ) )
| columns event.time, endpoint.name, src.process.name, src.process.parent.name, tgt.process.cmdline
| sort -event.time

// ===== S17: Sophos X-Ops host artifacts: ARTX123 / MARKER123 markers and i<intentID>[variant]_<purpose>.<ext> tooling files =====
( event.type = 'Process Creation' and tgt.process.cmdline contains:anycase ('ARTX123','MARKER123') )
  or ( event.category = 'file' and tgt.file.path contains:anycase ('\\Windows\\Temp\\','\\ProgramData\\','\\Users\\Public\\','/tmp/','/dev/shm/')
       and tgt.file.name matches '(?i)^i[0-9]{3,6}[a-z0-9]{0,4}_[a-z0-9_-]+\\.(ps1|bat|cmd|exe|dll|sh|py|txt|json|aspx|jsp|php)$' )
| columns event.time, endpoint.name, event.type, src.process.name, src.process.cmdline, tgt.process.cmdline, tgt.file.path
| sort +event.time

// ===== S22: ARTEX persistence and beacon on Linux hosts (Chainstack breach, Oct to Nov 2026) =====
( tgt.file.path contains:anycase ('/artx-ngx','/artx-guard')
  or tgt.process.cmdline contains:anycase ('artx-ngx','artx-guard','artx-beacon')
  or dst.ip.address = '185.242.233.68'
  or event.dns.request contains 'silverbullet.icu' )
| columns event.time, endpoint.name, event.type, src.process.name, src.process.cmdline, tgt.process.cmdline, tgt.file.path, dst.ip.address, event.dns.request
| sort -event.time

// ===== S20: FleetAgent kit dropped by an ARTEX panel through NemesIIS (eSentire 10 Dec 2026) =====
( dst.ip.address in ('179.43.140.215','179.43.175.22') or src.ip.address = '179.43.140.215'
  or event.dns.request contains '179.43.175.22'
  or tgt.process.cmdline contains:anycase ('WinWatchdog','WinComponent','ARTEX-P5')
  or tgt.file.path contains:anycase ('ProgramData\\winsvc.exe','WinComponent.lnk','avkiller_2d.zip','v8agent.exe')
  or tgt.file.sha256 in ('958313a5d79f9746dfc993f86b27f14a5b1afde8828c4ce6b1a250317eb2a93e','64e12790ce9c2034a88f5ab07bbce5ff7f44a0709e06b908a52df239b0ab8cdb') )
| columns event.time, endpoint.name, event.type, src.process.name, tgt.process.cmdline, tgt.file.path, src.ip.address, dst.ip.address, event.dns.request
| sort -event.time

// ===== S23: Lookups of an ARTEX callback host name (ARTEX v0.7.3 source, 30 Dec 2026) =====
// ARTEX's own listener uses oob-<32 hex>.<operator domain>, so S07 and S21 miss it. On a server, a hit suggests a blind probe worked. Mail and URL scanners can also cause hits.
event.type = 'DNS Resolved'
  and event.dns.request matches '(?i)(^|[.])oob-[0-9a-f]{32}[.]'
| group count = count(), names = array_agg_distinct(event.dns.request) by endpoint.name, src.process.name, endpoint.os
| sort -count

// ===== S24: Implants built into ARTEX forks (NeuroArtex, Pojun, Artex Strike; source code, 31 Dec 2026) =====
// ARTEX itself has no implant, but these forks ship one. Default check-in is every 5 seconds.
( url.address contains '/api/neuroartex/beacon/'
  or url.address matches '/c2/[0-9a-f]{32}/(register|poll|result)'
  or tgt.file.name = 'artex_beacon.py'
  or tgt.process.cmdline contains 'artex_beacon.py' )
| columns event.time, endpoint.name, event.type, src.process.name, src.process.cmdline, tgt.file.path, url.address, dst.ip.address
| sort -event.time
