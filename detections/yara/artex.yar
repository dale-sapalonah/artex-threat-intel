import "hash"

/*
   ARTEX community YARA rules
   TLP:CLEAR. Test in your environment before production use.
   Sources: ARTEX source (github.com/BaaRai/ARTEX @7faef393), CrowdStrike (29 Oct 2026),
            GTIG (30 Oct 2026), Huntress (7 Dec 2026), Sophos CTU, SentinelOne (13 Nov 2026)
*/

rule ARTEX_Go_Binary
{
    meta:
        description = "ARTEX console/runner/worker Go binary: embedded module paths survive -trimpath and -s -w"
        author = "artex-threat-intel community"
        date = "2026-12-12"
        reference = "https://github.com/BaaRai/ARTEX"
        tlp = "CLEAR"
        note = "Dual-use tool. A forked binary with a renamed module will not match."
    strings:
        $mod1 = "github.com/Autumn-27/artex/" ascii
        $mod2 = "github.com/Autumn-27/norma/" ascii
        $s1 = "ARTEX-Assessment/1.0" ascii
        $s2 = "artex-update-check" ascii
        $s3 = "artex-probe:blocked" ascii
        $s4 = "artex-exec-wrap" ascii
        $s5 = "X-Keenable-Title" ascii
        $s6 = "ARTEX_RUNNER_TOKEN" ascii
    condition:
        (uint32(0) == 0x464c457f or uint16(0) == 0x5a4d or uint32(0) == 0xfeedfacf or uint32(0) == 0xcffaedfe)
        and filesize < 300MB
        and ( #mod1 > 5 or ($mod2 and 2 of ($s*)) or 4 of ($s*) )
}

rule ARTEX_Config_Or_Compose
{
    meta:
        description = "ARTEX deployment files (docker-compose/.env/config) on disk: unsanctioned ARTEX install"
        author = "artex-threat-intel community"
        date = "2026-12-12"
        reference = "https://github.com/BaaRai/ARTEX"
    strings:
        $a1 = "ARTEX_RUNNER_TOKEN" ascii
        $a2 = "ARTEX_SANDBOX" ascii
        $a3 = "ARTEX_PG_DSN" ascii
        $a4 = "ghcr.io/baarai/artex" ascii nocase
        $a5 = "artex-runner:8789" ascii
        $a6 = "ARTEX_EGRESS_PROXY_IMAGE" ascii
    condition:
        filesize < 2MB and 2 of them
}

rule ARTEX_JSP_Probe_Webshell
{
    meta:
        description = "Small JSP files dropped by ARTEX agents: MySQL general_log-written webshells and command JSPs"
        author = "artex-threat-intel community"
        date = "2026-12-12"
        reference = "https://cloud.google.com/blog/topics/threat-intelligence/artex-and-friends-enter-agentic-offensive-frameworks"
        note = "Behavioural: run on web roots (Tomcat webapps, /tmp/zz*.jsp). Hunt rule, expect some generic-webshell overlap."
    strings:
        $jsp1 = "<%" ascii
        $exec1 = "Runtime.getRuntime().exec" ascii
        $exec2 = "ProcessBuilder" ascii
        $req = "request.getParameter" ascii
        $mysqllog1 = /\d{6}\s+\d{1,2}:\d{2}:\d{2}\s+\d+\s+Query/ ascii
        $mysqllog2 = "general_log" ascii nocase
        $mysqllog3 = "Time                 Id Command    Argument" ascii
    condition:
        filesize < 200KB and $jsp1 and $req and 1 of ($exec*) and 1 of ($mysqllog*)
}

rule ARTEX_Marker_PowerShell_Scripts
{
    meta:
        description = "artx*.ps1 / artx_* scripts containing ARTEX echo markers"
        author = "artex-threat-intel community"
        date = "2026-12-12"
        reference = "https://www.huntress.com/blog/detecting-artex-intrusions"
    strings:
        $m1 = "==EC2==" ascii wide
        $m2 = "==WEBCONFIG==" ascii wide
        $m3 = "OKQUOTED" ascii wide
        $m4 = "OKENC" ascii wide
        $m5 = "artex-probe" ascii wide nocase
        $m6 = "ArtexProbe" ascii wide
    condition:
        filesize < 1MB and 2 of them
}

rule BLOODALCHEMY_VAPOR_PANDA_ARTEX_Hashes
{
    meta:
        description = "Known VAPOR PANDA BLOODALCHEMY components delivered in ARTEX campaign (exact hashes)"
        author = "artex-threat-intel community"
        date = "2026-12-12"
        reference = "https://www.crowdstrike.com/en-us/blog/vapor-panda-uses-artex-to-scale-global-campaign/"
    condition:
        hash.sha256(0, filesize) == "49fe70419fd19b81ca8d730a6ef7c1ec71b681d60b390761070d42686c7d2068" or
        hash.sha256(0, filesize) == "3fb5a9fb3e2cb1d6208966bd4e55d10282d19c7250d827efa560463d60a12ee4" or
        hash.sha256(0, filesize) == "364251838edfcf5ef1107fa692da3c5bd9a540482449f645992830134bf807ab"
}

rule ARTEX_Campaign_Known_Hashes_Other
{
    meta:
        description = "Other ARTEX-campaign files by exact hash: backdoored ARTEX component (SentinelOne), AdaptixC2 msdtc.exe (Sophos CTU)"
        author = "artex-threat-intel community"
        date = "2026-12-12"
        reference = "https://www.sophos.com/en-us/blog/backstage-at-an-artex-financial-campaign"
    condition:
        hash.sha256(0, filesize) == "d5070f52262effe216b840711343bff8f2787f39208d887d8dfd9c673f8d1573" or
        hash.sha256(0, filesize) == "527b66e91b4b7d382fadffc6127e07b0c0543ef1c2d18ac0f16dfde9da8934d5"
}
