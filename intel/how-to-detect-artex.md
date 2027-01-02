# How to detect ARTEX: behaviour first, indicators second

## ARTEX is not a C2 framework

C2 frameworks such as Cobalt Strike, Sliver or Brute Ratel have their **own** signatures: a beacon with a sleep-and-jitter pattern, malleable C2 profiles, named pipes, reflective loaders and in-memory artifacts. You can write rules for the implant itself.

**ARTEX has nothing like that.** It is an orchestration layer: an LLM planner that drives **existing, well-known tools** at machine speed. Those tools include nmap, curl, ffuf, nuclei, sqlmap, Playwright, PowerShell, cmd and bash. Sometimes they include a C2 framework the operator brings along, such as AdaptixC2, vshell, WISP, BLOODALCHEMY, Chisel or SoftEther. On the target, ARTEX's activity looks like those tools, because it *is* those tools.

That means:

- **No ARTEX beacon exists to fingerprint.** If you see beacon-like C2, you're looking at the operator's implant (AdaptixC2, vshell and so on). Detect it as that implant. The exception is three forks, NeuroArtex, Pojun and Artex Strike, which [ship a simple implant of their own](tool-artifacts.md#forks-with-a-built-in-implant-neuroartex-pojun-and-artex-strike).
- **Signature-only defence will miss it.** String IOCs (user agents, `artex-probe-*`, `ArtexProbe`) are defaults that a fork or careful operator can change. ReversingLabs counts 11 fork families, one of which rotates through 23 ordinary browser UAs, and Microsoft reports that actors rotate UAs and IPs. KQL K55 and SPL H42 look for that switching.
- **What gives ARTEX away is how it behaves:** speed, volume, breadth, an error-driven retry loop, and stage-chaining that no human operator matches.

## Tier A: behavioural analytics (build these first)

These hold up against forks, model swaps and IP rotation, because they target how an agent works rather than what it is called.

| Behaviour | What it looks like | Repo content |
|---|---|---|
| **Machine-speed bursts** | Dozens of distinct actions within seconds, then a short "thinking" pause, then another burst. GTIG saw 27 AWS permission checks in 23 s. Mizan Chain saw 7,217 commands in about 5 h. Unit 42 measured bursts of 1 to 14 requests about a second apart, then a 25 to 31 s pause CrowdStrike (9 Dec) saw initial access in under 4 minutes and exfiltration within 12 minutes in some intrusions. | SPL H03, H11, H23 · KQL K08, K09, K30 · S1 S11 |
| **High error rate with mutating payloads** | Long runs of 4xx/5xx or SQL errors where the syntax changes after each failure, plus placeholder probes (`/zzz-nonexistent-xyz123`) | SPL H03, H15 · KQL K09 · Sigma `artex_user_agent` (as a supporting signal) |
| **Web or DB server spawning shells** | `w3wp`, `sqlservr`, `java`/Tomcat or `php-fpm` launching cmd, PowerShell, curl or whoami | Sigma `artex_webserver_spawns_shell`, `iis_w3wp_creates_aspx`, `nemesiis_exploit_markers` · SPL H04, H25 · KQL K10, K20, K34 · S1 S01, S12, S16 |
| **Secret sweeps** | One process reading 3 or more kinds of secret files (`.env`, `web.config`, `appsettings.json`, Kubernetes Secrets), or bulk Key Vault / Secrets Manager / CloudWatch log searches | Sigma `powershell_webconfig_parsing` · KQL K07, K19 · SPL H13 · S1 S09 |
| **Identity fan-out** | One IP spraying many users (Microsoft saw 2,900 a minute), or one source authenticating as many service principals | SPL H08, H34 · KQL K02, K03, K45 |
| **SharePoint and Microsoft 365 sweeps** | One session running 100 or more SharePoint searches in minutes for passwords, keys and payment terms, often from python-requests or curl; a new MFA method and device within minutes of a first sign-in | KQL K40, K41 |
| **App-only mailbox secret hunting** | A service principal, not a user, searching mail through Graph for passwords, keys and connection strings, or adding credentials to other apps (Microsoft 22 Dec, Storm-3429) | KQL K46 |
| **Credential then role** | The same identity adds an app credential and assigns a privileged role within an hour | KQL K04 |
| **AD sweeps at machine speed** | RC4 tickets for four or more service accounts from one device in 12 hours, more than 30 share destinations in five minutes, or `srvsvc`, `lsarpc` and `samr` pipes from one source in under a minute (thresholds from [Unit 42](https://unit42.paloaltonetworks.com/defense-against-agentic-offensive-frameworks/), 21 Dec, for agentic frameworks in general) | KQL K48, K49 · SPL H36, H37 |
| **User-agent switching** | One source moving between browser, tool and script user agents within a minute, together with a jump in malformed requests and 4xx/5xx errors (Unit 42, 21 Dec) | Combine with SPL H03 · KQL K09 |
| **Agents naming their own objects in Kubernetes and CI** | New pods, service accounts or ConfigMaps called `artx-*` or `artex-i<number>`, or CI apps and builds called `i<number>...`, often many in a few minutes, and a new identity that then reads Secrets | Sigma `artx_kubernetes_attacker_objects`, `artx_linux_node_persistence` · KQL K50, K51 · SPL H38 · S1 S22 |
| **Control-plane jumps** | Azure Run Command on DCs or CAs, AD CS certificates issued for admins, Cognito self-signup followed by discovery | KQL K17, K18, K22, K23 · SPL H14, H16, H18 · Sigma `azure_runcommand_tier0` |
| **Server egress to agent infrastructure** | Web or DB tiers calling LLM APIs, webhook.site, OOB DNS (dnslog, interactsh) or geolocation APIs | Sigma `server_egress_webhook_llm_oob` · KQL K14 · SPL H10 · S1 S07 |
| **ARTEX's own callback server** | A server looking up `oob-<32 hex>.<any domain>` or requesting `/oob/oob_<32 hex>`: a blind probe may have worked (v0.7.3, off by default) | Sigma `artex_oob_dns_callback` · Suricata 9926047, 9926048 · KQL K52 · SPL H40 · S1 S23 |
| **Fixed probe strings** | `zqkvxwjqpzk` in GraphQL queries, or `redirect-check.invalid` in an OAuth `redirect_uri` (v0.7.3). They stay when the user agent changes | Sigma `artex_builtin_probe_strings` · Suricata 9926049, 9926050 · KQL K53 · SPL H40 |

**Don't rely on LLM-API egress alone.** In the Mizan Chain lab, ARTEX used a model the attacker hosted, so the victim network never saw LLM API traffic. Hunts like KQL K14 only fire when an agent runs inside your estate on a commercial API.

**Tune by baselining.** Thresholds in the hunts (for example 60 requests in 30 s at 50 % errors) are starting points. Correlating two or more Tier A signals from the same source within an hour gives far better fidelity than any one alone.

## Tier B: indicators (still worth it)

IPs, domains and hashes still pay off. Many ARTEX operators are sloppy, have poor opsec or are low-skill, or run from disposable or bulletproof servers they don't bother to hide. The same consoles, proxies and C2 hosts turn up again and again across victims (FBI, Microsoft, CrowdStrike, Sophos).

- **Hunt your history first.** Sweep from 2026-08-01 for any contact with `iocs/blocklists/ipv4.txt`, `domains.txt` and `hashes.txt`.
- **Block high-confidence values. Hunt with medium and low.** Proxies and VPNs get reassigned (FBI). `ipv4-hunt-low.txt` holds about 2,500 exposed consoles and is context only.
- **Implant IOCs are strong evidence.** BLOODALCHEMY, AdaptixC2 (`msdtc.exe`) and the WISP C2 nodes mean the intrusion has moved past scanning.

## Tier C: ARTEX tool artifacts (tripwires)

Default strings and fingerprints from the ARTEX code and from vendor reports: user agents (`artex-*`, `artex/1.0`, `artx/1.0`, `norma/*`, `ARTEX-Assessment/1.0`), `artex-probe-*` files, `ArtexProbe` accounts, `artx` paths, intent IDs and `i<intentID>_*` tooling files, `ARTX123`/`MARKER123` markers, fork strings (`scopeweaver-*`, `FORANG-DirScan`, and `echo pojun_probe_*` on a host with a web shell), AWS resources and role sessions named `artex*`/`artx*` (AWS, 18 Dec), console title and favicon, and port 8787. **A hit is close to certain. A miss proves nothing.** See [tool-artifacts.md](tool-artifacts.md), the Sigma `artex_*` rules, YARA and Suricata.

## Don't start from zero: tested upstream content

Most of the behaviours above already have free, tested rules from Splunk, SigmaHQ, Elastic and Microsoft. Splunk's lab run against ARTEX matched *Internal Vertical Port Scan* and *Windows Multiple Users Remotely Failed To Authenticate From Host*. See [detections/TESTED-UPSTREAM.md](../detections/TESTED-UPSTREAM.md) for the full map, with the test level for each rule. Deploy those, then add this repo's ARTEX-specific hunts and the tempo correlation on top.

## Priority if you have one day

1. Run the Tier A hunts for web/DB servers spawning shells and for credential-then-role over the last 90 days.
2. Sweep identity and network logs since 2026-08-01 against the high-confidence IOCs.
3. Deploy the Sigma `artex_*` tripwires and the Suricata rules.
4. Work through the [hardening guide](../response/hardening.md): no exposed admin panels, no readable secrets, automated containment.
