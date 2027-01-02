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

rule ARTEX_AOF_DEUTZ_Updater_zz9911_Scripts
{
    meta:
        description = "VBScript, PowerShell and launcher payloads from the DEUTZ SerDia updater supply chain attack (Dec 2026). Microsoft assesses an agentic offensive framework, potentially ARTEX-derived, wrote and revised them"
        author = "artex-threat-intel community"
        date = "2026-12-21"
        reference = "https://www.microsoft.com/en-us/security/blog/2026/12/14/agentic-offensive-framework-used-software-supply-chain-attack-affecting-hundreds/"
    strings:
        $c1 = "deutz-diagnose.de" ascii wide nocase
        $c2 = "/zz9911b/" ascii wide
        $c3 = "zz9911probe" ascii wide nocase
        $c4 = "zz_$COMPUTERNAME_$USERNAME" ascii wide
        $c5 = "zzd64.dll" ascii wide nocase
        $c6 = "zzd32.dll" ascii wide nocase
        $c7 = "_B64_" ascii wide
        $c8 = "zzd_ran.txt" ascii wide nocase
    condition:
        filesize < 2MB and 2 of them
}

rule ARTEX_AOF_DEUTZ_Updater_Known_Hashes
{
    meta:
        description = "Exact SHA-256 hashes of the 19 DEUTZ updater supply chain payloads published by Microsoft (14 Dec 2026)"
        author = "artex-threat-intel community"
        date = "2026-12-21"
        reference = "https://www.microsoft.com/en-us/security/blog/2026/12/14/agentic-offensive-framework-used-software-supply-chain-attack-affecting-hundreds/"
    condition:
        hash.sha256(0, filesize) == "b09ff6356f3c540ab735e25eeae925b02e5ca8acc0e63ac80ab709d6f886d3fb" or
        hash.sha256(0, filesize) == "0e178997831f78d6765ca7b4605e5902e7ffd5a23acae315513f52595eaa1470" or
        hash.sha256(0, filesize) == "07b5af87bb962b204ee92a750e8afce32b7763d22f9d69d2121130c5798c8505" or
        hash.sha256(0, filesize) == "030e9c477dfd2f834e856023af6bd1d7f8485202d1d28fa17ca3ddc3151a9d51" or
        hash.sha256(0, filesize) == "b722a866140a2886bf7b4d6e4568d23d73c734146d2501fa38821b587bf5becd" or
        hash.sha256(0, filesize) == "2ef8fead7ea21cd22005c4f952f633c6cc54eac2c972420c8cf89190fc675606" or
        hash.sha256(0, filesize) == "fe7ec093fbfe3d4e5524e90a65d5cb3fe1b0ea0b74a4b3366a116275ad33eedf" or
        hash.sha256(0, filesize) == "7759df9d7d413610bbc214962fa700ebd6dc614b77920d5582da0890488de905" or
        hash.sha256(0, filesize) == "9809cdc14163c2de4ed9135aa7846d4a8dcd163ffc8a7289c5e438176069722b" or
        hash.sha256(0, filesize) == "c0ce01e3a25603c92bfff3f4f55cd9900a44c8041e3e6679f90709624698d389" or
        hash.sha256(0, filesize) == "9585ccea8cdd4782e9a54e549a7b484f5cf9f4e87bf65f9a9e66bf9834481d38" or
        hash.sha256(0, filesize) == "65faa114fc52ef8ebd0c789f93747e867ec035355cadb6144bbe05c472876715" or
        hash.sha256(0, filesize) == "228a45ba3d3deab12a808e55b7d2d0d09963e822c7ff8babcfc01c8b15dd9f47" or
        hash.sha256(0, filesize) == "ada106ec13d0225673257fee6691bf2a0250c154453ea42a31d823bdde07b42b" or
        hash.sha256(0, filesize) == "682fc7554ee24aa375bf3acf358f47dfb81149c291b6c10cdd328153297353ea" or
        hash.sha256(0, filesize) == "32bc2918b72ffed2c0f9e21680fbeecac3e309185d0a3e7aeed8b0020e7483b3" or
        hash.sha256(0, filesize) == "847945ee0357ba428a66f3f6d39caa42ae1d326a657998335fd4488de341febf" or
        hash.sha256(0, filesize) == "83523ecf05d88e5c61ddd9851e70a0a01c81dfd7f4094adc6dbfa53d7ccdb436" or
        hash.sha256(0, filesize) == "1710288e724fb86719aad4cb9ff17c844151e20bc5acc3c73ad24aa42e530478"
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

rule KESTREL_ARTEX_Fork_LD_PRELOAD_Probe
{
    meta:
        description = "LD_PRELOAD probe library that the KESTREL fork of ARTEX writes to /tmp/.kestrel_<12 hex>.so on PHP servers. Each copy is patched with a different path, so hashes differ"
        author = "artex-threat-intel community"
        date = "2026-12-30"
        reference = "https://github.com/blackfoxxx/kestrel/tree/5db847385d05569532ac91d237e6a206f56e9540"
    strings:
        $slot = "KESTRELLDPATHv1" ascii
    condition:
        uint32(0) == 0x464c457f and filesize < 64KB and $slot
}

rule ARTEX_Fork_BuiltIn_Implant_Script
{
    meta:
        description = "Generated implant script of the NeuroArtex, Pojun or Artex Strike forks (Python or PowerShell)"
        reference = "https://github.com/JoasASantos/NeuroArtex/tree/e2861742217a946e3345b0be8e3b62a74d567656"
        reference2 = "https://github.com/JaewonB37/Artex-Strike/tree/c99a1903b127e79b9c38161eb689f8012e449cd1"
        date = "2027-01-01"
    strings:
        $n1 = "/api/neuroartex/beacon" ascii wide
        $n2 = "session_token" ascii wide
        $n3 = "/checkin" ascii wide
        $p1 = "c2-session-v1:" ascii wide
        $p2 = "X-C2-Sign" ascii wide
        $p3 = "payload_token" ascii wide
    condition:
        filesize < 200KB and (all of ($n*) or all of ($p*))
}
