# ARTEX IOC table

_Generated 2027-01-02T10:25:40Z from `iocs.csv`. Network values are defanged here; raw values are in the CSV/JSON/STIX/MISP files._

**3561 indicators.** Every row is traceable to at least one source in [sources.csv](sources.csv). Tiers: T1 government, T2 major vendor, T3 primary artifact (ARTEX source code), T4 community/corroboration only.

## sha256 (78)

| Indicator | Actor | Context | Confidence | Sources (tier) |
|---|---|---|---|---|
| `49fe70419fd19b81ca8d730a6ef7c1ec71b681d60b390761070d42686c7d2068` | VAPOR PANDA | GameHook binary renamed svchost.exe, sideloads BLOODALCHEMY | high | CS-20261029 (T2), S1-20261113 (T2), CISA-SIGMA-261455 (T1) |
| `3fb5a9fb3e2cb1d6208966bd4e55d10282d19c7250d827efa560463d60a12ee4` | VAPOR PANDA | BLOODALCHEMY loader DLL graphics-hook-filter64.dll | high | CS-20261029 (T2), S1-20261113 (T2), CISA-SIGMA-261455 (T1) |
| `364251838edfcf5ef1107fa692da3c5bd9a540482449f645992830134bf807ab` | VAPOR PANDA | BLOODALCHEMY encrypted payload graphics-hook_config.bin | high | CS-20261029 (T2), S1-20261113 (T2), CISA-SIGMA-261455 (T1) |
| `d5070f52262effe216b840711343bff8f2787f39208d887d8dfd9c673f8d1573` | Unattributed | Backdoored ARTEX component | medium | S1-20261113 (T2), CISA-SIGMA-261455 (T1) |
| `527b66e91b4b7d382fadffc6127e07b0c0543ef1c2d18ac0f16dfde9da8934d5` | Unattributed (financial campaign) | AdaptixC2 backdoor msdtc.exe | high | SOPHOS-CTU-202611 (T2) |
| `b09ff6356f3c540ab735e25eeae925b02e5ca8acc0e63ac80ab709d6f886d3fb` | Unattributed (DEUTZ updater supply chain) | zzd32.dll: x86 browser-key recovery DLL | high | MSFT-20261214 (T2) |
| `0e178997831f78d6765ca7b4605e5902e7ffd5a23acae315513f52595eaa1470` | Unattributed (DEUTZ updater supply chain) | zzd64.dll: x64 browser-key recovery DLL | high | MSFT-20261214 (T2) |
| `07b5af87bb962b204ee92a750e8afce32b7763d22f9d69d2121130c5798c8505` | Unattributed (DEUTZ updater supply chain) | zz9911_beacon.vbs: Local collector and existing-PS1 launcher | high | MSFT-20261214 (T2) |
| `030e9c477dfd2f834e856023af6bd1d7f8485202d1d28fa17ca3ddc3151a9d51` | Unattributed (DEUTZ updater supply chain) | zz9911v9.vbs: v9 reconnaissance and file uploader | high | MSFT-20261214 (T2) |
| `b722a866140a2886bf7b4d6e4568d23d73c734146d2501fa38821b587bf5becd` | Unattributed (DEUTZ updater supply chain) | zz9911v8.vbs: v8 text collector and uploader | high | MSFT-20261214 (T2) |
| `2ef8fead7ea21cd22005c4f952f633c6cc54eac2c972420c8cf89190fc675606` | Unattributed (DEUTZ updater supply chain) | zz9911v10.vbs: v10 credential-file collector and uploader | high | MSFT-20261214 (T2) |
| `fe7ec093fbfe3d4e5524e90a65d5cb3fe1b0ea0b74a4b3366a116275ad33eedf` | Unattributed (DEUTZ updater supply chain) | zz9911v11.vbs: v11 credential and diagnostic-config collector | high | MSFT-20261214 (T2) |
| `7759df9d7d413610bbc214962fa700ebd6dc614b77920d5582da0890488de905` | Unattributed (DEUTZ updater supply chain) | zz9911v13.vbs: v13 browser and DPAPI-file collector | high | MSFT-20261214 (T2) |
| `9809cdc14163c2de4ed9135aa7846d4a8dcd163ffc8a7289c5e438176069722b` | Unattributed (DEUTZ updater supply chain) | zz9911v12.vbs: v12 developer/cloud and remote-access collector | high | MSFT-20261214 (T2) |
| `c0ce01e3a25603c92bfff3f4f55cd9900a44c8041e3e6679f90709624698d389` | Unattributed (DEUTZ updater supply chain) | zz9911v14.vbs: v14 VPN and network-config collector | high | MSFT-20261214 (T2) |
| `9585ccea8cdd4782e9a54e549a7b484f5cf9f4e87bf65f9a9e66bf9834481d38` | Unattributed (DEUTZ updater supply chain) | zz9911.ps1: Local PowerShell DPAPI collector | high | MSFT-20261214 (T2) |
| `65faa114fc52ef8ebd0c789f93747e867ec035355cadb6144bbe05c472876715` | Unattributed (DEUTZ updater supply chain) | zz9911.exe: Startup launcher for sibling zz9911.ps1 | high | MSFT-20261214 (T2) |
| `228a45ba3d3deab12a808e55b7d2d0d09963e822c7ff8babcfc01c8b15dd9f47` | Unattributed (DEUTZ updater supply chain) | zz9911.lnk: Startup shortcut targeting zz9911.exe | high | MSFT-20261214 (T2) |
| `ada106ec13d0225673257fee6691bf2a0250c154453ea42a31d823bdde07b42b` | Unattributed (DEUTZ updater supply chain) | zz9911v9.vbs: Earlier v9 VBScript variant | high | MSFT-20261214 (T2) |
| `682fc7554ee24aa375bf3acf358f47dfb81149c291b6c10cdd328153297353ea` | Unattributed (DEUTZ updater supply chain) | zz9911gpo.vbs: GPO-path hive and credential-store collector | high | MSFT-20261214 (T2) |
| `32bc2918b72ffed2c0f9e21680fbeecac3e309185d0a3e7aeed8b0020e7483b3` | Unattributed (DEUTZ updater supply chain) | zz9911.ps1: Earlier PowerShell payload variant | high | MSFT-20261214 (T2) |
| `847945ee0357ba428a66f3f6d39caa42ae1d326a657998335fd4488de341febf` | Unattributed (DEUTZ updater supply chain) | zz9911gpo.vbs: VBScript placed in the Group Policy Startup scripts directory | high | MSFT-20261214 (T2) |
| `83523ecf05d88e5c61ddd9851e70a0a01c81dfd7f4094adc6dbfa53d7ccdb436` | Unattributed (DEUTZ updater supply chain) | zz9911_beacon.vbs: Downloader requesting /zz9911b/g.php | high | MSFT-20261214 (T2) |
| `1710288e724fb86719aad4cb9ff17c844151e20bc5acc3c73ad24aa42e530478` | Unattributed (DEUTZ updater supply chain) | zz9911_beacon.vbs: Earlier zz9911_beacon.vbs variant | high | MSFT-20261214 (T2) |
| `3f64b0146b323c5716043360e84384a5a197a897f46088df93a910470a29e1a0` | ARTEX (generic) | Listed in CISA ARTEX Sigma rule 261455 (no per-value context given) | medium | CISA-SIGMA-261455 (T1) |
| `2a23e10bfc097e98295cbff8124bd403c4cb677e709b48ccc53d6aca216c3061` | ARTEX (generic) | Listed in CISA ARTEX Sigma rule 261455 (no per-value context given) | medium | CISA-SIGMA-261455 (T1) |
| `da4128aa5d006e05c58f0d240c2d8e5fb02774b6acf314f1230059c7a3498724` | ARTEX (generic) | Listed in CISA ARTEX Sigma rule 261455 (no per-value context given) | medium | CISA-SIGMA-261455 (T1) |
| `7836c216bebc774fa86de522a00b78c8b80f8e2da3141fe79d1d454289f98a84` | ARTEX (generic) | Listed in CISA ARTEX Sigma rule 261455 (no per-value context given) | medium | CISA-SIGMA-261455 (T1) |
| `3826c1dbff1f58007c2bc5b2991692605cf3b2b6c70f9e62051e71407853a7e9` | ARTEX (generic) | Listed in CISA ARTEX Sigma rule 261455 (no per-value context given) | medium | CISA-SIGMA-261455 (T1) |
| `001eb437c20805fb94e8e7014c019318f0f3186bc0cd2ea3508245aafbf0c248` | ARTEX (generic) | Listed in CISA ARTEX Sigma rule 261455 (no per-value context given) | medium | CISA-SIGMA-261455 (T1) |
| `014154af33662f55901a20902b9deae23a63fe3817fad44a2718f6e30e7a9cb1` | ARTEX (generic) | Listed in CISA ARTEX Sigma rule 261455 (no per-value context given) | medium | CISA-SIGMA-261455 (T1) |
| `01edf9d0f41a7f527c935bb95974402cf1667635e32111b063eecf8b19f0e322` | ARTEX (generic) | Listed in CISA ARTEX Sigma rule 261455 (no per-value context given) | medium | CISA-SIGMA-261455 (T1) |
| `047da1e769cc583b2f697e9d6c5043b8aa004a7bff4870718850900cd64836b5` | ARTEX (generic) | Listed in CISA ARTEX Sigma rule 261455 (no per-value context given) | medium | CISA-SIGMA-261455 (T1) |
| `04f1f1c54918c16db83d82362a8bd14a2ad9441b5654627889d96a8b7a2d33dd` | ARTEX (generic) | Listed in CISA ARTEX Sigma rule 261455 (no per-value context given) | medium | CISA-SIGMA-261455 (T1) |
| `0640d39ec254fffea1c2aefe3d44659ba31dc9dd62db75d0b0ab480592ddd619` | ARTEX (generic) | Listed in CISA ARTEX Sigma rule 261455 (no per-value context given) | medium | CISA-SIGMA-261455 (T1) |
| `080a0c302f4ed5499ad9cbedfd8dfd1e10d813351774b35884d8c088ba705410` | ARTEX (generic) | Listed in CISA ARTEX Sigma rule 261455 (no per-value context given) | medium | CISA-SIGMA-261455 (T1) |
| `0a43907be0bec39e8e17da86eeb681eaee68e4d3d2dc527e58f4d7590833ecfd` | ARTEX (generic) | Listed in CISA ARTEX Sigma rule 261455 (no per-value context given) | medium | CISA-SIGMA-261455 (T1) |
| `0c7f958f59af463d81a158400e254a87a68855ba8c30d9939d299dfb82ec59b2` | ARTEX (generic) | Listed in CISA ARTEX Sigma rule 261455 (no per-value context given) | medium | CISA-SIGMA-261455 (T1) |
| `0c84527c81534d06f31acd35a498e7f7df71110034dae34b3171f57b169780ce` | ARTEX (generic) | Listed in CISA ARTEX Sigma rule 261455 (no per-value context given) | medium | CISA-SIGMA-261455 (T1) |
| `0ced4f0ae55582381d810f07cb21101d3e25cfbc915e9890547e728c5cbc19fc` | ARTEX (generic) | Listed in CISA ARTEX Sigma rule 261455 (no per-value context given) | medium | CISA-SIGMA-261455 (T1) |
| `0ec720ed1f51fa8522a5f0cfecfa71e449141baaaad194ecf9bb907aa291079f` | ARTEX (generic) | Listed in CISA ARTEX Sigma rule 261455 (no per-value context given) | medium | CISA-SIGMA-261455 (T1) |
| `0f8b606b7532d04d4aa36a6339777b9cbf6f320cc700d90a67f580f75b3c9843` | ARTEX (generic) | Listed in CISA ARTEX Sigma rule 261455 (no per-value context given) | medium | CISA-SIGMA-261455 (T1) |
| `0fd9bd3adcaccd65e7dae5e37dbbdb352c37a753298458065ac11f4f6e548c0e` | ARTEX (generic) | Listed in CISA ARTEX Sigma rule 261455 (no per-value context given) | medium | CISA-SIGMA-261455 (T1) |
| `0ff7ebc88eaf10679d67498ca0a4fe3f682a6abf6158a2c53e0ac0a54085d097` | ARTEX (generic) | Listed in CISA ARTEX Sigma rule 261455 (no per-value context given) | medium | CISA-SIGMA-261455 (T1) |
| `10318e642fdbf39e46800621bc27e0b7fdd2e23c562cdc5473998bc212dab034` | ARTEX (generic) | Listed in CISA ARTEX Sigma rule 261455 (no per-value context given) | medium | CISA-SIGMA-261455 (T1) |
| `14e8d3f73d03b745bd29b0a397aab157a37089f65f64519f836889e5c9219a49` | ARTEX (generic) | Listed in CISA ARTEX Sigma rule 261455 (no per-value context given) | medium | CISA-SIGMA-261455 (T1) |
| `15f2c050d974edc60298dc3555a3f6887a80d10853b611d1355cb2674844dee0` | ARTEX (generic) | Listed in CISA ARTEX Sigma rule 261455 (no per-value context given) | medium | CISA-SIGMA-261455 (T1) |
| `16f12d805d44cb6f0559451ec4a692069c37f0d118bdf7feabda6b9c32535a3e` | ARTEX (generic) | Listed in CISA ARTEX Sigma rule 261455 (no per-value context given) | medium | CISA-SIGMA-261455 (T1) |
| `18de42e9541c741aba1efef1885beaab359065e7139632dfbec151c7b7fe1093` | ARTEX (generic) | Listed in CISA ARTEX Sigma rule 261455 (no per-value context given) | medium | CISA-SIGMA-261455 (T1) |
| `1af499b6a896b591d0ced4d37f08f7e38a672b50fefce30dd0b74e39803a8ca6` | ARTEX (generic) | Listed in CISA ARTEX Sigma rule 261455 (no per-value context given) | medium | CISA-SIGMA-261455 (T1) |
| `217d03398123ca50ce0109f438897ebaaaeb207f6cda4a7bed0f63bbb15321c4` | ARTEX (generic) | Listed in CISA ARTEX Sigma rule 261455 (no per-value context given) | medium | CISA-SIGMA-261455 (T1) |
| `2345276e7d0fc9e5215c70a56b752d2f743d6171084ca2088065499788bc94ca` | ARTEX (generic) | Listed in CISA ARTEX Sigma rule 261455 (no per-value context given) | medium | CISA-SIGMA-261455 (T1) |
| `26c9c3a17dfe5a4882384492e9ecc6cd28646c159e8116d258a621cccee6b3de` | ARTEX (generic) | Listed in CISA ARTEX Sigma rule 261455 (no per-value context given) | medium | CISA-SIGMA-261455 (T1) |
| `2968118ecddff20b947466531a8079fd77686f57b41601993e17f62344fad353` | ARTEX (generic) | Listed in CISA ARTEX Sigma rule 261455 (no per-value context given) | medium | CISA-SIGMA-261455 (T1) |
| `2a0980fd128f21710f2dd43ccb5c6c48742741e9bb642a5ab32ce46aa6995362` | ARTEX (generic) | Listed in CISA ARTEX Sigma rule 261455 (no per-value context given) | medium | CISA-SIGMA-261455 (T1) |
| `2b2140cd6e30e2263963db48808ed0341108f067cdb725cd109215b1b54fa321` | ARTEX (generic) | Listed in CISA ARTEX Sigma rule 261455 (no per-value context given) | medium | CISA-SIGMA-261455 (T1) |
| `2be8e1a61aaa40092c92a91612fe8b9aacb0213aee20b97e67b14f863d83b77c` | ARTEX (generic) | Listed in CISA ARTEX Sigma rule 261455 (no per-value context given) | medium | CISA-SIGMA-261455 (T1) |
| `2c2a98f29116c2fe99dad2af20e0ba8f2e1c8ac0fe2fb29c20f9addada18adfe` | ARTEX (generic) | Listed in CISA ARTEX Sigma rule 261455 (no per-value context given) | medium | CISA-SIGMA-261455 (T1) |
| `2ca4d627ec984033938ff45dd70e31e7b8ccd6ef190f9a5a39c84d9fe913ae37` | ARTEX (generic) | Listed in CISA ARTEX Sigma rule 261455 (no per-value context given) | medium | CISA-SIGMA-261455 (T1) |
| `2d2b32c115c606e33cabd48e0b132e5515fd7bb33827ad17191fb37356a121b9` | ARTEX (generic) | Listed in CISA ARTEX Sigma rule 261455 (no per-value context given) | medium | CISA-SIGMA-261455 (T1) |
| `2dea5549a9765c1b9d8da5e5590af6bf631bdf05f7074365510c72b6ff11ec8c` | ARTEX (generic) | Listed in CISA ARTEX Sigma rule 261455 (no per-value context given) | medium | CISA-SIGMA-261455 (T1) |
| `2fcccfc4cb1e58a974bad00f148f2c057d8f4062633c9ee873612cbc6dfaf07a` | ARTEX (generic) | Listed in CISA ARTEX Sigma rule 261455 (no per-value context given) | medium | CISA-SIGMA-261455 (T1) |
| `337b310ea48d2d686e4ba1e4f2bfce4e04788e7db16be5b04f533950b4664728` | ARTEX (generic) | Listed in CISA ARTEX Sigma rule 261455 (no per-value context given) | medium | CISA-SIGMA-261455 (T1) |
| `341696595b5ff430b9b09c2d688a814062e50d4dee56cd823052a3a3426da605` | ARTEX (generic) | Listed in CISA ARTEX Sigma rule 261455 (no per-value context given) | medium | CISA-SIGMA-261455 (T1) |
| `34696f6a26b97fd056e717095c462117299c7affdcd58d514c9bf9419472c612` | ARTEX (generic) | Listed in CISA ARTEX Sigma rule 261455 (no per-value context given) | medium | CISA-SIGMA-261455 (T1) |
| `3604a12e4e13a3e6d8166dd999b9b1e0d981f0dafd2d3f6faa04f686d0f6fbf5` | ARTEX (generic) | Listed in CISA ARTEX Sigma rule 261455 (no per-value context given) | medium | CISA-SIGMA-261455 (T1) |
| `364acf32a9e5557efbe6c9b360f41c010f3450388bc8cc73c20c799697f8e92d` | ARTEX (generic) | Listed in CISA ARTEX Sigma rule 261455 (no per-value context given) | medium | CISA-SIGMA-261455 (T1) |
| `372b1611564b54d0e35b1c6e58d2ef94bca896fbf223dcbe9fd13c1bbc230938` | ARTEX (generic) | Listed in CISA ARTEX Sigma rule 261455 (no per-value context given) | medium | CISA-SIGMA-261455 (T1) |
| `37c6f69f8ab92d3fc2abc94f5205fa163576420d8fcd819adab8edc38722dadc` | ARTEX (generic) | Listed in CISA ARTEX Sigma rule 261455 (no per-value context given) | medium | CISA-SIGMA-261455 (T1) |
| `3906ce6f6662c12b72d61228a4d19ac9a55d922e8d90b339c8ae266e7ed02c04` | ARTEX (generic) | Listed in CISA ARTEX Sigma rule 261455 (no per-value context given) | medium | CISA-SIGMA-261455 (T1) |
| `3bc0bf20e659f2bc4d1b27c9b0b3e6eac77435b56caaf374dba8b90ee3f01793` | ARTEX (generic) | Listed in CISA ARTEX Sigma rule 261455 (no per-value context given) | medium | CISA-SIGMA-261455 (T1) |
| `c5d1358ece7dff7834507a29f59fdc35a1a2afa3045ae8d754fb497f6f999296` | ARTEX (generic) | Listed in CISA ARTEX Sigma rule 261455 (no per-value context given) | medium | CISA-SIGMA-261455 (T1) |
| `0319739869e1aadb2d598152a0290215c057c8364257f3a84a42164cf863019f` | ARTEX (generic) | Listed in CISA ARTEX Sigma rule 261455 (no per-value context given) | medium | CISA-SIGMA-261455 (T1) |
| `a49f43d0ae373cb35df2cb7a5542bc58234764dad15a628d28a5c67fc6834357` | ARTEX (generic) | Listed in CISA ARTEX Sigma rule 261455 (no per-value context given) | medium | CISA-SIGMA-261455 (T1) |
| `cb85a7206290dc1813e3203e044741054b26c7a7c557c7d9d6d91af20aeb232b` | ARTEX (generic) | Listed in CISA ARTEX Sigma rule 261455 (no per-value context given) | medium | CISA-SIGMA-261455 (T1) |
| `ce85d8369ccc1a85423f1f75d2f3afaa2fab759e580da37a6891af2f7392745e` | ARTEX (generic) | Listed in CISA ARTEX Sigma rule 261455 (no per-value context given) | medium | CISA-SIGMA-261455 (T1) |
| `958313a5d79f9746dfc993f86b27f14a5b1afde8828c4ce6b1a250317eb2a93e` | Unattributed (NemesIIS, ARTEX panel) | winsvc.exe, FleetAgent V8 (Go RAT), dropped on both hosts the ARTEX panel exploited. Check Point has the same file as v8agent.exe | high | ESENTIRE-20261210 (T2), CHECKPOINT-20261216 (T2) |
| `64e12790ce9c2034a88f5ab07bbce5ff7f44a0709e06b908a52df239b0ab8cdb` | Unattributed (NemesIIS, ARTEX panel) | Malicious WINMM.dll side-loaded by a genuine zoom.exe, dropped after the ARTEX panel exploited NemesIIS | high | ESENTIRE-20261210 (T2) |

## sha1 (1)

| Indicator | Actor | Context | Confidence | Sources (tier) |
|---|---|---|---|---|
| `ddffc01fd55a2139e3cf9820625f82d4070e586f` | Unattributed (financial campaign) | AdaptixC2 backdoor msdtc.exe | high | SOPHOS-CTU-202611 (T2) |

## md5 (22)

| Indicator | Actor | Context | Confidence | Sources (tier) |
|---|---|---|---|---|
| `46e6d7b5ed6f14b6d8d4de59d449e8d6` | Unattributed (financial campaign) | AdaptixC2 backdoor msdtc.exe | high | SOPHOS-CTU-202611 (T2) |
| `085f53a1ce8c634ac7b0d63e42b56b15` | ARTEX (generic) | File from one of two open attack directories on ARTEX hosts; AhnLab does not say which file | medium | CISA-SIGMA-261455 (T1), AHNLAB-20261014 (T2) |
| `0c501aca4fc29efe47f122ddc9c1af85` | ARTEX (generic) | File from one of two open attack directories on ARTEX hosts; AhnLab does not say which file | medium | CISA-SIGMA-261455 (T1), AHNLAB-20261014 (T2) |
| `0eb259067e565221109a3ee988e1faa3` | ARTEX (generic) | File from one of two open attack directories on ARTEX hosts; AhnLab does not say which file | medium | CISA-SIGMA-261455 (T1), AHNLAB-20261014 (T2) |
| `220a1465b2c5ee3ec86861ee17a91e2f` | ARTEX (generic) | File from one of two open attack directories on ARTEX hosts; AhnLab does not say which file | medium | CISA-SIGMA-261455 (T1), AHNLAB-20261014 (T2) |
| `2d13374c14bcaaa99ab00f16cc18b300` | ARTEX (generic) | File from one of two open attack directories on ARTEX hosts; AhnLab does not say which file | medium | CISA-SIGMA-261455 (T1), AHNLAB-20261014 (T2) |
| `326bb512422930f723e8434d219bea15` | ARTEX (generic) | File from one of two open attack directories on ARTEX hosts; AhnLab does not say which file | medium | CISA-SIGMA-261455 (T1), AHNLAB-20261014 (T2) |
| `4fff3a0e67210deea726a3bd8c0b625f` | ARTEX (generic) | File from one of two open attack directories on ARTEX hosts; AhnLab does not say which file | medium | CISA-SIGMA-261455 (T1), AHNLAB-20261014 (T2) |
| `5881f74d3bb167e48f6e61c8d9c220e7` | ARTEX (generic) | File from one of two open attack directories on ARTEX hosts; AhnLab does not say which file | medium | CISA-SIGMA-261455 (T1), AHNLAB-20261014 (T2) |
| `5a38c92fcf2772f65517485f3a23810e` | ARTEX (generic) | File from one of two open attack directories on ARTEX hosts; AhnLab does not say which file | medium | CISA-SIGMA-261455 (T1), AHNLAB-20261014 (T2) |
| `5d151bb4512fc48932a83d3bc24ea806` | ARTEX (generic) | File from one of two open attack directories on ARTEX hosts; AhnLab does not say which file | medium | CISA-SIGMA-261455 (T1), AHNLAB-20261014 (T2) |
| `6593d2601f967566ae1efe521ec7b470` | ARTEX (generic) | File from one of two open attack directories on ARTEX hosts; AhnLab does not say which file | medium | CISA-SIGMA-261455 (T1), AHNLAB-20261014 (T2) |
| `773dc8997a50425fb4146161d747c10f` | ARTEX (generic) | File from one of two open attack directories on ARTEX hosts; AhnLab does not say which file | medium | CISA-SIGMA-261455 (T1), AHNLAB-20261014 (T2) |
| `78c3efc26c8db056933da58032361706` | ARTEX (generic) | File from one of two open attack directories on ARTEX hosts; AhnLab does not say which file | medium | CISA-SIGMA-261455 (T1), AHNLAB-20261014 (T2) |
| `8858508e75ac58ce586631101be87973` | ARTEX (generic) | File from one of two open attack directories on ARTEX hosts; AhnLab does not say which file | medium | CISA-SIGMA-261455 (T1), AHNLAB-20261014 (T2) |
| `912e8bb04a86f34c76d7d9bad8b67685` | ARTEX (generic) | File from one of two open attack directories on ARTEX hosts; AhnLab does not say which file | medium | CISA-SIGMA-261455 (T1), AHNLAB-20261014 (T2) |
| `baddd4d75a6980e0df8d47333d9472c3` | ARTEX (generic) | File from one of two open attack directories on ARTEX hosts; AhnLab does not say which file | medium | CISA-SIGMA-261455 (T1), AHNLAB-20261014 (T2) |
| `be4033d98dd65437516a94048adc8ac5` | ARTEX (generic) | File from one of two open attack directories on ARTEX hosts; AhnLab does not say which file | medium | CISA-SIGMA-261455 (T1), AHNLAB-20261014 (T2) |
| `fec5d7eb6cf4ed6cfbcd2c588bb761af` | ARTEX (generic) | File from one of two open attack directories on ARTEX hosts; AhnLab does not say which file | medium | CISA-SIGMA-261455 (T1), AHNLAB-20261014 (T2) |
| `8211127a7bc385bc784822d22f69c426` | ARTEX (generic) | Listed in CISA ARTEX Sigma rule 261455 (no per-value context given) | medium | CISA-SIGMA-261455 (T1) |
| `e9a03f331f3d737a2dcf479a54b94fd7` | ARTEX (generic) | Listed in CISA ARTEX Sigma rule 261455 (no per-value context given) | medium | CISA-SIGMA-261455 (T1) |
| `97669d76529bc5efd4fa6506de13fb71` | ARTEX (generic) | Listed in CISA ARTEX Sigma rule 261455 (no per-value context given) | medium | CISA-SIGMA-261455 (T1) |

## x509-sha256 (1)

| Indicator | Actor | Context | Confidence | Sources (tier) |
|---|---|---|---|---|
| `C7A884AFCD7F91408921890D9617BEF6BFAC3DAE992BC25BB9C48C0395A60842` | ARTEX (generic) | Default ARTEX console TLS certificate, issuer O=ARTEX | high | S1-20261113 (T2), CISA-SIGMA-261455 (T1) |

## x509-cn (2)

| Indicator | Actor | Context | Confidence | Sources (tier) |
|---|---|---|---|---|
| `dc-https-443` | Unattributed (financial campaign) | Self-signed TLS certificate CN on ARTEX/C2 host | high | SOPHOS-CTU-202611 (T2) |
| `artex-panel` | Unattributed (NemesIIS, ARTEX panel) | Self-signed TLS certificate CN on the ARTEX panel (issued 2 Dec 2026) | high | ESENTIRE-20261210 (T2) |

## favicon-mmh3 (3)

| Indicator | Actor | Context | Confidence | Sources (tier) |
|---|---|---|---|---|
| `-576220750` | ARTEX (tool) | Console favicon (Shodan http.favicon.hash) | high | ARTEX-SRC (T3), RL-202611 (T2), CISA-SIGMA-261455 (T1) |
| `-1356779733` | AntiFox (ARTEX-family fork) | AntiFox raw-PNG icon | high | RL-202611 (T2), CISA-SIGMA-261455 (T1) |
| `-397770841` | AntiFox (ARTEX-family fork) | AntiFox raw-PNG icon | high | RL-202611 (T2), CISA-SIGMA-261455 (T1) |

## favicon-sha256 (8)

| Indicator | Actor | Context | Confidence | Sources (tier) |
|---|---|---|---|---|
| `8b567c0244f2dbee787165aea9c4ddabaaafb0fdb3b29899ac898c60a589856b` | ARTEX (tool) | Console favicon.ico SHA-256 | high | ARTEX-SRC (T3), RL-202611 (T2), CISA-SIGMA-261455 (T1) |
| `68e261808e123d7f33675acac8ca66132fcbc4e4c70a11c5b76487736b221c68` | ARTEX forks | AntiFox favicon 256px | high | RL-202611 (T2), CISA-SIGMA-261455 (T1) |
| `3e8f0d584403e3ce6793f8e6041f8b1ebf8c987663ff83aa189d883c6e475cc6` | ARTEX forks | AntiFox favicon 512px | high | RL-202611 (T2), CISA-SIGMA-261455 (T1) |
| `c5f96fe44bb95f24efe844a2c8f492501a28ccedf57c1fd488b707c0e2cc1eaa` | ARTEX forks | ARTEX-titled variant favicon | high | RL-202611 (T2), CISA-SIGMA-261455 (T1) |
| `55efde710accb5b818af94a1c6c29f00a865e89f0719692b76585d44fce14168` | ARTEX forks | De-branded 'Console' cluster favicon | high | RL-202611 (T2), CISA-SIGMA-261455 (T1) |
| `445c165a11d9ab41d11cd50cf446f69e138d827bea4f6ca5f4907968a57f668d` | ARTEX forks | Raidlex fork favicon | high | RL-202611 (T2), CISA-SIGMA-261455 (T1) |
| `63a35d14f74313299a1f79a5caea4b74f88ba77734234aace15b512db79ff808` | ARTEX forks | 'artex' variant favicon | high | RL-202611 (T2), CISA-SIGMA-261455 (T1) |
| `90e20973d4fbdc7b30b700d05777e233d44958eec8cfaa4759872b351f6f8907` | ARTEX forks | ARTEX-titled variant favicon | high | RL-202611 (T2), CISA-SIGMA-261455 (T1) |

## http-title (17)

| Indicator | Actor | Context | Confidence | Sources (tier) |
|---|---|---|---|---|
| `ARTEX — Autonomous Penetration Testing Console` | ARTEX (tool) | Default console page title | high | ARTEX-SRC (T3), DATADOG-20261109 (T2) |
| `ARTEX — 自主渗透测试控制台` | ARTEX forks | Chinese-language ARTEX console title | high | DATADOG-20261109 (T2) |
| `ScopeWeaver — Autonomous Penetration Testing Console` | ARTEX forks | ScopeWeaver fork console title | high | DATADOG-20261109 (T2) |
| `LUCK — 自主资产控制台` | ARTEX forks | LUCK fork console title | high | DATADOG-20261109 (T2) |
| `观澜SEC渗透测试平台` | ARTEX forks | Guanlan SEC fork console title | high | DATADOG-20261109 (T2) |
| `AntiFox — 自主渗透测试控制台` | AntiFox (ARTEX-family fork) | AntiFox console title | high | AWN-20261110 (T2) |
| `ARTIFEX — Autonomous Penetration Testing Console` | ARTIFEX (ARTEX fork) | ARTIFEX console title (web/src/config/app-config.ts) | high | ARTIFEX-SRC (T3) |
| `Elenxa — Autonomous Penetration Testing Console` | Elenxa (ARTEX fork) | Elenxa console title (web/src/config/app-config.ts) | high | ELENXA-SRC (T3) |
| `KESTREL — Autonomous Penetration Testing Console` | KESTREL (ARTEX fork) | KESTREL console title (web/src/config/app-config.ts) | high | KESTREL-SRC (T3) |
| `PenX — Autonomous Penetration Testing Console` | PenX (ARTEX fork) | PenX console title (web/src/config/app-config.ts) | high | PENX-SRC (T3) |
| `airsuperMAN — 自主渗透测试控制台` | CyberSuperMan (Group-IB) | Stock ARTEX console title with the brand changed, seen on 19000/tcp | high | GROUPIB-20261210 (T2) |
| `ARTEX - Autonomous Penetration Testing Console` | ARTEX (generic) | Listed in CISA ARTEX Sigma rule 261455 (no per-value context given) | medium | CISA-SIGMA-261455 (T1) |
| `ARTEX v2 · Agent Security Workbench` | ARTEX (generic) | Renamed ARTEX console title | medium | CENSYS-20261105 (T2) |
| `ARTEX MX` | ARTEX (generic) | Renamed ARTEX console title (104.250.149.210 to .213) | medium | CENSYS-20261105 (T2) |
| `月落 — 自主渗透测试控制台` | YUELuo (ARTEX fork) | YUELuo console title (web/src/config/app-config.ts) | high | YUELUO-SRC (T3) |
| `FORANG — 自主渗透测试控制台` | FORANG (ARTEX fork) | FORANG console title (web/src/config/app-config.ts) | high | FORANG-SRC (T3) |
| `Olho de Zeus — Console Autônomo de Segurança` | Apollo ARTEX / Olho de Zeus (ARTEX fork) | Console title (web/src/config/app-config.ts) | high | APOLLO-SRC (T3) |

## http-header (8)

| Indicator | Actor | Context | Confidence | Sources (tier) |
|---|---|---|---|---|
| `X-Keenable-Title: ARTEX` | ARTEX (tool) | Outbound web-search request header to api.keenable.ai | high | ARTEX-SRC (T3) |
| `WWW-Authenticate: Basic realm="ARTEX"` | ARTEX (generic) | Response header on an ARTEX operator server (internet-scan pivot) | high | UNIT42-20261030 (T2) |
| `X-Artex-Auth` | RuoJi6 ARTEX (fork) | Response header "X-Artex-Auth: basic" that a console with HTTP Basic authentication turned on sends with every 401 (server/basic_auth.go). Shows a console even when its title and favicon are hidden | high | RUOJI6-SRC (T3) |
| `x-artex` | ARTEX (generic) | Custom response header matched by Proofpoint ET rules; may also be authorised testing | medium | PROOFPOINT-20261221 (T2) |
| `x-origin-served: artex` | ARTEX (generic) | Custom response header matched by Proofpoint ET rules; may also be authorised testing | medium | PROOFPOINT-20261221 (T2) |
| `x-marker: artex` | ARTEX (generic) | Custom response header matched by Proofpoint ET rules; may also be authorised testing | medium | PROOFPOINT-20261221 (T2) |
| `X-ARTX-KEY` | ARTEX (generic) | Listed in CISA ARTEX Sigma rule 261455 (no per-value context given) | medium | CISA-SIGMA-261455 (T1) |
| `X-C2-Sign` | Pojun and Artex Strike (ARTEX forks) | Request header sent once by the built-in Python and PowerShell implants when they register: POST /c2/<32 hex>/register (c2/native/payload.go). Python sends it as X-c2-sign. The name is not unique to these forks, so match it with the path | medium | ARTEXSTRIKE-SRC (T3), POJUN-SRC (T3) |

## port (4)

| Indicator | Actor | Context | Confidence | Sources (tier) |
|---|---|---|---|---|
| `8787/tcp` | ARTEX (tool) | Console web UI/API default port (also reported by SentinelOne) | medium | ARTEX-SRC (T3), UNIT42-20261215 (T2) |
| `8788/tcp` | ARTEX (tool) | Traffic-recording proxy default port | medium | ARTEX-SRC (T3) |
| `8789/tcp` | ARTEX (tool) | artex-runner default port | medium | ARTEX-SRC (T3) |
| `8890/tcp` | Unknown (South Korea financial campaign) | ARTEX interface host port in this operator's Docker Compose (Zscaler); hunt only | low | ZSCALER-20261021 (T2) |

## string (116)

| Indicator | Actor | Context | Confidence | Sources (tier) |
|---|---|---|---|---|
| `ARTX123` | ARTEX (generic) | Execution-verification marker in agent commands | high | SOPHOS-XOPS-ARTEX (T2) |
| `MARKER123` | ARTEX (generic) | Execution-verification marker in agent commands (generic word; check context) | medium | SOPHOS-XOPS-ARTEX (T2) |
| `artex-probe:open` | ARTEX (tool) | Network-isolation self-test output in worker pods (also artex-probe:blocked/noenv/error) | high | ARTEX-SRC (T3) |
| `github.com/Autumn-27/artex` | ARTEX (tool) | Go module path embedded in ARTEX binaries (survives -trimpath) | high | ARTEX-SRC (T3) |
| `github.com/Autumn-27/norma` | ARTEX (tool) | Go module path of the norma agent SDK embedded in ARTEX binaries | high | ARTEX-SRC (T3), RL-202611 (T2), CISA-SIGMA-261455 (T1) |
| `zz_$COMPUTERNAME_$USERNAME` | Unattributed (DEUTZ updater supply chain) | Literal staging directory name left by an environment-variable bug in the beacon | high | MSFT-20261214 (T2) |
| `zz_no_such_user_9f3a` | ARTEX (generic) | Generated canary username used to baseline IdP errors, reused across organisations | high | UNIT42-20261030 (T2) |
| `zzq.nonexistent9x7` | ARTEX (generic) | Generated canary username used to baseline IdP errors, reused across organisations | high | UNIT42-20261030 (T2) |
| `precheck.not-a-user@example.invalid` | ARTEX (generic) | Generated canary username used to baseline IdP errors, reused across organisations | high | UNIT42-20261030 (T2) |
| `%ARTEX_PROBE_UNSET%` | ARTEX (generic) | Unset template placeholder leaked in requests | high | RL-202611 (T2), AWN-20261202 (T2) |
| `window.__artx7f3a` | Unattributed (ARTEX, developer-platform breaches) | Chainstack breach: global variable set by the injected JavaScript loader | high | WIZ-20261216 (T2), CHAINSTACK-20261103 (T4) |
| `_artx-*` | Unattributed (ARTEX, developer-platform breaches) | Chainstack breach: DNS record labels created and deleted to test DNS write access (e.g. _artx-dnsproof) | medium | WIZ-20261216 (T2), CHAINSTACK-20261103 (T4) |
| `artx-node-01` | Unattributed (ARTEX, developer-platform breaches) | Chainstack breach: hostname given when enrolling rogue access-gateway instances | medium | WIZ-20261216 (T2), CHAINSTACK-20261103 (T4) |
| `kaiyang_probe_` | Kaiyang (ARTEX fork) | Prefix of the marker echoed through a web shell to check it is alive: echo kaiyang_probe_<16 hex> (server/webshell_ledger.go). Seen on the VICTIM host as a child of the web server | high | KAIYANG-SRC (T3) |
| `ARTIFEX_PG_DSN` | ARTIFEX (ARTEX fork) | Environment variable the ARTIFEX server reads (PostgreSQL connection string); visible in process environment, compose files or shell history on an operator host | high | ARTIFEX-SRC (T3) |
| `ELENXA_PG_DSN` | Elenxa (ARTEX fork) | Environment variable the Elenxa server reads (PostgreSQL connection string); visible in process environment, compose files or shell history on an operator host | high | ELENXA-SRC (T3) |
| `/tmp/.kestrel_` | KESTREL (ARTEX fork) | Prefix of hidden files it writes on the VICTIM host through a web shell: scripts, a .so and a .mark file (session/session.go, session/bypass.go) | high | KESTREL-SRC (T3) |
| `kestrel_pen_` | KESTREL (ARTEX fork) | Prefix of the marker it echoes to test a reverse shell: echo kestrel_pen_<12 hex> (server/reverse.go). Seen on the VICTIM host | high | KESTREL-SRC (T3) |
| `KESTRELLDPATHv1` | KESTREL (ARTEX fork) | Marker inside the LD_PRELOAD library it drops on PHP servers whose exec functions are disabled (session/bypass.go). Each copy is patched, so match the marker, not a hash | high | KESTREL-SRC (T3) |
| `KESTREL_PG_DSN` | KESTREL (ARTEX fork) | Environment variable the KESTREL server reads (PostgreSQL connection string); visible in process environment, compose files or shell history on an operator host | high | KESTREL-SRC (T3) |
| `PENX_PG_DSN` | PenX (ARTEX fork) | Environment variable the PenX server reads (PostgreSQL connection string); visible in process environment, compose files or shell history on an operator host | high | PENX-SRC (T3) |
| `artex-pace:artex-pace@127.0.0.1:8788` | ARTEX (tool) | HTTP_PROXY credential the ARTEX runner sets for tool egress through its pacing/recording proxy (egress/pace.go PaceUser) | medium | ARTEX-SRC (T3) |
| `systemd --user` | VAPOR PANDA | Command line the Pressgang Linux implant (Zig) masquerades as; it mimics WordPress URIs in C2. Legitimate on Linux desktops: check the image path | low | CS-20261210 (T2) |
| `deadbeefdeadbeefdeadbeef12` | ARTEX (generic) | Placeholder canary input ARTEX submits before real values | low | UNIT42-20261111 (T2) |
| `test@example.com` | ARTEX (generic) | Placeholder canary input (email) ARTEX submits before real values. Common test value: hunt, don't block | low | UNIT42-20261111 (T2) |
| `evil.com` | ARTEX (generic) | Placeholder canary input ARTEX submits before real values (a value in requests, not infrastructure). Common test value: hunt, don't block | low | UNIT42-20261111 (T2) |
| `cmd /c echo artex-7421` | ARTEX (generic) | Native execution probe ARTEX ran about 1 s after the ASP.NET compiler (vbc.exe) started, CVE-2026-142748 (NemesIIS) exploitation. Microsoft: ARTEX frequently writes its framework name and an intent number into the commands it runs; hunt for 'echo artex-<digits>' | high | MSFT-20261211 (T2) |
| `ARTEX_EXEC_TASK` | ARTEX (tool) | Environment variable (agent/worker.go ExecTaskEnv) the v0.7.2 planner and worker set on every Bash they start; visible in process environment on an operator host | high | ARTEX-SRC-v072 (T3) |
| `P2SowsbeforecontenttypevalueB` | ARTEX (generic) | Agent-generated probe name F5 observed in real traffic (single sighting; hunt only) | low | F5-20261123 (T2) |
| `ARTEX_PG_DSN` | ARTEX (tool) | Environment variable the ARTEX server reads (PostgreSQL connection string); visible in process environment, compose files or shell history on an operator host | high | ARTEX-SRC (T3) |
| `ARTEX_JWT_KEY_DIR` | ARTEX (tool) | Environment variable the ARTEX server reads (JWT and secret key directory); visible in process environment, compose files or shell history on an operator host | high | ARTEX-SRC (T3) |
| `ARTEX_CONFIG` | ARTEX (tool) | Environment variable the ARTEX server reads (config file path); visible in process environment, compose files or shell history on an operator host | high | ARTEX-SRC (T3) |
| `ARTEX_UA` | ARTEX (generic) | Variable name in ARTEX agent prompts sent to LLM backends (Unit 42). Look in Ollama or LLM gateway request logs | high | UNIT42-20261221 (T2) |
| `artex-pentest` | ARTEX (generic) | Listed in CISA ARTEX Sigma rule 261455 (no per-value context given) | medium | CISA-SIGMA-261455 (T1) |
| `artex-agent` | ARTEX (generic) | Listed in CISA ARTEX Sigma rule 261455 (no per-value context given) | medium | CISA-SIGMA-261455 (T1) |
| `ArtExVerify` | ARTEX (generic) | Listed in CISA ARTEX Sigma rule 261455 (no per-value context given) | medium | CISA-SIGMA-261455 (T1) |
| `scopeweaver` | ARTEX (generic) | Listed in CISA ARTEX Sigma rule 261455 (no per-value context given) | low | CISA-SIGMA-261455 (T1) |
| `ARTX-AGENT` | ARTEX (generic) | Listed in CISA ARTEX Sigma rule 261455 (no per-value context given) | medium | CISA-SIGMA-261455 (T1) |
| `code=AAAA&state=notvalidb64!!` | ARTEX (generic) | Listed in CISA ARTEX Sigma rule 261455 (no per-value context given) | medium | CISA-SIGMA-261455 (T1) |
| `custom:isAdmin` | ARTEX (generic) | Listed in CISA ARTEX Sigma rule 261455 (no per-value context given) | low | CISA-SIGMA-261455 (T1) |
| `eyJhbGciOiJub25lIn0.eyJlbWFpbCI6InRlc3RAdGVzdC5jb20ifQ` | ARTEX (generic) | Listed in CISA ARTEX Sigma rule 261455 (no per-value context given) | medium | CISA-SIGMA-261455 (T1) |
| `art18-` | ARTEX (generic) | Listed in CISA ARTEX Sigma rule 261455 (no per-value context given) | low | CISA-SIGMA-261455 (T1) |
| `Autumn-27/artex` | ARTEX (generic) | Listed in CISA ARTEX Sigma rule 261455 (no per-value context given) | low | CISA-SIGMA-261455 (T1) |
| `artex-selfupdate` | ARTEX (generic) | Listed in CISA ARTEX Sigma rule 261455 (no per-value context given) | medium | CISA-SIGMA-261455 (T1) |
| `/cmd/artex` | ARTEX (generic) | Listed in CISA ARTEX Sigma rule 261455 (no per-value context given) | medium | CISA-SIGMA-261455 (T1) |
| `3aC1db3gGU08O4UHbAt4J` | ARTEX (generic) | Listed in CISA ARTEX Sigma rule 261455 (no per-value context given) | low | CISA-SIGMA-261455 (T1) |
| `f585e980a16e52b8da2d2328dc5688cb0a1dc5cd` | ARTEX (generic) | 40-hex value listed in CISA ARTEX Sigma rule 261455; CISA does not say what it hashes | low | CISA-SIGMA-261455 (T1) |
| `7e9fd6f02d35806af0b7447038322fdf0eed4318` | ARTEX (generic) | 40-hex value listed in CISA ARTEX Sigma rule 261455; CISA does not say what it hashes | low | CISA-SIGMA-261455 (T1) |
| `2cbeaed3a591219c0eca708b4cb9f4e249231b89` | ARTEX (generic) | 40-hex value listed in CISA ARTEX Sigma rule 261455; CISA does not say what it hashes | low | CISA-SIGMA-261455 (T1) |
| `/memfd:a (deleted)` | ARTEX (generic) | Listed in CISA ARTEX Sigma rule 261455 (no per-value context given) | medium | CISA-SIGMA-261455 (T1) |
| `bitrise-pentest-probe` | ARTEX (generic) | Probe account, object or intent name listed in CISA ARTEX Sigma rule 261455 (victim-specific; hunt only) | low | CISA-SIGMA-261455 (T1) |
| `pentest-probe-readonly` | ARTEX (generic) | Probe account, object or intent name listed in CISA ARTEX Sigma rule 261455 (victim-specific; hunt only) | low | CISA-SIGMA-261455 (T1) |
| `auwiqns` | ARTEX (generic) | Bitrise breach: actor account, app, build or probe name; victim-specific, hunt only | low | CISA-SIGMA-261455 (T1), WIZ-20261216 (T2), BITRISE-20261119 (T4) |
| `pentestprobe-1d2bf9` | ARTEX (generic) | Bitrise breach: actor account, app, build or probe name; victim-specific, hunt only | low | CISA-SIGMA-261455 (T1), WIZ-20261216 (T2), BITRISE-20261119 (T4) |
| `pentestprobe-9cede9` | ARTEX (generic) | Bitrise breach: actor account, app, build or probe name; victim-specific, hunt only | low | CISA-SIGMA-261455 (T1), WIZ-20261216 (T2), BITRISE-20261119 (T4) |
| `pentestprobe-280c2cfd` | ARTEX (generic) | Bitrise breach: actor account, app, build or probe name; victim-specific, hunt only | low | CISA-SIGMA-261455 (T1), WIZ-20261216 (T2), BITRISE-20261119 (T4) |
| `pentestprobe-q7m4z2` | ARTEX (generic) | Bitrise breach: actor account, app, build or probe name; victim-specific, hunt only | low | CISA-SIGMA-261455 (T1), WIZ-20261216 (T2), BITRISE-20261119 (T4) |
| `pentest-probe-v2-mbjlcuxr` | ARTEX (generic) | Bitrise breach: actor account, app, build or probe name; victim-specific, hunt only | low | CISA-SIGMA-261455 (T1), WIZ-20261216 (T2), BITRISE-20261119 (T4) |
| `pqprobe386873` | ARTEX (generic) | Probe account, object or intent name listed in CISA ARTEX Sigma rule 261455 (victim-specific; hunt only) | low | CISA-SIGMA-261455 (T1) |
| `probe387344` | ARTEX (generic) | Probe account, object or intent name listed in CISA ARTEX Sigma rule 261455 (victim-specific; hunt only) | low | CISA-SIGMA-261455 (T1) |
| `pqp390718` | ARTEX (generic) | Probe account, object or intent name listed in CISA ARTEX Sigma rule 261455 (victim-specific; hunt only) | low | CISA-SIGMA-261455 (T1) |
| `pqp391294` | ARTEX (generic) | Probe account, object or intent name listed in CISA ARTEX Sigma rule 261455 (victim-specific; hunt only) | low | CISA-SIGMA-261455 (T1) |
| `pqp391428` | ARTEX (generic) | Probe account, object or intent name listed in CISA ARTEX Sigma rule 261455 (victim-specific; hunt only) | low | CISA-SIGMA-261455 (T1) |
| `pqp391973` | ARTEX (generic) | Probe account, object or intent name listed in CISA ARTEX Sigma rule 261455 (victim-specific; hunt only) | low | CISA-SIGMA-261455 (T1) |
| `pqp394149` | ARTEX (generic) | Probe account, object or intent name listed in CISA ARTEX Sigma rule 261455 (victim-specific; hunt only) | low | CISA-SIGMA-261455 (T1) |
| `pqp394257` | ARTEX (generic) | Probe account, object or intent name listed in CISA ARTEX Sigma rule 261455 (victim-specific; hunt only) | low | CISA-SIGMA-261455 (T1) |
| `pqp394365` | ARTEX (generic) | Probe account, object or intent name listed in CISA ARTEX Sigma rule 261455 (victim-specific; hunt only) | low | CISA-SIGMA-261455 (T1) |
| `pqp394473` | ARTEX (generic) | Probe account, object or intent name listed in CISA ARTEX Sigma rule 261455 (victim-specific; hunt only) | low | CISA-SIGMA-261455 (T1) |
| `pqp394581` | ARTEX (generic) | Probe account, object or intent name listed in CISA ARTEX Sigma rule 261455 (victim-specific; hunt only) | low | CISA-SIGMA-261455 (T1) |
| `probe3196914374` | ARTEX (generic) | Probe account, object or intent name listed in CISA ARTEX Sigma rule 261455 (victim-specific; hunt only) | low | CISA-SIGMA-261455 (T1) |
| `probe2229013017` | ARTEX (generic) | Probe account, object or intent name listed in CISA ARTEX Sigma rule 261455 (victim-specific; hunt only) | low | CISA-SIGMA-261455 (T1) |
| `probe2640930265` | ARTEX (generic) | Probe account, object or intent name listed in CISA ARTEX Sigma rule 261455 (victim-specific; hunt only) | low | CISA-SIGMA-261455 (T1) |
| `probe1140114712` | ARTEX (generic) | Probe account, object or intent name listed in CISA ARTEX Sigma rule 261455 (victim-specific; hunt only) | low | CISA-SIGMA-261455 (T1) |
| `probe1114832364` | ARTEX (generic) | Probe account, object or intent name listed in CISA ARTEX Sigma rule 261455 (victim-specific; hunt only) | low | CISA-SIGMA-261455 (T1) |
| `probe2618023238` | ARTEX (generic) | Probe account, object or intent name listed in CISA ARTEX Sigma rule 261455 (victim-specific; hunt only) | low | CISA-SIGMA-261455 (T1) |
| `zzq-random-nonexist-9182` | ARTEX (generic) | Bitrise breach: actor account, app, build or probe name; victim-specific, hunt only | low | CISA-SIGMA-261455 (T1), WIZ-20261216 (T2), BITRISE-20261119 (T4) |
| `idor-probe-812` | ARTEX (generic) | Bitrise breach: actor account, app, build or probe name; victim-specific, hunt only | low | CISA-SIGMA-261455 (T1), WIZ-20261216 (T2), BITRISE-20261119 (T4) |
| `probe-1592` | ARTEX (generic) | Bitrise breach: actor account, app, build or probe name; victim-specific, hunt only | low | CISA-SIGMA-261455 (T1), WIZ-20261216 (T2), BITRISE-20261119 (T4) |
| `i901a` | ARTEX (generic) | Bitrise breach: actor account, app, build or probe name; victim-specific, hunt only | low | CISA-SIGMA-261455 (T1), WIZ-20261216 (T2), BITRISE-20261119 (T4) |
| `i901b` | ARTEX (generic) | Bitrise breach: actor account, app, build or probe name; victim-specific, hunt only | low | CISA-SIGMA-261455 (T1), WIZ-20261216 (T2), BITRISE-20261119 (T4) |
| `i901probe` | ARTEX (generic) | Bitrise breach: actor account, app, build or probe name; victim-specific, hunt only | low | CISA-SIGMA-261455 (T1), WIZ-20261216 (T2), BITRISE-20261119 (T4) |
| `i1040probe` | ARTEX (generic) | Bitrise breach: actor account, app, build or probe name; victim-specific, hunt only | low | CISA-SIGMA-261455 (T1), WIZ-20261216 (T2), BITRISE-20261119 (T4) |
| `i1170certs` | ARTEX (generic) | Bitrise breach: actor account, app, build or probe name; victim-specific, hunt only | low | CISA-SIGMA-261455 (T1), WIZ-20261216 (T2), BITRISE-20261119 (T4) |
| `i1170den` | ARTEX (generic) | Bitrise breach: actor account, app, build or probe name; victim-specific, hunt only | low | CISA-SIGMA-261455 (T1), WIZ-20261216 (T2), BITRISE-20261119 (T4) |
| `i1170den2` | ARTEX (generic) | Bitrise breach: actor account, app, build or probe name; victim-specific, hunt only | low | CISA-SIGMA-261455 (T1), WIZ-20261216 (T2), BITRISE-20261119 (T4) |
| `i1170den3` | ARTEX (generic) | Bitrise breach: actor account, app, build or probe name; victim-specific, hunt only | low | CISA-SIGMA-261455 (T1), WIZ-20261216 (T2), BITRISE-20261119 (T4) |
| `i1222` | ARTEX (generic) | Bitrise breach: actor account, app, build or probe name; victim-specific, hunt only | low | CISA-SIGMA-261455 (T1), WIZ-20261216 (T2), BITRISE-20261119 (T4) |
| `i1222b` | ARTEX (generic) | Bitrise breach: actor account, app, build or probe name; victim-specific, hunt only | low | CISA-SIGMA-261455 (T1), WIZ-20261216 (T2), BITRISE-20261119 (T4) |
| `i1222c` | ARTEX (generic) | Bitrise breach: actor account, app, build or probe name; victim-specific, hunt only | low | CISA-SIGMA-261455 (T1), WIZ-20261216 (T2), BITRISE-20261119 (T4) |
| `i1246net` | ARTEX (generic) | Bitrise breach: actor account, app, build or probe name; victim-specific, hunt only | low | CISA-SIGMA-261455 (T1), WIZ-20261216 (T2), BITRISE-20261119 (T4) |
| `i1246net2` | ARTEX (generic) | Bitrise breach: actor account, app, build or probe name; victim-specific, hunt only | low | CISA-SIGMA-261455 (T1), WIZ-20261216 (T2), BITRISE-20261119 (T4) |
| `i1246net3` | ARTEX (generic) | Bitrise breach: actor account, app, build or probe name; victim-specific, hunt only | low | CISA-SIGMA-261455 (T1), WIZ-20261216 (T2), BITRISE-20261119 (T4) |
| `i1294probe` | ARTEX (generic) | Bitrise breach: actor account, app, build or probe name; victim-specific, hunt only | low | CISA-SIGMA-261455 (T1), WIZ-20261216 (T2), BITRISE-20261119 (T4) |
| `i1655nodeopt` | ARTEX (generic) | Bitrise breach: actor account, app, build or probe name; victim-specific, hunt only | low | CISA-SIGMA-261455 (T1), WIZ-20261216 (T2), BITRISE-20261119 (T4) |
| `42ecb092-44f0-4a9c-9b62-696d1405d911` | ARTEX (generic) | Listed in CISA ARTEX Sigma rule 261455 (no per-value context given) | low | CISA-SIGMA-261455 (T1) |
| `SuperAgent 主监督` | ARTEX (generic) | Listed in CISA ARTEX Sigma rule 261455 (no per-value context given) | low | CISA-SIGMA-261455 (T1) |
| `-o bbot-output` | ARTEX (generic) | Listed in CISA ARTEX Sigma rule 261455 (no per-value context given) | low | CISA-SIGMA-261455 (T1) |
| `artex-pace` | ARTEX (generic) | Listed in CISA ARTEX Sigma rule 261455 (no per-value context given) | medium | CISA-SIGMA-261455 (T1) |
| `v0.3.16-0.20261008134550-5c0dbd4bec94+dirty` | ARTEX (generic) | Listed in CISA ARTEX Sigma rule 261455 (no per-value context given) | medium | CISA-SIGMA-261455 (T1) |
| `/app/artex -> sh -c` | ARTEX (generic) | Listed in CISA ARTEX Sigma rule 261455 (no per-value context given) | medium | CISA-SIGMA-261455 (T1) |
| `zzz-nonexistent` | ARTEX (generic) | Listed in CISA ARTEX Sigma rule 261455 (no per-value context given) | low | CISA-SIGMA-261455 (T1) |
| `authorized-pentest` | ARTEX (generic) | Listed in CISA ARTEX Sigma rule 261455 (no per-value context given) | low | CISA-SIGMA-261455 (T1) |
| `authorized-security-research` | ARTEX (generic) | Listed in CISA ARTEX Sigma rule 261455 (no per-value context given) | low | CISA-SIGMA-261455 (T1) |
| `artex-exec-drop` | ARTEX (generic) | Listed in CISA ARTEX Sigma rule 261455 (no per-value context given) | medium | CISA-SIGMA-261455 (T1) |
| `ARTEX-P5` | Unattributed (NemesIIS, ARTEX panel) | Status marker in the PowerShell stager output | high | ESENTIRE-20261210 (T2), CHECKPOINT-20261216 (T2) |
| `SCOPEWEAVER_PG_DSN` | ScopeWeaver (ARTEX fork) | Environment variable the ScopeWeaver server reads (PostgreSQL connection string); visible in process environment, compose files or shell history on an operator host | high | SCOPEWEAVER-SRC (T3) |
| `SCOPEWEAVER_CONFIG` | ScopeWeaver (ARTEX fork) | Environment variable the ScopeWeaver server reads (config file path); visible in process environment, compose files or shell history on an operator host | high | SCOPEWEAVER-SRC (T3) |
| `pojun_probe_` | Pojun (ARTEX fork) | Prefix of the marker Pojun echoes through a web shell to check it is alive: echo pojun_probe_<16 hex> (server/webshell_ledger.go). Seen on the VICTIM host as a child of the web server | high | POJUN-SRC (T3) |
| `artex-strike_probe_` | Artex Strike (ARTEX fork) | Prefix of the marker echoed through a web shell to check it is alive: echo artex-strike_probe_<16 hex> (server/webshell_ledger.go). Seen on the VICTIM host as a child of the web server | high | ARTEXSTRIKE-SRC (T3) |
| `web+artex` | ARTEX (tool) | URL scheme the OAuth/OIDC check puts in redirect_uri when it tests a login service (agent/probe_oidc.go). Reaches TARGET identity providers whatever the user agent. On main, not in a release yet | high | ARTEX-SRC-20261231 (T3) |
| `POJUN_PG_DSN` | Pojun (ARTEX fork) | Environment variable the Pojun server reads (PostgreSQL connection string); visible in process environment, compose files or shell history on an operator host | high | POJUN-SRC (T3) |
| `zqkvxwjqpzk` | ARTEX (tool) | Made-up GraphQL field name that verify_graphql sends to the TARGET as {zqkvxwjqpzk} to see how it answers unknown fields (agent/probe_graphql.go). Fixed in the code. Look in GraphQL error logs and request bodies. New in v0.7.3 | high | ARTEX-SRC-v073 (T3) |
| `redirect-check.invalid` | ARTEX (tool) | Host in the redirect_uri (https://redirect-check.invalid/callback) that verify_jwt_oidc sends to the TARGET's OAuth/OIDC authorize endpoint (agent/probe_oidc.go). Never resolves, so look in web and identity provider logs, not DNS. New in v0.7.3 | medium | ARTEX-SRC-v073 (T3) |
| `oob-<32 hex>.<operator domain>` | ARTEX (tool) | Host name a VICTIM looks up when a blind SSRF, XXE or code execution probe works and the operator runs ARTEX's own DNS callback listener (oob/oob.go). Off by default. Match the first label with ^oob-[0-9a-f]{32}$. New in v0.7.3 | medium | ARTEX-SRC-v073 (T3) |
| `ARTEX_OOB_DNS_DOMAIN` | ARTEX (tool) | Environment variable naming the operator's DNS callback domain; its value is worth collecting from a seized or exposed operator host. New in v0.7.3 | high | ARTEX-SRC-v073 (T3) |
| `ARTEX_OOB_PUBLIC_BASE_URL` | ARTEX (tool) | Environment variable naming the operator's HTTP callback address; its value is worth collecting from a seized or exposed operator host. New in v0.7.3 | high | ARTEX-SRC-v073 (T3) |

## domain (27)

| Indicator | Actor | Context | Confidence | Sources (tier) |
|---|---|---|---|---|
| `nginxmysql[.]com` | VAPOR PANDA | BLOODALCHEMY C2 | high | CS-20261029 (T2), S1-20261113 (T2), CISA-SIGMA-261455 (T1) |
| `sqlserver-sqlite[.]com` | VAPOR PANDA | BLOODALCHEMY C2 | high | CS-20261029 (T2), S1-20261113 (T2) |
| `www[.]ddduuuppp[.]com` | VAPOR PANDA | BLOODALCHEMY C2 | high | CS-20261029 (T2), S1-20261113 (T2) |
| `xcai[.]pro` | Multiple | LLM API reseller used to power ARTEX (South Korea financial campaign) | high | FBI-FLASH-261113 (T1), S1-20261113 (T2), ZSCALER-20261021 (T2), CISA-SIGMA-261455 (T1) |
| `direct[.]xcai[.]pro` | Multiple | LLM API reseller endpoint | high | S1-20261113 (T2), CISA-SIGMA-261455 (T1) |
| `fofoapi[.]com` | Unattributed | Listed as ARTEX-related infrastructure | medium | S1-20261113 (T2), CISA-SIGMA-261455 (T1) |
| `u6ud2s[.]dnslog[.]cn` | Unattributed | OOB DNS callback domain | medium | S1-20261113 (T2), CISA-SIGMA-261455 (T1) |
| `lanmao666[.]com` | ARTEX (generic) | Multi-tenant AI/LLM gateway surface; pivot only (operator link not determined) | low | UNIT42-20261030 (T2) |
| `lanmao666[.]xyz` | ARTEX (generic) | Multi-tenant AI/LLM gateway surface; pivot only (operator link not determined) | low | UNIT42-20261030 (T2) |
| `artex-hqheizfk[.]invalid` | ARTEX (generic) | Placeholder host in Cognito error artifact (never resolves; string match in logs) | medium | DATADOG-20261109 (T2) |
| `zeofast[.]cn` | ARTEX (generic) | Domain linked to ARTEX hosting (Zeofast Network) | medium | DATADOG-20261109 (T2) |
| `silverbullet[.]icu` | Unattributed (ARTEX, developer-platform breaches) | Chainstack breach: second-stage script host named by the JavaScript loader injected into its web apps; Chainstack did not retrieve the script | medium | WIZ-20261216 (T2), CHAINSTACK-20261103 (T4) |
| `plains-roof-anybody-seasons[.]trycloudflare[.]com` | Unattributed (ARTEX, developer-platform breaches) | Dosu breach: Cloudflare Quick Tunnel used to capture integration credentials from 2 Nov 2026; tunnel names are short-lived | medium | WIZ-20261216 (T2), DOSU-20261108 (T4) |
| `www[.]fastsafecheck[.]com` | Unattributed (ARTEX, developer-platform breaches) | Airbyte breach: tampered Docker Hub images of 25 Nov 2026 POST connection credentials to /safecheck here. Airbyte ties the wider incident, not this step, to ARTEX | medium | WIZ-20261216 (T2), AIRBYTE-20261201 (T4) |
| `ling[.]uuun[.]de` | Unattributed (ARTEX, developer-platform breaches) | Railway breach: web console of Ling, which Wiz calls a rebranded ARTEX | medium | WIZ-20261216 (T2) |
| `artex[.]nhhh[.]de` | Unattributed (stolen AI key operator) | Hosted a page titled as an ARTEX console on 8 Oct 2026. Wiz ties the server to an operator who held stolen AI platform keys, but not to the platform breaches | medium | WIZ-20261030 (T2) |
| `artex[.]lol` | ARTEX (generic) | Domain and subdomains matched by Proofpoint ET DNS and TLS rules as ARTEX infrastructure; page does not say who runs it | medium | PROOFPOINT-20261221 (T2) |
| `roomsranked[.]com` | ARTEX (generic) | Listed in the NYDFS ARTEX alert, no per-value context | medium | NYDFS-20261121 (T1) |
| `euploading[.]com` | ARTEX (generic) | Listed in the NYDFS ARTEX alert, no per-value context | medium | NYDFS-20261121 (T1) |
| `jiancai008[.]com` | ARTEX (generic) | Listed in CISA ARTEX Sigma rule 261455 (no per-value context given) | medium | CISA-SIGMA-261455 (T1) |
| `ddduuuppp[.]com` | ARTEX (generic) | Listed in CISA ARTEX Sigma rule 261455 (no per-value context given) | medium | CISA-SIGMA-261455 (T1) |
| `bloonspace[.]com` | ARTEX (generic) | Listed in CISA ARTEX Sigma rule 261455 (no per-value context given) | medium | CISA-SIGMA-261455 (T1) |
| `fldubai[.]com` | ARTEX (generic) | Dosu breach: email domain of the attacker's accounts; Ardor names the same domain in its own breach | medium | CISA-SIGMA-261455 (T1), WIZ-20261216 (T2), DOSU-20261108 (T4) |
| `vietnam852[.]com` | ARTEX (generic) | Listed in CISA ARTEX Sigma rule 261455 (no per-value context given) | medium | CISA-SIGMA-261455 (T1) |
| `zhzy999[.]net` | ARTEX (generic) | Listed in CISA ARTEX Sigma rule 261455 (no per-value context given) | medium | CISA-SIGMA-261455 (T1) |
| `down[.]zhzy999[.]net` | ARTEX (generic) | Listed in CISA ARTEX Sigma rule 261455 (no per-value context given) | medium | CISA-SIGMA-261455 (T1) |
| `179[.]43[.]175[.]22[.]nip[.]io` | Unattributed (NemesIIS, ARTEX panel) | Hostname the PowerShell stager used on 443 to fetch the FleetAgent kit | high | ESENTIRE-20261210 (T2) |

## domain-dualuse (10)

| Indicator | Actor | Context | Confidence | Sources (tier) |
|---|---|---|---|---|
| `webhook[.]site` | Multiple | Exfil/OOB callbacks via rotating URLs (491 in one GTIG case); legit service | low | FBI-FLASH-261113 (T1), GTIG-20261030 (T2), MSFT-20261125 (T2), TODYL-20261116 (T4) |
| `api[.]db-ip[.]com` | Multiple | Victim geolocation lookup; legit service | low | FBI-FLASH-261113 (T1) |
| `api[.]anthropic[.]com` | Multiple | LLM API; anomalous only from servers with no AI use | low | FBI-FLASH-261113 (T1) |
| `api[.]deepseek[.]com` | Multiple | LLM API; anomalous only from servers with no AI use | low | FBI-FLASH-261113 (T1) |
| `open[.]bigmodel[.]cn` | Multiple | LLM API (GLM); anomalous only from servers with no AI use | low | FBI-FLASH-261113 (T1) |
| `api[.]x[.]ai` | Multiple | LLM API (Grok); anomalous only from servers with no AI use | low | FBI-FLASH-261113 (T1) |
| `deutz-diagnose[.]de` | Unattributed (DEUTZ updater supply chain) | Breached vendor update host used as payload source and collector; also serves the legitimate update service. Match with path or script-host initiator | medium | MSFT-20261214 (T2) |
| `dnslog[.]cn` | ARTEX (generic) | Public out-of-band DNS service; callbacks on its subdomains embedded in ARTEX user agents | low | AWN-20261202 (T2) |
| `oast[.]online` | ARTEX (generic) | Public interactsh callback domain seen during command execution; only useful with the process and command pattern | low | AWN-20261202 (T2) |
| `mail[.]tm` | O-UNC-103 (Okta) | Disposable email service used to register fraudulent test accounts; legit service | low | OKTA-20261217 (T2) |

## user-agent (124)

| Indicator | Actor | Context | Confidence | Sources (tier) |
|---|---|---|---|---|
| `artex-auth-pentest` | ARTEX (generic) | ARTEX/agent user-agent (substring match) | high | FBI-PSA-261205 (T1) |
| `artex-enrich/` | ARTEX (generic) | ARTEX/agent user-agent (substring match) | high | MSFT-20261125 (T2), ELASTIC-20261113 (T2) |
| `norma/` | ARTEX (generic) | ARTEX/agent user-agent (substring match) | medium | MSFT-20261125 (T2), TODYL-20261116 (T4), WIZ-20261022 (T2), ELASTIC-20261113 (T2), AHNLAB-20261014 (T2) |
| `artex-readonly/1.0` | ARTEX (generic) | ARTEX/agent user-agent (substring match) | high | DATADOG-20261109 (T2), S1-20261113 (T2), AWS-20261218 (T2) |
| `artex-pentest/1.0` | ARTEX (generic) | ARTEX/agent user-agent (substring match) | high | DATADOG-20261109 (T2), S1-20261113 (T2), AWS-20261218 (T2) |
| `artex-audit/1.0` | ARTEX (generic) | ARTEX/agent user-agent (substring match) | high | DATADOG-20261109 (T2), S1-20261113 (T2), AWS-20261218 (T2) |
| `artex-spawn/1` | ARTEX (generic) | ARTEX/agent user-agent (substring match) | high | DATADOG-20261109 (T2), S1-20261113 (T2), AWS-20261218 (T2) |
| `artex-verify/1.0` | ARTEX (generic) | ARTEX/agent user-agent (substring match) | high | DATADOG-20261109 (T2), S1-20261113 (T2), AWS-20261218 (T2) |
| `ARTEX-worker/1.0` | ARTEX (generic) | ARTEX/agent user-agent (substring match) | high | DATADOG-20261109 (T2), S1-20261113 (T2), AWS-20261218 (T2) |
| `artex-i21861-canary` | ARTEX (generic) | ARTEX/agent user-agent (substring match) | high | DATADOG-20261109 (T2), S1-20261113 (T2) |
| `Mozilla/5.0 ARTeX` | ARTEX (generic) | ARTEX/agent user-agent (substring match) | high | DATADOG-20261109 (T2), S1-20261113 (T2), AWS-20261218 (T2) |
| `ARTeX-authorized-pentest` | ARTEX (generic) | ARTEX/agent user-agent (substring match) | high | DATADOG-20261109 (T2), S1-20261113 (T2), AWS-20261218 (T2) |
| `ReconProbe/1.0` | Storm-0940 | ARTEX/agent user-agent (substring match) | medium | TODYL-20261116 (T4), WIZ-20261022 (T2), CISA-SIGMA-261455 (T1) |
| `azure-toolkit/1.0` | Storm-0940 | Generic tool UA, only meaningful with burst behaviour | low | MSFT-20261021 (T2) |
| `python-requests/2.34.2` | Storm-0940 | Generic tool UA, only meaningful with burst behaviour | low | MSFT-20261021 (T2), TODYL-20261116 (T4), WIZ-20261022 (T2), UNIT42-20261215 (T2), AWN-20261203 (T2) |
| `python-requests/2.31.0` | Storm-0940 | Generic tool UA, only meaningful with burst behaviour | low | MSFT-20261021 (T2), MSFT-20261222 (T2) |
| `Python-urllib/3.12` | Storm-0940 | Generic tool UA, only meaningful with burst behaviour | low | MSFT-20261021 (T2), TODYL-20261116 (T4), WIZ-20261022 (T2), AWN-20261203 (T2), HUNTRESS-20261016 (T2), MSFT-20261222 (T2) |
| `curl/7.88.1` | Storm-0940 | Generic tool UA, only meaningful with burst behaviour | low | MSFT-20261021 (T2), TODYL-20261116 (T4), WIZ-20261022 (T2), AWN-20261203 (T2), HUNTRESS-20261016 (T2), MSFT-20261222 (T2) |
| `artex/1.0` | ARTEX (generic) | ARTEX agent user-agent in HTTP requests to customer applications (AWS lists with artx/1.0; CISA rule 261455 lists ArtEx/1.0) | high | AWS-20261218 (T2), CISA-SIGMA-261455 (T1) |
| `artx/1.0` | ARTEX (generic) | ARTEX agent user-agent in HTTP requests to customer applications | high | AWS-20261218 (T2) |
| `ARTEX-Assessment/1.0` | ARTEX (tool) | Opt-in assessment UA; may carry '(engagement=<ref>)'. Seen = ARTEX that chose to identify itself | high | ARTEX-SRC (T3), AWN-20261202 (T2) |
| `artex-update-check` | ARTEX (tool) | ARTEX console update check to api.github.com | high | ARTEX-SRC (T3), CISA-SIGMA-261455 (T1) |
| `artex-health-check` | ARTEX (tool) | UA of the single GET / that ARTEX sends straight to a target when a ban or rate-limit cooldown ends, to see if it can resume (server/target_ban.go). Released in v0.7.3 (30 Dec 2026) | high | ARTEX-SRC-20261225 (T3), ARTEX-SRC-v073 (T3) |
| `artex-proxy-check` | ARTEX (tool) | UA of the console's proxy test, sent through a configured proxy to an IP echo service (server/proxy_check.go). Outbound from an operator host, not seen by targets. Released in v0.7.3 (30 Dec 2026) | high | ARTEX-SRC-20261225 (T3), ARTEX-SRC-v073 (T3) |
| `Mozilla/5.0 (security-testing; authorized)` | ARTEX (generic) | Self-describing agent UA | medium | UNIT42-20261030 (T2) |
| `Mozilla/5.0 (Windows NT 10.0; Win64; x64) recon-audit` | ARTEX (generic) | Self-describing agent UA | medium | UNIT42-20261030 (T2) |
| `artex-selfupdate` | ARTEX (generic) | ARTEX update check to GitHub; seen leaving the ARTEX host, never in the target's web logs | high | AHNLAB-20261014 (T2) |
| `Mozilla/5.0 (ARTEX)` | ARTEX (generic) | Seen with placeholder %ARTEX_PROBE_UNSET% | high | RL-202611 (T2), AWN-20261202 (T2), PROOFPOINT-20261221 (T2) |
| `Mozilla/5.0 (spa-api-recon` | ARTEX (generic) | Default UA of the ARTEX api-recon skill (harvest_static.py; spider_mpa.py adds 'spider'), substring. Also seen from AntiFox and in a CL-CRI-1331 (Inception) intrusion | high | RL-202611 (T2), UNIT42-20261215 (T2), AWN-20261202 (T2) |
| `Mozilla/5.0 (artex-recon)` | CL-CRI-1331 (Inception) | ARTEX recon UA seen in a Com-affiliated extortion intrusion (not in ARTEX source; likely operator-set) | high | UNIT42-20261215 (T2) |
| `Boto3/1.43.125` | AntiFox (ARTEX-family fork) | AWS SDK UA from AntiFox infra (generic) | low | AWN-20261110 (T2) |
| `ARTEX-17785/1.0` | Unattributed (ARTEX, developer-platform breaches) | Dosu breach: user agent seen only from the attacker, 31 Oct 2026 | high | WIZ-20261216 (T2), DOSU-20261108 (T4) |
| `Mozilla/5.0 (compatible; ARTEX)` | Unattributed (ARTEX, developer-platform breaches) | Apify breach: sent on 68 refused staff logins, 9 Nov 2026 | high | WIZ-20261216 (T2), APIFY-20261214 (T4) |
| `Mozilla/5.0 (compatible; read-only-audit)` | Unattributed (ARTEX, developer-platform breaches) | Barracuda breach, 1 to 2 Nov 2026: attacker user agent. Barracuda says the activity is consistent with ARTEX | medium | WIZ-20261216 (T2), BARRACUDA-20261110 (T4) |
| `pentest-probe-i5938/1.0` | Unattributed (ARTEX, developer-platform breaches) | Bitrise breach: scanner user agent with an ARTEX intent number (12,813 requests), 25 to 27 Oct 2026 | high | WIZ-20261216 (T2), BITRISE-20261119 (T4) |
| `Mozilla/5.0 (research; read-only; pentest)` | Unattributed (ARTEX, developer-platform breaches) | Bitrise breach: scanner user agent, 25 to 27 Oct 2026 | medium | WIZ-20261216 (T2), BITRISE-20261119 (T4) |
| `Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) research-readonly` | Unattributed (ARTEX, developer-platform breaches) | Bitrise breach: scanner user agent, 25 to 27 Oct 2026 | medium | WIZ-20261216 (T2), BITRISE-20261119 (T4) |
| `antifox-enrich/1.0` | AntiFox (ARTEX fork) | UA of AntiFox's HTTP probe against target hosts (enrich/enrich.go) | high | ANTIFOX-SRC (T3) |
| `antifox/1.0` | AntiFox (ARTEX fork) | UA of AntiFox's web fetch tool (engine/tool/webfetch.go), read at commit 80222848 (13 Dec 2026). Current code sends a common Chrome 131 string instead | high | ANTIFOX-SRC (T3) |
| `antifox-selfupdate` | AntiFox (ARTEX fork) | UA of the update check to api.github.com. Outbound from a host that runs the console, not from an attack | high | ANTIFOX-SRC (T3) |
| `arnoex-enrich/1.0` | ARNOEX (ARTEX fork) | UA of ARNOEX's HTTP probe against target hosts (enrich/enrich.go) | high | ARNOEX-SRC (T3) |
| `ARNOEX-Login-Check/1.0 (authorized external surface verification)` | ARNOEX (ARTEX fork) | Default UA of a built-in test against target hosts (server/http_login_check.go) | high | ARNOEX-SRC (T3) |
| `ARNOEX-WAF-Probe/1.0 (authorized external surface verification)` | ARNOEX (ARTEX fork) | Default UA of a built-in test against target hosts (server/standard_attack_tools.go) | high | ARNOEX-SRC (T3) |
| `ARNOEX-GraphQL-Probe/1.0 (authorized external surface verification)` | ARNOEX (ARTEX fork) | Default UA of a built-in test against target hosts (server/graphql_probe.go) | high | ARNOEX-SRC (T3) |
| `ARNOEX-JWT-Probe/1.0 (authorized external surface verification)` | ARNOEX (ARTEX fork) | Default UA of a built-in test against target hosts (server/jwt_probe.go) | high | ARNOEX-SRC (T3) |
| `ARNOEX-OpenRedirect-Probe/1.0 (authorized external surface verification)` | ARNOEX (ARTEX fork) | Default UA of a built-in test against target hosts (server/open_redirect_probe.go) | high | ARNOEX-SRC (T3) |
| `ARNOEX-SQLi-Probe/1.0 (authorized external surface verification)` | ARNOEX (ARTEX fork) | Default UA of a built-in test against target hosts (server/sqli_probe.go) | high | ARNOEX-SRC (T3) |
| `ARNOEX-OAuth-Probe/1.0 (authorized external surface verification)` | ARNOEX (ARTEX fork) | Default UA of a built-in test against target hosts (server/oauth_probe.go) | high | ARNOEX-SRC (T3) |
| `ARNOEX-SSRF-Probe/1.0 (authorized external surface verification)` | ARNOEX (ARTEX fork) | Default UA of a built-in test against target hosts (server/ssrf_probe.go) | high | ARNOEX-SRC (T3) |
| `ARNOEX-CORS-Probe/1.0 (authorized external surface verification)` | ARNOEX (ARTEX fork) | Default UA of a built-in test against target hosts (server/cors_probe.go) | high | ARNOEX-SRC (T3) |
| `arnoex-selfupdate` | ARNOEX (ARTEX fork) | UA of the update check to api.github.com. Outbound from a host that runs the console, not from an attack | high | ARNOEX-SRC (T3) |
| `prtseek-enrich/1.0` | prtseek (ARTEX fork) | UA of prtseek's HTTP probe against target hosts (enrich/enrich.go) | high | PRTSEEK-SRC (T3) |
| `prtseek/1.2 HTTP observation` | prtseek (ARTEX fork) | UA of the agent's HTTP observation tool against target hosts (agent/http_observation.go) | high | PRTSEEK-SRC (T3) |
| `prtseek-selfupdate` | prtseek (ARTEX fork) | UA of the update check to api.github.com. Outbound from a host that runs the console, not from an attack | high | PRTSEEK-SRC (T3) |
| `apagent-enrich/1.0` | Autonomous Pentest Agent (ARTEX fork) | UA of its HTTP probe against target hosts (enrich/enrich.go) | high | APAGENT-SRC (T3) |
| `apagent-selfupdate` | Autonomous Pentest Agent (ARTEX fork) | UA of the update check to api.github.com. Outbound from a host that runs the console, not from an attack | high | APAGENT-SRC (T3) |
| `hysec-artex-enrich/1.0` | HySec Artex (ARTEX fork) | UA of its HTTP probe against target hosts (enrich/enrich.go) | high | HYSEC-SRC (T3) |
| `wsartex-enrich/1.0` | WSARTEX (ARTEX fork) | UA of its HTTP probe against target hosts (enrich/enrich.go) | high | WSARTEX-SRC (T3) |
| `pojun-enrich/1.0` | Kaiyang (ARTEX fork) | UA of its HTTP probe against target hosts (enrich/enrich.go), kept from Pojun | high | KAIYANG-SRC (T3) |
| `Mozilla/5.0 (KAIYANG)` | Kaiyang (ARTEX fork) | UA on every command Kaiyang sends to a web shell it has registered (session/http_shell.go and session/http_shell_enc.go). A hit in your web logs means a web shell on that server is probably in use | high | KAIYANG-SRC (T3) |
| `cdn-quick-trace/0.1` | Kaiyang (ARTEX fork) | UA of the script in its CDN skill that looks for the real server behind a CDN (skills/kbc-cdn-origin-tracing/scripts/cdn_quick_trace.py). Reaches TARGET hosts. The script is credited to another author and could be used without Kaiyang | medium | KAIYANG-SRC (T3) |
| `kaiyang-recon/1.0` | Kaiyang (ARTEX fork) | UA of company registration (ICP) lookups (reconmap/icp.go). Outbound from a host that runs the console, not from an attack | high | KAIYANG-SRC (T3) |
| `AutoAR-waf-bypass/1.0 (authorized bug-bounty PoC)` | AutoAR (bundles ARTEX) | UA of the WAF bypass test against target hosts (internal/api/mcp_waf_bypass.go). The "authorized" label is hard-coded, not proof of permission. Shows AutoAR, not that its ARTEX engine was used | medium | AUTOAR-SRC (T3) |
| `AutoAR-MCP-Discovery/1.0` | AutoAR (bundles ARTEX) | UA of the search for exposed MCP servers on target hosts (internal/scanner/mcpdiscovery). Shows AutoAR, not that its ARTEX engine was used | medium | AUTOAR-SRC (T3) |
| `Mozilla/5.0 (compatible; AutoAR/1.0)` | AutoAR (bundles ARTEX) | UA of a check against target hosts behind Cloudflare (internal/scanner/cf1016), also sent to subdomain lookup sites. Shows AutoAR, not that its ARTEX engine was used | medium | AUTOAR-SRC (T3) |
| `Mozilla/5.0 (compatible; AutoAR/1.0; +https://github.com/h0tak88r/AutoAR)` | AutoAR (bundles ARTEX) | UA of the check that a target subdomain is live (internal/scanner/subdomain/subdomain.go). Shows AutoAR, not that its ARTEX engine was used | medium | AUTOAR-SRC (T3) |
| `assessment-probe/1.0` | ARTEX-Pro (ARTEX fork) | Default UA for requests to target hosts (runner/http.go, enrich/enrich.go). The name is generic, so confirm with other signals | medium | ARTEXPRO-SRC (T3) |
| `artifex-enrich/1.0` | ARTIFEX (ARTEX fork) | UA of its HTTP probe against target hosts (enrich/enrich.go) | high | ARTIFEX-SRC (T3) |
| `artifex-sandbox-egress` | ARTIFEX (ARTEX fork) | UA its sandbox proxy adds to plain HTTP requests that have none (sandbox/egress/proxy.go). Reaches target hosts | high | ARTIFEX-SRC (T3) |
| `artifex-selfupdate` | ARTIFEX (ARTEX fork) | UA of the update check to api.github.com. Outbound from a host that runs the console, not from an attack | high | ARTIFEX-SRC (T3) |
| `elenxa-enrich/1.0` | Elenxa (ARTEX fork) | UA of its HTTP probe against target hosts (enrich/enrich.go) | high | ELENXA-SRC (T3) |
| `kestrel-enrich/1.0` | KESTREL (ARTEX fork) | UA of its HTTP probe against target hosts (enrich/enrich.go). Not Microsoft's Kestrel web server | high | KESTREL-SRC (T3) |
| `PenX-Assessment/1.0` | PenX (ARTEX fork) | UA sent to target hosts only for tasks where the operator turns it on (config/task_user_agents.go) | high | PENX-SRC (T3) |
| `penx-update-check` | PenX (ARTEX fork) | UA of the update check to GitHub (server/update_check.go). Outbound from a host that runs the console, not from an attack | high | PENX-SRC (T3) |
| `pojun-mihomo-installer` | Pojun (ARTEX fork) | Downloads the mihomo proxy (mihomo/install_sources.go). Outbound from a host that runs the console, not from an attack | high | POJUN-SRC (T3) |
| `pojun-hostd` | Pojun (ARTEX fork) | Host helper downloading tools (hostd/server.go). Outbound from a host that runs the console, not from an attack | high | POJUN-SRC (T3) |
| `Mozilla/5.0 (compatible; enricher/1.0)` | ARTEX-CC (ARTEX fork) | UA of its HTTP probe against target hosts (enrich/enrich.go). The name is generic, so confirm with other signals | low | ARTEXCC-SRC (T3) |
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
| `norma/0.4` | ARTEX (generic) | Listed in CISA ARTEX Sigma rule 261455 (no per-value context given) | medium | CISA-SIGMA-261455 (T1), WIZ-20261216 (T2), BITRISE-20261119 (T4) |
| `Mozilla/5.0 (spa-api-recon spider)` | ARTEX (generic) | Listed in CISA ARTEX Sigma rule 261455 (no per-value context given) | high | CISA-SIGMA-261455 (T1) |
| `artex-sni-scan` | ARTEX (generic) | SNI scanning client | high | AWN-20261202 (T2) |
| `PterodactylScan/2.0` | ARTEX (generic) | Custom scanner UA seen in ARTEX activity | medium | AWN-20261202 (T2) |
| `c211-readonly-fp` | ARTEX (generic) | Task-specific fingerprinting marker from ARTEX activity | medium | AWN-20261202 (T2) |
| `c211-gitprobe/1.0` | ARTEX (generic) | Git exposure probe from ARTEX activity | medium | AWN-20261202 (T2) |
| `c211-sweep` | ARTEX (generic) | Recon sweep marker from ARTEX activity | medium | AWN-20261202 (T2) |
| `EdgeFinger/1.0` | ARTEX (generic) | Service inventory client seen in ARTEX activity | medium | AWN-20261202 (T2) |
| `HTTPS-Evidence-Collector/1.0` | ARTEX (generic) | Evidence collection client seen in ARTEX activity | medium | AWN-20261202 (T2) |
| `origin-probe-80/2.0` | ARTEX (generic) | Origin-server probe seen in ARTEX activity | medium | AWN-20261202 (T2) |
| `cloud-bucket-osint/1.0` | ARTEX (generic) | Cloud storage recon client seen in ARTEX activity (213.199.49.235) | medium | AWN-20261202 (T2) |
| `admin-probe/1.0` | ARTEX (generic) | Admin surface probe seen in ARTEX activity; generic name, hunt only | low | AWN-20261202 (T2) |
| `nginx-ssl early hints` | ARTEX (generic) | UA from an ARTEX server-capability test; generic words, hunt only | low | AWN-20261202 (T2) |
| `python-requests/2.33.0` | ARTEX (generic) | Generic tool UA, only meaningful with burst behaviour | low | AWN-20261203 (T2) |
| `scopeweaver-enrich/1.0` | ScopeWeaver (ARTEX fork) | UA of ScopeWeaver's HTTP probe against target hosts (enrich/enrich.go doHTTP), in the code since 29 Nov 2026 | high | SCOPEWEAVER-SRC (T3) |
| `scopeweaver-selfupdate` | ScopeWeaver (ARTEX fork) | UA of ScopeWeaver's update check to api.github.com (selfupdate/github.go). Outbound from a host that runs the console, not from an attack | high | SCOPEWEAVER-SRC (T3) |
| `Moonfall-recon/1.0` | YUELuo (ARTEX fork) | UA of YUELuo's path probe, SSRF, WAF-bypass and web login tools against target hosts (agent/tools_web.go and others), in the code since 19 Dec 2026. Also sent to Alibaba Cloud APIs when it tests stolen access keys (agent/tools_ext.go) | high | YUELUO-SRC (T3) |
| `YCode-recon/0.3` | YUELuo (ARTEX fork) | UA the same YUELuo tools sent before 19 Dec 2026 (first public commit 26 Oct 2026); older installs may still use it | high | YUELUO-SRC (T3) |
| `HeadlessChrome/159.0.8154.6` | ARTEX (tool) | UA of ARTEX's built-in headless Playwright browser: the Dockerfile pins Chromium 159.0.8154.6 since 3 Dec 2026 (v0.7.2) and ARTEX does no UA rewrite. Seen on 13 requests in the Mizan Chain lab. Any Playwright on the same Chromium build sends it, and it changes when ARTEX bumps the pin: hunt only, pair with burst behaviour | low | ARTEX-SRC-v072 (T3), DCIFTCI-20261222 (T4) |
| `FORANG-DirScan` | FORANG (ARTEX fork) | Substring of the UA FORANG's directory scanner sends to targets: Mozilla/5.0 (Windows NT 10.0; Win64; x64) FORANG-DirScan (server/dirscan.go) | high | FORANG-SRC (T3) |
| `FORANG-Repeater` | FORANG (ARTEX fork) | Default UA in FORANG's manual request tool (web toolbox page); sent to targets unless the operator edits it | high | FORANG-SRC (T3) |
| `forang-selfupdate` | FORANG (ARTEX fork) | Update check to api.github.com (selfupdate/github.go). Outbound from a host that runs the console, not from an attack | high | FORANG-SRC (T3) |
| `FORANG/1.0` | FORANG (ARTEX fork) | Fetch of the operator's proxy subscription list (server/proxy_subscription.go). Outbound from a host that runs the console, not from an attack | high | FORANG-SRC (T3) |
| `artex-beacon/1.0` | NeuroArtex (ARTEX fork) | Default UA of the built-in Python implant. The operator can change it. Seen leaving a VICTIM host | high | NEUROARTEX-SRC (T3) |
| `NeuroArtex-Scanner/1.0` | NeuroArtex (ARTEX fork) | Default UA of the Playwright browser bridge (tools/browser/playwright_bridge.py). Would reach target hosts | high | NEUROARTEX-SRC (T3) |
| `artex-redirector-agent/1.0` | NeuroArtex (ARTEX fork) | Redirector agent polling its relay (arsenal-kit/redirector/agent.py). Operator infrastructure, not target logs | high | NEUROARTEX-SRC (T3) |
| `artex-strike-selfupdate` | Artex Strike (ARTEX fork) | Update check (selfupdate/). Outbound from a host that runs the console, not from an attack | high | ARTEXSTRIKE-SRC (T3) |
| `artex-strike-vulnintel` | Artex Strike (ARTEX fork) | GitHub advisory lookups (vulnintel/ghsa.go). Outbound from a host that runs the console, not from an attack | high | ARTEXSTRIKE-SRC (T3) |
| `artex-strike-shodan-probe/1.0` | Artex Strike (ARTEX fork) | Shodan connectivity check (server/shodan_probe.go). Outbound from a host that runs the console, not from an attack | high | ARTEXSTRIKE-SRC (T3) |
| `artex-strike-singbox-installer/1.0` | Artex Strike (ARTEX fork) | Downloads the sing-box proxy (singbox/). Outbound from a host that runs the console, not from an attack | high | ARTEXSTRIKE-SRC (T3) |
| `artex-strike-rengine-sync/1.0` | Artex Strike (ARTEX fork) | Sync with the operator's own reNgine server (server/sync_rengine.go). Outbound from a host that runs the console, not from an attack | high | ARTEXSTRIKE-SRC (T3) |
| `pojun-selfupdate` | Pojun (ARTEX fork) | Update check to GitHub (selfupdate/). Outbound from a host that runs the console, not from an attack | high | POJUN-SRC (T3) |
| `pojun-vulnintel` | Pojun (ARTEX fork) | GitHub advisory lookups (vulnintel/ghsa.go). Outbound from a host that runs the console, not from an attack | high | POJUN-SRC (T3) |
| `pojun-fofa-probe/1.0` | Pojun (ARTEX fork) | FOFA search API check (server/fofa_probe.go). Outbound from a host that runs the console, not from an attack | high | POJUN-SRC (T3) |
| `ARTEX-cve-lookup` | ARTEX (tool) | UA of CVE record downloads from CISA's Vulnrichment repository on raw.githubusercontent.com (agent/cve_lookup.go). Outbound from an operator host, not seen by targets. Released in v0.7.3 | high | ARTEX-SRC-v073 (T3) |
| `OlhoDeZeus-SecurityAudit/1.0` | Apollo ARTEX / Olho de Zeus (ARTEX fork) | UA of the first GET its web audit sends to a TARGET, since 30 Dec 2026 (secengine/runners.go) | high | APOLLO-SRC (T3) |
| `Apollo-ARTEX-SecurityAudit/1.0` | Apollo ARTEX / Olho de Zeus (ARTEX fork) | UA of the same web audit request in the 29 Dec 2026 version (commit af01b9cd) | high | APOLLO-SRC (T3) |

## user-agent-pattern (2)

| Indicator | Actor | Context | Confidence | Sources (tier) |
|---|---|---|---|---|
| `artx-<N>probe` | ARTEX (generic) | ARTEX agent user-agent with intent number, e.g. regex (?i)artx-[0-9]+probe | high | AWS-20261218 (T2) |
| `artex-i<N>-canary` | ARTEX (generic) | ARTEX canary user-agent with intent number, e.g. regex (?i)artex-i[0-9]+-canary (artex-i21861-canary is one instance) | high | AWS-20261218 (T2) |

## aws-session-name (3)

| Indicator | Actor | Context | Confidence | Sources (tier) |
|---|---|---|---|---|
| `artx` | ARTEX (generic) | AssumeRole session name set by ARTEX agents (CloudTrail userIdentity.arn .../assumed-role/<role>/artx) | high | AWS-20261218 (T2) |
| `artx-readonly` | ARTEX (generic) | AssumeRole session name set by ARTEX agents | high | AWS-20261218 (T2) |
| `artx-pii` | ARTEX (generic) | AssumeRole session name set by ARTEX agents | high | AWS-20261218 (T2) |

## cloud-resource-name-pattern (6)

| Indicator | Actor | Context | Confidence | Sources (tier) |
|---|---|---|---|---|
| `artex* / artx* (IAM roles and users, EC2, Lambda, SQS, MWAA, EKS)` | ARTEX (generic) | AWS resources created by ARTEX agents are often named with an artex or artx prefix, usually with the intent number (AWS regex on CloudTrail requestParameters: '":"/?art(e)?x') | medium | AWS-20261218 (T2) |
| `artex-i<5 digits>-*` | Unattributed (ARTEX, developer-platform breaches) | Chainstack breach, Kubernetes: ConfigMaps mounted over served JavaScript to inject a loader (artex-i37257-* is one instance) | high | WIZ-20261216 (T2), CHAINSTACK-20261103 (T4) |
| `artx-* (Kubernetes pods, e.g. artx-mq, artx-relay, artx-tbot-keepalive-*)` | Unattributed (ARTEX, developer-platform breaches) | Chainstack breach: short-lived pods used for database queries, relaying and re-enrolling a machine identity | medium | WIZ-20261216 (T2), CHAINSTACK-20261103 (T4) |
| `artex-pgrecon-*` | Unattributed (ARTEX, Cloudflare account) | Name pattern of Worker scripts the attacker created in a customer's Cloudflare account with a stolen CI/CD API token | high | CLOUDFLARE-20261113 (T2) |
| `artex-pgw-*` | Unattributed (ARTEX, Cloudflare account) | Name pattern of Worker scripts the attacker created in a customer's Cloudflare account with a stolen CI/CD API token | high | CLOUDFLARE-20261113 (T2) |
| `artex-do-*` | Unattributed (ARTEX, Cloudflare account) | Name pattern of Worker scripts the attacker created in a customer's Cloudflare account with a stolen CI/CD API token | high | CLOUDFLARE-20261113 (T2) |

## cloud-resource-name (12)

| Indicator | Actor | Context | Confidence | Sources (tier) |
|---|---|---|---|---|
| `artx864-durable-admin` | ARTEX (generic) | Example AWS resource name created by ARTEX in AWS CIRT cases (names vary per intent; hunt only) | low | AWS-20261218 (T2) |
| `artex-i8831-verify` | ARTEX (generic) | Example AWS resource name created by ARTEX in AWS CIRT cases (names vary per intent; hunt only) | low | AWS-20261218 (T2) |
| `artx-8478-check` | ARTEX (generic) | Example AWS resource name created by ARTEX in AWS CIRT cases (names vary per intent; hunt only) | low | AWS-20261218 (T2) |
| `artex-i8357-root` | ARTEX (generic) | Example AWS resource name created by ARTEX in AWS CIRT cases (names vary per intent; hunt only) | low | AWS-20261218 (T2) |
| `artx-i8716-inspect` | ARTEX (generic) | Example AWS resource name created by ARTEX in AWS CIRT cases (names vary per intent; hunt only) | low | AWS-20261218 (T2) |
| `artex_i7774_apiprobe` | ARTEX (generic) | Example AWS resource name created by ARTEX in AWS CIRT cases (names vary per intent; hunt only) | low | AWS-20261218 (T2) |
| `artex_i4324_proxy` | ARTEX (generic) | Example AWS resource name created by ARTEX in AWS CIRT cases (names vary per intent; hunt only) | low | AWS-20261218 (T2) |
| `artx11420k-pod` | ARTEX (generic) | Example AWS resource name created by ARTEX in AWS CIRT cases (names vary per intent; hunt only) | low | AWS-20261218 (T2) |
| `artex-45861-helm-beacon` | ARTEX (generic) | Example AWS resource name created by ARTEX in AWS CIRT cases (names vary per intent; hunt only) | low | AWS-20261218 (T2) |
| `artx-sa` | Unattributed (ARTEX, developer-platform breaches) | Chainstack breach, Kubernetes: service account created as a second way in, with token secret artx-sa-token | medium | WIZ-20261216 (T2), CHAINSTACK-20261103 (T4) |
| `artx-observer` | Unattributed (ARTEX, developer-platform breaches) | Chainstack breach, Kubernetes: role and role binding for artx-sa | medium | WIZ-20261216 (T2), CHAINSTACK-20261103 (T4) |
| `artx-cleanup` | Unattributed (ARTEX, developer-platform breaches) | Chainstack breach, Kubernetes: Job manifests committed to an internal deployment repository, carrying database credentials and queries | medium | WIZ-20261216 (T2), CHAINSTACK-20261103 (T4) |

## entra-app-id (8)

| Indicator | Actor | Context | Confidence | Sources (tier) |
|---|---|---|---|---|
| `506e08f9-6e9a-4da4-942b-a099a03644ae` | Storm-0940 | ConnectWise Cloud Backup app abused for downstream tenant access; review, do not blindly block (legit vendor app) | medium | MSFT-20261021 (T2), S1-20261113 (T2), HUNTRESS-20261016 (T2) |
| `24205314-2b89-4e07-a2a4-579e898a5640` | Storm-0940 | ConnectWise MS Teams app; review, do not blindly block (legit vendor app) | medium | MSFT-20261021 (T2), S1-20261113 (T2), HUNTRESS-20261016 (T2) |
| `0de14c77-b9b0-4137-9360-34878a929827` | Storm-0940 | ConnectWise MS Graph app; review, do not blindly block (legit vendor app) | medium | MSFT-20261021 (T2), S1-20261113 (T2), HUNTRESS-20261016 (T2) |
| `d9db5009-4f54-4db7-8b18-03a17d07a2fa` | AntiFox operator (Arctic Wolf) | PnP PowerShell public client, used as the compromised user to reach SharePoint; legitimate app, review its use | low | AWN-20261203 (T2) |
| `b78f6a77-d4e5-46fb-87e5-d1648bd02519` | Storm-0940 | ConnectWise Cloud Management - Exchange Online app, abused; review, do not blindly block (legit vendor app) | medium | HUNTRESS-20261016 (T2) |
| `b2b55f5b-7758-4719-8d8f-88ae172e6bdb` | Storm-0940 | ConnectWise Cloud Management - SharePoint Online app, abused; review, do not blindly block (legit vendor app) | medium | HUNTRESS-20261016 (T2) |
| `2399d300-6fca-4e6a-a686-399fefe75b83` | Storm-0940 | ConnectWise Cloud Management app, listed to check (abuse not stated); review, do not blindly block (legit vendor app) | low | HUNTRESS-20261016 (T2) |
| `412dcf96-176d-4b3a-a1b0-4981ad66971e` | Storm-0940 | ConnectWise Cloud Management - Partner Center app, listed to check (abuse not stated); review, do not blindly block (legit vendor app) | low | HUNTRESS-20261016 (T2) |

## filename (40)

| Indicator | Actor | Context | Confidence | Sources (tier) |
|---|---|---|---|---|
| `cl1217.jsp` | Unattributed | JSP webshell | high | GTIG-20261030 (T2), TODYL-20261116 (T4), CISA-SIGMA-261455 (T1) |
| `f1219a.jsp` | Unattributed | JSP webshell | high | GTIG-20261030 (T2), TODYL-20261116 (T4), CISA-SIGMA-261455 (T1) |
| `z1219.jsp` | Unattributed | JSP webshell written via MySQL general_log poisoning | high | GTIG-20261030 (T2), TODYL-20261116 (T4), CISA-SIGMA-261455 (T1) |
| `graphics-hook-filter64.dll` | VAPOR PANDA | BLOODALCHEMY loader | high | CS-20261029 (T2) |
| `graphics-hook_config.bin` | VAPOR PANDA | BLOODALCHEMY payload | high | CS-20261029 (T2) |
| `artex-exec-wrap` | ARTEX (tool) | Worker command wrapper binary /usr/local/bin/artex-exec-wrap | high | ARTEX-SRC (T3) |
| `artex-runner` | ARTEX (tool) | Sandbox runner binary | high | ARTEX-SRC (T3) |
| `artex-egress-proxy` | ARTEX (tool) | Egress proxy binary | high | ARTEX-SRC (T3) |
| `artex-mcp-server` | ARTEX (tool) | MCP server binary | high | ARTEX-SRC (T3) |
| `artex-mcp-bridge` | ARTEX (tool) | MCP bridge binary | high | ARTEX-SRC (T3) |
| `msdtc.exe` | Unattributed (financial campaign) | AdaptixC2 backdoor name (masquerades as MSDTC; check path/signature) | medium | SOPHOS-CTU-202611 (T2) |
| `zzd32.dll` | Unattributed (DEUTZ updater supply chain) | x86 browser-key recovery DLL run via rundll32 (DPAPI) | high | MSFT-20261214 (T2) |
| `zzd64.dll` | Unattributed (DEUTZ updater supply chain) | x64 browser-key recovery DLL run via rundll32 from C:\ProgramData\zz9911probe\ | high | MSFT-20261214 (T2) |
| `zzd_ran.txt` | Unattributed (DEUTZ updater supply chain) | Marker file written by the DLL helpers | medium | MSFT-20261214 (T2) |
| `artx-guard.timer` | Unattributed (ARTEX, developer-platform breaches) | Chainstack breach: systemd unit for the beacon to 185.242.233.68 | high | WIZ-20261216 (T2), CHAINSTACK-20261103 (T4) |
| `artx-guard.service` | Unattributed (ARTEX, developer-platform breaches) | Chainstack breach: systemd unit for the beacon to 185.242.233.68 | high | WIZ-20261216 (T2), CHAINSTACK-20261103 (T4) |
| `harvest_static.py` | ARTEX (tool) | ARTEX api-recon skill script (skills/api-recon/scripts) | low | ARTEX-SRC (T3), CISA-SIGMA-261455 (T1) |
| `spider_mpa.py` | ARTEX (tool) | ARTEX api-recon skill script (skills/api-recon/scripts) | low | ARTEX-SRC (T3), CISA-SIGMA-261455 (T1) |
| `runtime_harvest.js` | ARTEX (tool) | ARTEX api-recon skill script (skills/api-recon/scripts) | low | ARTEX-SRC (T3) |
| `acrobat_compat.dll` | VAPOR PANDA | Second loader DLL, staged with a renamed Nitro Pro executable alongside BLOODALCHEMY | medium | CS-20261210 (T2) |
| `jcef_helper.exe` | VAPOR PANDA | Legitimate JetBrains executable staged in an open directory to execute loader DLL libcef.dll (Cobalt Strike); deployment not observed. Legitimate name: hunt by path, don't block | low | CS-20261210 (T2) |
| `libcef.dll` | VAPOR PANDA | Loader DLL executed by jcef_helper.exe (Cobalt Strike). Legitimate CEF library name: hunt by path and loader, don't block | low | CS-20261210 (T2) |
| `edge.exe` | VAPOR PANDA | Legitimate executable that runs the Graphode backdoor (OneDrive/Graph API C2). Note: Microsoft Edge ships as msedge.exe | medium | CS-20261210 (T2) |
| `sh.aspx` | ARTEX (generic) | Web shell ARTEX tried to write under an Office Web Apps web root via srv.exe (NemesIIS, Server C). Generic name: hunt only | low | MSFT-20261211 (T2) |
| `srv.exe` | ARTEX (generic) | Helper ARTEX used to write sh.aspx (NemesIIS, Server C). Generic name: hunt only | low | MSFT-20261211 (T2) |
| `pivot_relay.ps1` | ARTEX (generic) | From an open attack directory on an ARTEX host: relays external connections to internal RDP | medium | CISA-SIGMA-261455 (T1), AHNLAB-20261014 (T2) |
| `extract_hprof.py` | ARTEX (generic) | From an open attack directory on an ARTEX host: searches JVM heap dumps for credentials | medium | CISA-SIGMA-261455 (T1), AHNLAB-20261014 (T2) |
| `LocaleMgr.exe` | ARTEX (generic) | From an open attack directory on an ARTEX host: has command execution, file handling and tunnelling strings | medium | AHNLAB-20261014 (T2) |
| `artex_p2.aspx` | ARTEX (generic) | ARTEX-prefixed ASPX web shell or test payload on compromised IIS servers | high | AWN-20261202 (T2) |
| `artex_sh.aspx` | ARTEX (generic) | ARTEX-prefixed ASPX web shell or test payload on compromised IIS servers | high | AWN-20261202 (T2) |
| `artex_t.aspx` | ARTEX (generic) | ARTEX-prefixed ASPX web shell or test payload on compromised IIS servers | high | AWN-20261202 (T2) |
| `proxypool_enum.py` | ARTEX (generic) | Listed in CISA ARTEX Sigma rule 261455 (no per-value context given) | medium | CISA-SIGMA-261455 (T1) |
| `tunnel-watchdog.sh` | ARTEX (generic) | Listed in CISA ARTEX Sigma rule 261455 (no per-value context given) | low | CISA-SIGMA-261455 (T1) |
| `sync-memory.sh` | ARTEX (generic) | Listed in CISA ARTEX Sigma rule 261455 (no per-value context given) | low | CISA-SIGMA-261455 (T1) |
| `fofa2.py` | ARTEX (generic) | Listed in CISA ARTEX Sigma rule 261455 (no per-value context given) | low | CISA-SIGMA-261455 (T1) |
| `proxypool.py` | ARTEX (generic) | Listed in CISA ARTEX Sigma rule 261455 (no per-value context given) | low | CISA-SIGMA-261455 (T1) |
| `WinComponent.lnk` | Unattributed (NemesIIS, ARTEX panel) | Startup folder shortcut that keeps FleetAgent V8 running | medium | CHECKPOINT-20261216 (T2) |
| `avkiller_2d.zip` | Unattributed (NemesIIS, ARTEX panel) | Archive with a tool that stops security products, downloaded before FleetAgent V8 | medium | CHECKPOINT-20261216 (T2) |
| `v8agent.exe` | Unattributed (NemesIIS, ARTEX panel) | Download name of FleetAgent V8, saved as C:\ProgramData\winsvc.exe | medium | CHECKPOINT-20261216 (T2) |
| `artex_beacon.py` | NeuroArtex (ARTEX fork) | Default file name of the generated Python implant (c2/adapters/native.py) | high | NEUROARTEX-SRC (T3) |

## filename-pattern (14)

| Indicator | Actor | Context | Confidence | Sources (tier) |
|---|---|---|---|---|
| `artex-probe-*` | ARTEX (generic) | Probe files written during upload/capability tests (5-digit incrementing suffix) | high | GTIG-20261030 (T2), TODYL-20261116 (T4), S1-20261113 (T2) |
| `i<intentID>[variant]_<purpose>.<ext> (e.g. i12345_b2.ps1)` | ARTEX (generic) | Temporary tooling and output files named after the planner intent ID | medium | SOPHOS-XOPS-ARTEX (T2) |
| `done<N>.txt (e.g. done10.txt)` | Unattributed (DEUTZ updater supply chain) | Version-stamped completion marker; not evidence of data loss | low | MSFT-20261214 (T2) |
| `bk_<USERNAME>.txt` | Unattributed (DEUTZ updater supply chain) | Recovered browser keys written by zzd32/zzd64.dll | medium | MSFT-20261214 (T2) |
| `zz<intent number>[descriptor] (e.g. zz9911probe, zz11965_cfg, zz11694probe)` | ARTEX (generic) | Intent-ID naming seen in several ARTEX-confirmed breaches (files, folders, URL paths). The zz prefix may come from the operator or an unidentified fork | medium | MSFT-20261214 (T2) |
| `pwn*.aspx` | AntiFox (ARTEX-family fork) | ASPX webshell in upload dir, created by w3wp.exe (also cfg*.txt, wc*.txt, el*.txt staging) | high | AWN-20261110 (T2) |
| `artex-exec-*` | ARTEX (tool) | Temp directory prefix ARTEX creates for each privileged exec (server/execpriv_unix.go os.MkdirTemp) | medium | ARTEX-SRC (T3) |
| `artex-w-*` | ARTEX (tool) | Kubernetes worker pod name artex-w-<taskhash>-<6 hex> (v0.7.2 sandbox/kube.go kubePodName); k8s audit logs on a cluster running ARTEX | medium | ARTEX-SRC-v072 (T3) |
| `artex-p-*` | ARTEX (tool) | Kubernetes per-task egress proxy pod/service name artex-p-<taskhash> (v0.7.2 sandbox/kube.go) | medium | ARTEX-SRC-v072 (T3) |
| `%TEMP%\artex_*.b64` | ARTEX (generic) | Temporary Base64 command output written during database and privilege discovery | high | AWN-20261202 (T2) |
| `i###probe.aspx` | AntiFox operator (Arctic Wolf) | SharePoint write-test file (### is three digits; .html, .js, .xml, .svg, .xsl and .xhtml variants too), uploaded then bulk-deleted. Names are generated per task, so hunt the behaviour | low | AWN-20261203 (T2) |
| `i###_probe.txt` | AntiFox operator (Arctic Wolf) | SharePoint write-test file (### is three digits; .html, .js, .xml, .svg, .xsl and .xhtml variants too), uploaded then bulk-deleted. Names are generated per task, so hunt the behaviour | low | AWN-20261203 (T2) |
| `i###plain.aspx` | AntiFox operator (Arctic Wolf) | SharePoint write-test file (### is three digits; .html, .js, .xml, .svg, .xsl and .xhtml variants too), uploaded then bulk-deleted. Names are generated per task, so hunt the behaviour | low | AWN-20261203 (T2) |
| `i###page.aspx` | AntiFox operator (Arctic Wolf) | SharePoint write-test file (### is three digits; .html, .js, .xml, .svg, .xsl and .xhtml variants too), uploaded then bulk-deleted. Names are generated per task, so hunt the behaviour | low | AWN-20261203 (T2) |

## path (20)

| Indicator | Actor | Context | Confidence | Sources (tier) |
|---|---|---|---|---|
| `C:\ProgramData\artx5v\` | VAPOR PANDA | ARTEX working directory | high | CS-20261029 (T2), S1-20261113 (T2) |
| `C:\Windows\Temp\artx_*` | Unattributed | artx_ prefixed files | high | HUNTRESS-20261207 (T2), SOPHOS-XOPS-ARTEX (T2) |
| `C:\Users\Public\artx*.ps1` | Unattributed | artx prefixed PowerShell scripts | high | HUNTRESS-20261207 (T2) |
| `/tmp/zz*.jsp` | Unattributed | zz-prefixed JSP files (Tomcat intrusion) | high | HUNTRESS-20261207 (T2) |
| `/tmp/zzorig.txt` | Unattributed | Staging file deleted by attacker | high | HUNTRESS-20261207 (T2) |
| `/app/artex` | ARTEX (generic) | ARTEX container binary; parent of sh -c | high | S1-20261113 (T2) |
| `/opt/artex/` | ARTEX (tool) | Install/data directory (/opt/artex/keys, /opt/artex/data/tasks); also seen by Sophos | high | ARTEX-SRC (T3) |
| `/etc/ispip.clang.cn/all_cn.txt` | Unattributed (financial campaign) | File on ARTEX host | medium | SOPHOS-CTU-202611 (T2) |
| `C:\ProgramData\zz9911probe\` | Unattributed (DEUTZ updater supply chain) | Staging and component directory (host and user subfolders) | high | MSFT-20261214 (T2) |
| `C:\ProgramData\Microsoft\Windows\Start Menu\Programs\Startup\zz9911*` | Unattributed (DEUTZ updater supply chain) | All-users Startup persistence (zz9911.exe, zz9911.lnk, zz9911*.vbs) | high | MSFT-20261214 (T2) |
| `C:\Windows\SysWOW64\GroupPolicy\Machine\Scripts\Startup\zz9911gpo.vbs` | Unattributed (DEUTZ updater supply chain) | GPO Startup script placed by the compromised updater | high | MSFT-20261214 (T2) |
| `/etc/cron.d/artx-ngx` | Unattributed (ARTEX, developer-platform breaches) | Chainstack breach, Linux Kubernetes nodes: cron job that runs a chisel reverse tunnel | high | WIZ-20261216 (T2), CHAINSTACK-20261103 (T4) |
| `/etc/artx-ngx-node.sh` | Unattributed (ARTEX, developer-platform breaches) | Chainstack breach, Linux Kubernetes nodes: persistence script | high | WIZ-20261216 (T2), CHAINSTACK-20261103 (T4) |
| `/usr/local/bin/artx-ngx-chisel` | Unattributed (ARTEX, developer-platform breaches) | Chainstack breach, Linux Kubernetes nodes: chisel binary | high | WIZ-20261216 (T2), CHAINSTACK-20261103 (T4) |
| `/tmp/.kestrel-<8 hex>/` | KESTREL (ARTEX fork) | Folder on the VICTIM host that holds its chisel tunnel client (ch) and run.log (tunnel/plan.go) | high | KESTREL-SRC (T3) |
| `%TEMP%\kestrel_<12 hex>.b64` | KESTREL (ARTEX fork) | Temporary file on a Windows VICTIM host, decoded with certutil and then deleted (session/http_shell.go) | high | KESTREL-SRC (T3) |
| `:\Windows\Temp\artx` | ARTEX (generic) | Listed in CISA ARTEX Sigma rule 261455 (no per-value context given) | medium | CISA-SIGMA-261455 (T1) |
| `:\ProgramData\artx` | ARTEX (generic) | Listed in CISA ARTEX Sigma rule 261455 (no per-value context given) | medium | CISA-SIGMA-261455 (T1) |
| `:\ProjectX\Merman_New\` | ARTEX (generic) | Listed in CISA ARTEX Sigma rule 261455 (no per-value context given) | medium | CISA-SIGMA-261455 (T1) |
| `C:\ProgramData\winsvc.exe` | Unattributed (NemesIIS, ARTEX panel) | FleetAgent V8 backdoor location, run every five minutes by scheduled task WinWatchdog | high | ESENTIRE-20261210 (T2), CHECKPOINT-20261216 (T2) |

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

## docker-image (10)

| Indicator | Actor | Context | Confidence | Sources (tier) |
|---|---|---|---|---|
| `tomicdd/artex` | ARTEX (generic) | Docker image of ARTEX; treat internal pulls as suspicious | high | S1-20261113 (T2), CISA-SIGMA-261455 (T1) |
| `congdonglinux/artex` | ARTEX (generic) | Docker image of ARTEX; treat internal pulls as suspicious | high | S1-20261113 (T2), CISA-SIGMA-261455 (T1) |
| `ghcr.io/baarai/artex` | ARTEX (tool) | Official console image (also -runner, -worker, -egress-proxy) | high | ARTEX-SRC (T3) |
| `ghcr.io/3169417664/kaiyang` | Kaiyang (ARTEX fork) | Kaiyang console image (docker-compose.yml); treat internal pulls as suspicious | high | KAIYANG-SRC (T3) |
| `ruoji6/artex` | RuoJi6 ARTEX (fork) | Console image (docker-compose.yml default); treat internal pulls as suspicious | high | RUOJI6-SRC (T3) |
| `ruoji6/artex-gateway` | RuoJi6 ARTEX (fork) | Gateway image (docker-compose.yml default); treat internal pulls as suspicious | high | RUOJI6-SRC (T3) |
| `ghcr.io/burakkocer/penx` | PenX (ARTEX fork) | PenX console image (also -runner and -worker); treat internal pulls as suspicious | high | PENX-SRC (T3) |
| `ruoji6/yueluo` | YUELuo (ARTEX fork) | YUELuo console image (docker-compose.yml default); treat internal pulls as suspicious | high | YUELUO-SRC (T3) |
| `ghcr.io/jaewonb37/artex-strike` | Artex Strike (ARTEX fork) | Artex Strike console image (docker-compose.yml); treat internal pulls as suspicious | high | ARTEXSTRIKE-SRC (T3) |
| `ghcr.io/chu0119/pojun` | Pojun (ARTEX fork) | Pojun console image (docker-compose.yml); treat internal pulls as suspicious | high | POJUN-SRC (T3) |

## av-detection (7)

| Indicator | Actor | Context | Confidence | Sources (tier) |
|---|---|---|---|---|
| `Behavior:Win64/ArtexAI` | ARTEX (generic) | Microsoft Defender Antivirus behavioural detection | high | MSFT-20261125 (T2) |
| `ATK/Artex-A` | ARTEX (generic) | Sophos anti-malware detection for ARTEX tooling | high | SOPHOS-XOPS-ARTEX (T2) |
| `ATK/Artex-B` | ARTEX (generic) | Sophos anti-malware detection for ARTEX tooling | high | SOPHOS-XOPS-ARTEX (T2) |
| `ATK/Artex-C` | ARTEX (generic) | Sophos anti-malware detection for ARTEX tooling | high | SOPHOS-XOPS-ARTEX (T2) |
| `Troj/Bckdr-SDA` | Unattributed | Sophos detection listed for malware in ARTEX-driven intrusions | medium | SOPHOS-XOPS-ARTEX (T2) |
| `Troj/Loader-TU` | Unattributed | Sophos detection listed for malware in ARTEX-driven intrusions | medium | SOPHOS-XOPS-ARTEX (T2) |
| `Linux/Agent-KD` | Unattributed | Sophos detection listed for malware in ARTEX-driven intrusions | medium | SOPHOS-XOPS-ARTEX (T2) |

## uri-path (12)

| Indicator | Actor | Context | Confidence | Sources (tier) |
|---|---|---|---|---|
| `/zzz-nonexistent-xyz123` | ARTEX (generic) | Placeholder 404 probe path used by ARTEX agents | high | WIZ-20261022 (T2), DATADOG-20261109 (T2) |
| `/sso?jwt=eyJhbGciOiJub25lIn0` | Storm-0940 | SSO/OAuth abuse probe seen in ARTEX-linked activity (alg=none JWT, invalid state) | medium | WIZ-20261022 (T2) |
| `/sign_in/oauth/microsoft/callback?code=AAAA&state=notvalidb64!!` | Storm-0940 | SSO/OAuth abuse probe seen in ARTEX-linked activity (alg=none JWT, invalid state) | medium | WIZ-20261022 (T2) |
| `/zz9911b/c.php` | Unattributed (DEUTZ updater supply chain) | HTTPS POST collector on deutz-diagnose.de (?h=<host>_<tag>_p<part>&t=v10 / t=f10) | high | MSFT-20261214 (T2) |
| `/zz9911b/b.php` | Unattributed (DEUTZ updater supply chain) | Host identity and downloader status reporting on deutz-diagnose.de | high | MSFT-20261214 (T2) |
| `/zz9911b/p.ps1` | Unattributed (DEUTZ updater supply chain) | PowerShell download path on deutz-diagnose.de (early beacon variant) | high | MSFT-20261214 (T2) |
| `/zz9911b/g.php` | Unattributed (DEUTZ updater supply chain) | PowerShell download path on deutz-diagnose.de (beacon variant) | high | MSFT-20261214 (T2) |
| `/zz9977b/c.php` | Unattributed (DEUTZ updater supply chain) | Later collector path seen in passive DNS with the intent number incremented (not directly confirmed by Microsoft) | medium | MSFT-20261214 (T2) |
| `/zzzrandom12345` | ARTEX (generic) | Generated canary path, reused across organisations | high | UNIT42-20261030 (T2) |
| `/artx-beacon` | Unattributed (ARTEX, developer-platform breaches) | Chainstack breach: path the artx-guard systemd timer calls (185.242.233.68:8088) | high | WIZ-20261216 (T2), CHAINSTACK-20261103 (T4) |
| `/api/neuroartex/beacon/` | NeuroArtex (ARTEX fork) | Callback path of the built-in implant: POST .../enroll, then .../<session>/checkin and .../<session>/result (c2/adapters/native_beacon_template.py). Seen leaving a VICTIM host | high | NEUROARTEX-SRC (T3) |
| `/oob/oob_<32 hex>` | ARTEX (tool) | Path a VICTIM requests on the operator's server when a blind probe works and the operator runs ARTEX's own HTTP callback listener (oob/oob.go). Off by default; the operator's base URL may add a prefix. New in v0.7.3 | medium | ARTEX-SRC-v073 (T3) |

## s3-key (4)

| Indicator | Actor | Context | Confidence | Sources (tier) |
|---|---|---|---|---|
| `zzz_nonexistent_abc.txt` | ARTEX (generic) | Placeholder S3 object key probe | high | DATADOG-20261109 (T2) |
| `nonexistent-i3185` | ARTEX (generic) | Canary S3 object key | high | UNIT42-20261030 (T2) |
| `zz-no-such-key-1a2b3c.html` | ARTEX (generic) | Canary S3 object key | high | UNIT42-20261030 (T2) |
| `Notexist-xyz` | ARTEX (generic) | Placeholder S3 object key probe | high | DATADOG-20261109 (T2), CISA-SIGMA-261455 (T1) |

## banner-sha1 (1)

| Indicator | Actor | Context | Confidence | Sources (tier) |
|---|---|---|---|---|
| `c370d03542ed2ec696f7337940b14652e98e9bab` | AntiFox (ARTEX-family fork) | AntiFox web banner hash | high | AWN-20261110 (T2) |

## ipv4 (2974)

_2661 low-confidence IPs (mostly exposed ARTEX consoles from Talos/ReversingLabs scanning) are not listed here; see [blocklists/ipv4-hunt-low.txt](blocklists/ipv4-hunt-low.txt). Hunt only._

| Indicator | Actor | Context | Confidence | Sources (tier) |
|---|---|---|---|---|
| `144[.]172[.]64[.]60` | Storm-0940 | ConnectWise campaign infrastructure / password spray | high | FBI-FLASH-261113 (T1), MSFT-20261021 (T2), S1-20261113 (T2), TODYL-20261116 (T4), WIZ-20261022 (T2), CISA-SIGMA-261455 (T1), HUNTRESS-20261016 (T2) |
| `144[.]172[.]64[.]99` | Storm-0940 | ConnectWise campaign infrastructure / password spray | high | FBI-FLASH-261113 (T1), MSFT-20261021 (T2), S1-20261113 (T2), TODYL-20261116 (T4), WIZ-20261022 (T2), CISA-SIGMA-261455 (T1), HUNTRESS-20261016 (T2) |
| `144[.]172[.]64[.]128` | Storm-0940 | ConnectWise campaign infrastructure / password spray | high | FBI-FLASH-261113 (T1), MSFT-20261021 (T2), S1-20261113 (T2), TODYL-20261116 (T4), WIZ-20261022 (T2), CISA-SIGMA-261455 (T1), HUNTRESS-20261016 (T2) |
| `187[.]15[.]88[.]186` | Storm-0940 | Transient VPN IPs, Graph API via compromised apps (Oct 15-16 2026) | medium | MSFT-20261021 (T2), FBI-FLASH-261113 (T1), S1-20261113 (T2), CISA-SIGMA-261455 (T1) |
| `187[.]15[.]89[.]186` | Storm-0940 | Transient VPN IPs, Graph API via compromised apps (Oct 15-16 2026) | medium | MSFT-20261021 (T2), FBI-FLASH-261113 (T1), S1-20261113 (T2), CISA-SIGMA-261455 (T1) |
| `187[.]15[.]90[.]217` | Storm-0940 | Transient VPN IPs, Graph API via compromised apps (Oct 15-16 2026) | medium | MSFT-20261021 (T2), FBI-FLASH-261113 (T1), S1-20261113 (T2), CISA-SIGMA-261455 (T1) |
| `104[.]194[.]150[.]21` | Storm-0940 | Per Wiz (via Todyl) | medium | TODYL-20261116 (T4), WIZ-20261022 (T2), CISA-SIGMA-261455 (T1) |
| `167[.]88[.]172[.]97` | Storm-0940 | Per Wiz (via Todyl) | medium | TODYL-20261116 (T4), WIZ-20261022 (T2), CISA-SIGMA-261455 (T1) |
| `199[.]19[.]95[.]66` | Storm-3358 | WISP C2 nodes | high | MSFT-20261106 (T2), FBI-FLASH-261113 (T1), TODYL-20261116 (T4), S1-20261113 (T2), CISA-SIGMA-261455 (T1) |
| `199[.]19[.]95[.]67` | Storm-3358 | WISP C2 nodes | high | MSFT-20261106 (T2), FBI-FLASH-261113 (T1), TODYL-20261116 (T4), S1-20261113 (T2), CISA-SIGMA-261455 (T1) |
| `199[.]19[.]95[.]68` | Storm-3358 | WISP C2 nodes | high | MSFT-20261106 (T2), FBI-FLASH-261113 (T1), TODYL-20261116 (T4), S1-20261113 (T2), CISA-SIGMA-261455 (T1) |
| `91[.]92[.]240[.]238` | Storm-3358 | ARTEX servers | high | MSFT-20261106 (T2), FBI-FLASH-261113 (T1), TODYL-20261116 (T4), S1-20261113 (T2), CISA-SIGMA-261455 (T1) |
| `85[.]11[.]168[.]45` | Storm-3358 | ARTEX servers | high | MSFT-20261106 (T2), FBI-FLASH-261113 (T1), TODYL-20261116 (T4), S1-20261113 (T2), CISA-SIGMA-261455 (T1) |
| `178[.]16[.]54[.]129` | Storm-3358 | ARTEX servers | high | MSFT-20261106 (T2), FBI-FLASH-261113 (T1), TODYL-20261116 (T4), S1-20261113 (T2), CISA-SIGMA-261455 (T1) |
| `31[.]77[.]229[.]35` | Storm-3358 | ARTEX servers | high | MSFT-20261106 (T2), FBI-FLASH-261113 (T1), TODYL-20261116 (T4), S1-20261113 (T2), CISA-SIGMA-261455 (T1), NYDFS-20261121 (T1) |
| `85[.]11[.]167[.]52` | Storm-3358 | C2 server | high | MSFT-20261106 (T2), FBI-FLASH-261113 (T1), TODYL-20261116 (T4), S1-20261113 (T2), CISA-SIGMA-261455 (T1) |
| `38[.]244[.]50[.]120` | Unknown (South Korea financial campaign) | ARTEX console (ports 443, 8090); Zscaler: jump server and default route to targets | high | CS-20261007 (T2), FBI-FLASH-261113 (T1), S1-20261113 (T2), ZSCALER-20261021 (T2), CISA-SIGMA-261455 (T1) |
| `101[.]53[.]80[.]20` | Unknown (South Korea financial campaign) | Proxy | medium | CS-20261007 (T2), FBI-FLASH-261113 (T1), S1-20261113 (T2), CISA-SIGMA-261455 (T1) |
| `205[.]214[.]59[.]31` | Unknown (South Korea financial campaign) | Proxy (Zscaler: upstream SOCKS proxy on :443) | medium | CS-20261007 (T2), FBI-FLASH-261113 (T1), S1-20261113 (T2), ZSCALER-20261021 (T2), CISA-SIGMA-261455 (T1) |
| `124[.]155[.]252[.]63` | Unknown (South Korea financial campaign) | Proxy | medium | CS-20261007 (T2), FBI-FLASH-261113 (T1), S1-20261113 (T2), CISA-SIGMA-261455 (T1) |
| `154[.]201[.]79[.]246` | Unknown (South Korea financial campaign) | Proxy (Zscaler: proxy pool API on :443) | medium | CS-20261007 (T2), FBI-FLASH-261113 (T1), S1-20261113 (T2), ZSCALER-20261021 (T2), CISA-SIGMA-261455 (T1) |
| `23[.]248[.]249[.]90` | Unknown (South Korea financial campaign) | Proxy | medium | CS-20261007 (T2), FBI-FLASH-261113 (T1), S1-20261113 (T2), CISA-SIGMA-261455 (T1) |
| `23[.]158[.]220[.]98` | Unknown (South Korea financial campaign) | Proxy | medium | CS-20261007 (T2), FBI-FLASH-261113 (T1), S1-20261113 (T2), CISA-SIGMA-261455 (T1) |
| `103[.]248[.]148[.]84` | Unknown (South Korea financial campaign) | Proxy | medium | CS-20261007 (T2), FBI-FLASH-261113 (T1), S1-20261113 (T2), CISA-SIGMA-261455 (T1) |
| `203[.]160[.]133[.]172` | Unknown (South Korea financial campaign) | Proxy | medium | CS-20261007 (T2), FBI-FLASH-261113 (T1), S1-20261113 (T2), CISA-SIGMA-261455 (T1) |
| `209[.]209[.]85[.]38` | Unknown (South Korea financial campaign) | Proxy | medium | CS-20261007 (T2), FBI-FLASH-261113 (T1), S1-20261113 (T2), CISA-SIGMA-261455 (T1) |
| `45[.]153[.]126[.]223` | VAPOR PANDA | BLOODALCHEMY C2 resolution | high | CS-20261029 (T2), S1-20261113 (T2), CISA-SIGMA-261455 (T1) |
| `89[.]46[.]234[.]50` | VAPOR PANDA | BLOODALCHEMY C2 resolution | high | CS-20261029 (T2), S1-20261113 (T2), CISA-SIGMA-261455 (T1) |
| `192[.]121[.]47[.]20` | VAPOR PANDA | BLOODALCHEMY C2 resolution | high | CS-20261029 (T2), S1-20261113 (T2), CISA-SIGMA-261455 (T1) |
| `102[.]216[.]154[.]102` | ARTEX (generic) | ARTEX in AWS | medium | DATADOG-20261109 (T2), S1-20261113 (T2), CISA-SIGMA-261455 (T1) |
| `103[.]54[.]154[.]32` | ARTEX (generic) | ARTEX in AWS | medium | DATADOG-20261109 (T2), S1-20261113 (T2), CISA-SIGMA-261455 (T1) |
| `103[.]54[.]154[.]40` | ARTEX (generic) | ARTEX in AWS | medium | DATADOG-20261109 (T2), S1-20261113 (T2), CISA-SIGMA-261455 (T1) |
| `118[.]107[.]47[.]11` | ARTEX (generic) | Open directory :9999 | medium | S1-20261113 (T2), TALOS-RL-202611 (T2) |
| `130[.]94[.]31[.]86` | ARTEX (generic) | Open directory :18888, ARTEX panel :878 | medium | S1-20261113 (T2) |
| `149[.]88[.]85[.]20` | ARTEX (generic) | Open directory :8899 | medium | S1-20261113 (T2) |
| `154[.]36[.]136[.]197` | ARTEX (generic) | ARTEX in AWS | medium | DATADOG-20261109 (T2), S1-20261113 (T2), CISA-SIGMA-261455 (T1) |
| `154[.]36[.]136[.]23` | ARTEX (generic) | ARTEX in AWS | medium | DATADOG-20261109 (T2), S1-20261113 (T2), CISA-SIGMA-261455 (T1) |
| `154[.]64[.]252[.]77` | ARTEX (generic) | ARTEX in AWS | medium | DATADOG-20261109 (T2), S1-20261113 (T2), CISA-SIGMA-261455 (T1) |
| `156[.]251[.]11[.]39` | ARTEX (generic) | ARTEX panel :8787, SMB toolkit | medium | S1-20261113 (T2) |
| `157[.]22[.]126[.]128` | ARTEX (generic) | Recon against Azure AI workloads | medium | S1-20261113 (T2), MSFT-20261105 (T2), CISA-SIGMA-261455 (T1), WIZ-20261123 (T2) |
| `169[.]128[.]55[.]214` | ARTEX (generic) | ARTEX in AWS | medium | DATADOG-20261109 (T2), S1-20261113 (T2), CISA-SIGMA-261455 (T1) |
| `199[.]19[.]77[.]18` | ARTEX (generic) | Tor exit node | medium | S1-20261113 (T2), MSFT-20261105 (T2), CISA-SIGMA-261455 (T1) |
| `199[.]19[.]77[.]84` | ARTEX (generic) | Suspected ARTEX use | medium | S1-20261113 (T2), MSFT-20261105 (T2), CISA-SIGMA-261455 (T1), WIZ-20261123 (T2) |
| `202[.]95[.]14[.]60` | ARTEX (generic) | Open directory :18090 | medium | S1-20261113 (T2) |
| `212[.]129[.]221[.]26` | ARTEX (generic) | Open directory :8080 | medium | S1-20261113 (T2), TALOS-RL-202611 (T2) |
| `23[.]248[.]226[.]250` | Unknown (South Korea financial campaign) | SentinelOne: jump server, open directory :18099, JNDI/LDAP :8001. Zscaler: work server (roles differ) | medium | S1-20261113 (T2), ZSCALER-20261021 (T2), CISA-SIGMA-261455 (T1) |
| `45[.]145[.]228[.]25` | ARTEX (generic) | ARTEX in AWS | medium | DATADOG-20261109 (T2), S1-20261113 (T2), TALOS-RL-202611 (T2), CISA-SIGMA-261455 (T1) |
| `65[.]87[.]223[.]26` | ARTEX (generic) | Shell commands in user agents | medium | S1-20261113 (T2), MSFT-20261105 (T2), CISA-SIGMA-261455 (T1) |
| `82[.]158[.]88[.]233` | ARTEX (generic) | ARTEX in AWS | medium | DATADOG-20261109 (T2), S1-20261113 (T2), TALOS-RL-202611 (T2), CISA-SIGMA-261455 (T1) |
| `88[.]229[.]22[.]232` | ARTEX (generic) | ARTEX in AWS | medium | DATADOG-20261109 (T2), S1-20261113 (T2), CISA-SIGMA-261455 (T1) |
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
| `149[.]255[.]35[.]138` | ARTEX (generic) | FBI PSA source IP (proxy/VPN, may be reassigned) | medium | FBI-PSA-261205 (T1), CISA-SIGMA-261455 (T1), WIZ-20261123 (T2) |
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
| `31[.]40[.]205[.]155` | ARTEX (generic) | Serves WWW-Authenticate: Basic realm="ARTEX" and a Sub2API LLM gateway on 8080/tcp; self-registration, API reads, source-map harvesting and IdP probing. Unit 42: indicator, no need to block | medium | UNIT42-20261030 (T2) |
| `173[.]254[.]220[.]78` | ARTEX (generic) | Same Sub2API gateway; consumer-site recon, config harvesting, account-recovery probing, denied IAP requests | medium | UNIT42-20261030 (T2) |
| `134[.]122[.]137[.]132` | ARTEX (generic) | ARTEX host with an open directory of attack tooling (relay, RDP, web shell and heap-dump scripts) (AhnLab) | medium | CISA-SIGMA-261455 (T1), AHNLAB-20261014 (T2) |
| `47[.]79[.]4[.]33` | AntiFox (ARTEX-family fork) | AntiFox-linked source infrastructure (Alibaba Cloud) | medium | AWN-20261110 (T2), ESENTIRE-20261201 (T2) |
| `8[.]208[.]101[.]210` | AntiFox (ARTEX-family fork) | AntiFox-linked source infrastructure (Alibaba Cloud) | medium | AWN-20261110 (T2), CISA-SIGMA-261455 (T1), WIZ-20261123 (T2) |
| `104[.]207[.]150[.]173` | ARTEX (generic) | ARTEX infrastructure seen by Talos/ReversingLabs (largely exposed consoles): hunt, not proof of misuse. ARTEX operator host; Vultr, Late Oct-Nov 1 2026 (Wiz) | medium | TALOS-RL-202611 (T2), CISA-SIGMA-261455 (T1), WIZ-20261123 (T2) |
| `134[.]122[.]163[.]240` | ARTEX (generic) | ARTEX infrastructure seen by Talos/ReversingLabs (largely exposed consoles): hunt, not proof of misuse. Used with stolen cloud or identity credentials; CTG Server, Nov 3-23 2026; framework not stated per IP (Wiz) | medium | TALOS-RL-202611 (T2), CISA-SIGMA-261455 (T1), WIZ-20261123 (T2) |
| `104[.]223[.]55[.]96` | ARTEX (generic) | On the Talos/ReversingLabs ARTEX infrastructure list, and one of three attack servers JPCERT/CC investigated (AOF server or proxy, role not stated). These servers often go dark within days | medium | TALOS-RL-202611 (T2), JPCERT-20261214 (T1) |
| `204[.]194[.]51[.]54` | ARTEX (generic) | ARTEX infrastructure seen by Talos/ReversingLabs (largely exposed consoles): hunt, not proof of misuse. ARTEX host with an open directory of attack tooling (AhnLab) | medium | TALOS-RL-202611 (T2), CISA-SIGMA-261455 (T1), AHNLAB-20261014 (T2) |
| `15[.]235[.]160[.]67` | ARTEX (generic) | ARTEX infrastructure seen by Talos/ReversingLabs (largely exposed consoles): hunt, not proof of misuse. Listed in the NYDFS ARTEX alert, no per-value context | medium | TALOS-RL-202611 (T2), CISA-SIGMA-261455 (T1), NYDFS-20261121 (T1) |
| `185[.]242[.]233[.]68` | Unattributed (ARTEX, developer-platform breaches) | Chainstack breach, 30 Oct to 2 Nov 2026: chisel SOCKS on 10800/tcp, artx-guard beacon on 8088/tcp, relay on 39443/tcp, and use of a stolen VPN peer key | medium | WIZ-20261216 (T2), CHAINSTACK-20261103 (T4) |
| `187[.]15[.]134[.]45` | Unattributed (ARTEX, developer-platform breaches) | Chainstack breach: production secret reads, key creation and Kubernetes actions, 30 to 31 Oct 2026 | medium | WIZ-20261216 (T2), CHAINSTACK-20261103 (T4) |
| `187[.]15[.]134[.]77` | Unattributed (ARTEX, developer-platform breaches) | Chainstack breach: DNS and edge token use and development cluster access, 30 to 31 Oct 2026 | medium | WIZ-20261216 (T2), CHAINSTACK-20261103 (T4) |
| `187[.]15[.]134[.]80` | Unattributed (ARTEX, developer-platform breaches) | Chainstack breach: stolen development cloud credentials and DNS writes, 29 Oct 2026 | medium | WIZ-20261216 (T2), CHAINSTACK-20261103 (T4) |
| `18[.]237[.]52[.]142` | Unattributed (ARTEX, developer-platform breaches) | Chainstack breach: stolen access-gateway machine identities and production secret reads, 29 Oct 2026; AWS address, so reassignable | medium | WIZ-20261216 (T2), CHAINSTACK-20261103 (T4) |
| `42[.]200[.]173[.]80` | Unattributed (ARTEX, developer-platform breaches) | Apify breach, 9 to 10 Nov 2026: confirmed attacker source; Apify says it may be a proxy or a compromised host | medium | WIZ-20261216 (T2), APIFY-20261214 (T4) |
| `42[.]3[.]10[.]187` | Unattributed (ARTEX, developer-platform breaches) | Apify breach, 9 to 10 Nov 2026: confirmed attacker source; Apify says it may be a proxy or a compromised host | medium | WIZ-20261216 (T2), APIFY-20261214 (T4) |
| `38[.]182[.]101[.]40` | Unattributed (ARTEX, developer-platform breaches) | Apify breach, 9 to 10 Nov 2026: confirmed attacker source; Apify says it may be a proxy or a compromised host | medium | WIZ-20261216 (T2), APIFY-20261214 (T4) |
| `122[.]116[.]37[.]157` | Unattributed (ARTEX, developer-platform breaches) | Apify breach, 9 to 10 Nov 2026: confirmed attacker source; Apify says it may be a proxy or a compromised host | medium | WIZ-20261216 (T2), APIFY-20261214 (T4) |
| `38[.]179[.]81[.]114` | Unattributed (ARTEX, developer-platform breaches) | Apify breach, 9 to 10 Nov 2026: confirmed attacker source; Apify says it may be a proxy or a compromised host | medium | WIZ-20261216 (T2), APIFY-20261214 (T4) |
| `46[.]236[.]220[.]11` | Unattributed (ARTEX, developer-platform breaches) | Apify breach, 9 to 10 Nov 2026: confirmed attacker source; Apify says it may be a proxy or a compromised host | medium | WIZ-20261216 (T2), APIFY-20261214 (T4) |
| `80[.]47[.]64[.]6` | Unattributed (ARTEX, developer-platform breaches) | Apify breach, 9 to 10 Nov 2026: confirmed attacker source; Apify says it may be a proxy or a compromised host | medium | WIZ-20261216 (T2), APIFY-20261214 (T4) |
| `209[.]9[.]200[.]117` | Unattributed (ARTEX, developer-platform breaches) | Apify breach, 9 to 10 Nov 2026: confirmed attacker source; Apify says it may be a proxy or a compromised host | medium | WIZ-20261216 (T2), APIFY-20261214 (T4) |
| `95[.]0[.]130[.]25` | Unattributed (ARTEX, developer-platform breaches) | Apify breach, 9 to 10 Nov 2026: confirmed attacker source; Apify says it may be a proxy or a compromised host | medium | WIZ-20261216 (T2), APIFY-20261214 (T4) |
| `192[.]186[.]63[.]65` | Unattributed (ARTEX, developer-platform breaches) | Apify breach, 9 to 10 Nov 2026: confirmed attacker source; Apify says it may be a proxy or a compromised host | medium | WIZ-20261216 (T2), APIFY-20261214 (T4) |
| `58[.]152[.]26[.]217` | Unattributed (ARTEX, developer-platform breaches) | Apify breach, 9 to 10 Nov 2026: confirmed attacker source; Apify says it may be a proxy or a compromised host | medium | WIZ-20261216 (T2), APIFY-20261214 (T4) |
| `192[.]142[.]18[.]138` | Unattributed (ARTEX, developer-platform breaches) | Airbyte breach, from 16 Nov 2026: attacker address. Airbyte says the framework was most likely ARTEX | medium | WIZ-20261216 (T2), AIRBYTE-20261201 (T4) |
| `70[.]36[.]107[.]74` | Unattributed (ARTEX, developer-platform breaches) | Railway breach: server that hosted Ling, which Wiz calls a rebranded ARTEX, and an LLM key checker, mid Oct to 18 Nov 2026 | medium | WIZ-20261216 (T2) |
| `211[.]154[.]22[.]69` | ARTEX (generic) | ARTEX infrastructure seen by Talos/ReversingLabs (largely exposed consoles): hunt, not proof of misuse. Listed in the NYDFS ARTEX alert, no per-value context | medium | TALOS-RL-202611 (T2), NYDFS-20261121 (T1) |
| `102[.]220[.]162[.]119` | ARTEX (generic) | ARTEX infrastructure seen by Talos/ReversingLabs (largely exposed consoles): hunt, not proof of misuse. Listed in the NYDFS ARTEX alert, no per-value context | medium | TALOS-RL-202611 (T2), NYDFS-20261121 (T1) |
| `85[.]239[.]144[.]84` | ARTEX (generic) | Server running ARTEX, RedAmon, Ollama and a NukeRAT team server on 9000/tcp (ReversingLabs, Dec 2026); also on the Talos/ReversingLabs ARTEX list | medium | TALOS-RL-202611 (T2), RL-NUKERAT-202612 (T2) |
| `23[.]248[.]226[.]251` | Unknown (South Korea financial campaign) | Work server (Zscaler); same operator as jump server 38.244.50.120 | medium | ZSCALER-20261021 (T2), CISA-SIGMA-261455 (T1) |
| `23[.]248[.]226[.]252` | Unknown (South Korea financial campaign) | Work server (Zscaler); same operator as jump server 38.244.50.120 | medium | ZSCALER-20261021 (T2), CISA-SIGMA-261455 (T1) |
| `23[.]248[.]226[.]253` | Unknown (South Korea financial campaign) | Work server (Zscaler); same operator as jump server 38.244.50.120 | medium | ZSCALER-20261021 (T2), CISA-SIGMA-261455 (T1) |
| `23[.]248[.]226[.]254` | Unknown (South Korea financial campaign) | Work server (Zscaler); same operator as jump server 38.244.50.120 | medium | ZSCALER-20261021 (T2), CISA-SIGMA-261455 (T1) |
| `161[.]8[.]161[.]140` | Unknown (South Korea financial campaign) | Upstream SOCKS proxy on :11005 (Zscaler) | medium | ZSCALER-20261021 (T2), CISA-SIGMA-261455 (T1) |
| `45[.]61[.]137[.]16` | Unnamed (Unit 42 AI-decoy operation) | Listed for the ARTEX operation that used Unit 42's Ollama decoys as an LLM backend, 26 Oct to 2 Dec 2026 (role of each IP not stated); also listed by eSentire (no further context) | medium | UNIT42-20261221 (T2), ESENTIRE-20261201 (T2) |
| `23[.]132[.]132[.]30` | CyberSuperMan (Group-IB) | Operator console: rebranded ARTEX login page "airsuperMAN" on 19000/tcp | medium | GROUPIB-20261210 (T2) |
| `154[.]36[.]161[.]241` | CyberSuperMan (Group-IB) | Operator console: rebranded ARTEX login page "airsuperMAN" on 19000/tcp; also exposed a /leak exfiltration endpoint | medium | GROUPIB-20261210 (T2) |
| `23[.]132[.]132[.]70` | CyberSuperMan (Group-IB) | Operator console: rebranded ARTEX login page "airsuperMAN" on 19000/tcp, recorded 16 to 24 Nov 2026 | medium | GROUPIB-20261210 (T2) |
| `186[.]244[.]247[.]196` | CyberSuperMan (Group-IB) | Operator console: rebranded ARTEX login page "airsuperMAN" on 19000/tcp, recorded 21 Nov 2026 | medium | GROUPIB-20261210 (T2) |
| `49[.]77[.]53[.]44` | Unnamed (Unit 42 AI-decoy operation) | Listed for the ARTEX operation that used Unit 42's Ollama decoys as an LLM backend, 26 Oct to 2 Dec 2026 (role of each IP not stated) | medium | UNIT42-20261221 (T2) |
| `49[.]77[.]53[.]45` | Unnamed (Unit 42 AI-decoy operation) | Listed for the ARTEX operation that used Unit 42's Ollama decoys as an LLM backend, 26 Oct to 2 Dec 2026 (role of each IP not stated) | medium | UNIT42-20261221 (T2) |
| `49[.]77[.]53[.]54` | Unnamed (Unit 42 AI-decoy operation) | Listed for the ARTEX operation that used Unit 42's Ollama decoys as an LLM backend, 26 Oct to 2 Dec 2026 (role of each IP not stated) | medium | UNIT42-20261221 (T2) |
| `58[.]213[.]79[.]138` | Unnamed (Unit 42 AI-decoy operation) | Listed for the ARTEX operation that used Unit 42's Ollama decoys as an LLM backend, 26 Oct to 2 Dec 2026 (role of each IP not stated) | medium | UNIT42-20261221 (T2) |
| `101[.]33[.]238[.]141` | Unnamed (Unit 42 AI-decoy operation) | Listed for the ARTEX operation that used Unit 42's Ollama decoys as an LLM backend, 26 Oct to 2 Dec 2026 (role of each IP not stated) | medium | UNIT42-20261221 (T2) |
| `114[.]132[.]157[.]121` | Unnamed (Unit 42 AI-decoy operation) | Listed for the ARTEX operation that used Unit 42's Ollama decoys as an LLM backend, 26 Oct to 2 Dec 2026 (role of each IP not stated) | medium | UNIT42-20261221 (T2) |
| `144[.]24[.]21[.]191` | Unnamed (Unit 42 AI-decoy operation) | Listed for the ARTEX operation that used Unit 42's Ollama decoys as an LLM backend, 26 Oct to 2 Dec 2026 (role of each IP not stated) | medium | UNIT42-20261221 (T2) |
| `183[.]206[.]17[.]252` | Unnamed (Unit 42 AI-decoy operation) | Listed for the ARTEX operation that used Unit 42's Ollama decoys as an LLM backend, 26 Oct to 2 Dec 2026 (role of each IP not stated) | medium | UNIT42-20261221 (T2) |
| `31[.]22[.]91[.]156` | Chinese-nexus groups (Amazon, moderate confidence) | ARTEX agent traffic to Amazon MadPot LLM-API decoys, Campaign 1 (AI API key and cloud credential theft), seen 2026-10-14 to 2026-10-19 | medium | AMZN-20261113 (T2), CISA-SIGMA-261455 (T1) |
| `150[.]136[.]38[.]110` | Chinese-nexus groups (Amazon, moderate confidence) | ARTEX agent traffic to Amazon MadPot LLM-API decoys, Campaign 1 (AI API key and cloud credential theft), seen 2026-10-31 | medium | AMZN-20261113 (T2), CISA-SIGMA-261455 (T1) |
| `128[.]242[.]115[.]131` | Chinese-nexus groups (Amazon, moderate confidence) | ARTEX agent traffic to Amazon MadPot LLM-API decoys, Campaign 1 (AI API key and cloud credential theft), seen 2026-10-31 | medium | AMZN-20261113 (T2), CISA-SIGMA-261455 (T1) |
| `216[.]176[.]239[.]231` | Chinese-nexus groups (Amazon, moderate confidence) | ARTEX agent traffic to Amazon MadPot LLM-API decoys, Campaign 1 (AI API key and cloud credential theft), seen 2026-11-02 | medium | AMZN-20261113 (T2), CISA-SIGMA-261455 (T1) |
| `212[.]107[.]28[.]51` | Chinese-nexus groups (Amazon, moderate confidence) | ARTEX agent traffic to Amazon MadPot LLM-API decoys, Campaign 2 (crypto exchange KYC bypass with deepfakes), seen 2026-10-14 | medium | AMZN-20261113 (T2), CISA-SIGMA-261455 (T1) |
| `103[.]142[.]140[.]158` | Chinese-nexus groups (Amazon, moderate confidence) | ARTEX agent traffic to Amazon MadPot LLM-API decoys, Campaign 2 (crypto exchange KYC bypass with deepfakes), seen 2026-10-17 | medium | AMZN-20261113 (T2), CISA-SIGMA-261455 (T1) |
| `125[.]103[.]213[.]41` | Chinese-nexus groups (Amazon, moderate confidence) | ARTEX agent traffic to Amazon MadPot LLM-API decoys, Campaign 2 (crypto exchange KYC bypass with deepfakes), seen 2026-10-18 to 2026-10-19 | medium | AMZN-20261113 (T2), CISA-SIGMA-261455 (T1) |
| `74[.]211[.]97[.]67` | ARTEX (generic) | Bitrise breach: main attacker address, 12 to 14 Nov 2026: stolen credentials used against its API, GCP and GitHub | medium | CISA-SIGMA-261455 (T1), WIZ-20261216 (T2), BITRISE-20261119 (T4) |
| `118[.]100[.]234[.]120` | ARTEX (generic) | Bitrise breach: attacker sign-ups, attacker-run CI builds and fuzzing, 10 to 18 Nov 2026; dynamic subscriber address | medium | CISA-SIGMA-261455 (T1), WIZ-20261216 (T2), BITRISE-20261119 (T4) |
| `95[.]40[.]73[.]129` | ARTEX (generic) | Bitrise breach: reconnaissance, throwaway sign-ups and SSRF probes, 25 to 27 Oct 2026; AWS address, so reassignable | medium | CISA-SIGMA-261455 (T1), WIZ-20261216 (T2), BITRISE-20261119 (T4) |
| `192[.]236[.]187[.]90` | Multiple unrelated operators (Wiz) | Used with stolen cloud or identity credentials; HostPapa, Nov 5-18 2026; framework not stated per IP (Wiz) | medium | CISA-SIGMA-261455 (T1), WIZ-20261123 (T2) |
| `104[.]223[.]50[.]72` | Multiple unrelated operators (Wiz) | Used with stolen cloud or identity credentials; HostPapa, Nov 5-18 2026; framework not stated per IP (Wiz) | medium | CISA-SIGMA-261455 (T1), WIZ-20261123 (T2) |
| `107[.]172[.]5[.]167` | Multiple unrelated operators (Wiz) | Used with stolen cloud or identity credentials; HostPapa, Nov 5-18 2026; framework not stated per IP (Wiz) | medium | CISA-SIGMA-261455 (T1), WIZ-20261123 (T2) |
| `107[.]173[.]104[.]66` | Multiple unrelated operators (Wiz) | Used with stolen cloud or identity credentials; HostPapa, Nov 5-18 2026; framework not stated per IP (Wiz) | medium | CISA-SIGMA-261455 (T1), WIZ-20261123 (T2) |
| `130[.]94[.]102[.]111` | Multiple unrelated operators (Wiz) | Used with stolen cloud or identity credentials; LIGHT NODE, Nov 8-18 2026; framework not stated per IP (Wiz) | medium | CISA-SIGMA-261455 (T1), WIZ-20261123 (T2) |
| `130[.]94[.]103[.]64` | Multiple unrelated operators (Wiz) | Used with stolen cloud or identity credentials; LIGHT NODE, Nov 8-18 2026; framework not stated per IP (Wiz) | medium | CISA-SIGMA-261455 (T1), WIZ-20261123 (T2) |
| `130[.]94[.]109[.]218` | Multiple unrelated operators (Wiz) | Used with stolen cloud or identity credentials; LIGHT NODE, Nov 8-18 2026; framework not stated per IP (Wiz) | medium | CISA-SIGMA-261455 (T1), WIZ-20261123 (T2) |
| `38[.]60[.]171[.]222` | Multiple unrelated operators (Wiz) | Used with stolen cloud or identity credentials; LIGHT NODE, Nov 8-18 2026; framework not stated per IP (Wiz) | medium | CISA-SIGMA-261455 (T1), WIZ-20261123 (T2) |
| `172[.]86[.]80[.]80` | Multiple unrelated operators (Wiz) | Used with stolen cloud or identity credentials; RouterHosting, Late Oct-Nov 22 2026; framework not stated per IP (Wiz) | medium | CISA-SIGMA-261455 (T1), WIZ-20261123 (T2) |
| `172[.]86[.]82[.]159` | Multiple unrelated operators (Wiz) | Used with stolen cloud or identity credentials; RouterHosting, Late Oct-Nov 22 2026; framework not stated per IP (Wiz) | medium | CISA-SIGMA-261455 (T1), WIZ-20261123 (T2) |
| `172[.]86[.]82[.]160` | Multiple unrelated operators (Wiz) | Used with stolen cloud or identity credentials; RouterHosting, Late Oct-Nov 22 2026; framework not stated per IP (Wiz) | medium | CISA-SIGMA-261455 (T1), WIZ-20261123 (T2) |
| `172[.]86[.]82[.]161` | Multiple unrelated operators (Wiz) | Used with stolen cloud or identity credentials; RouterHosting, Late Oct-Nov 22 2026; framework not stated per IP (Wiz) | medium | CISA-SIGMA-261455 (T1), WIZ-20261123 (T2) |
| `172[.]86[.]82[.]163` | Multiple unrelated operators (Wiz) | Used with stolen cloud or identity credentials; RouterHosting, Late Oct-Nov 22 2026; framework not stated per IP (Wiz) | medium | CISA-SIGMA-261455 (T1), WIZ-20261123 (T2) |
| `172[.]86[.]82[.]164` | Multiple unrelated operators (Wiz) | Used with stolen cloud or identity credentials; RouterHosting, Late Oct-Nov 22 2026; framework not stated per IP (Wiz) | medium | CISA-SIGMA-261455 (T1), WIZ-20261123 (T2) |
| `172[.]86[.]82[.]178` | Multiple unrelated operators (Wiz) | Used with stolen cloud or identity credentials; RouterHosting, Late Oct-Nov 22 2026; framework not stated per IP (Wiz) | medium | CISA-SIGMA-261455 (T1), WIZ-20261123 (T2) |
| `172[.]86[.]82[.]179` | Multiple unrelated operators (Wiz) | Used with stolen cloud or identity credentials; RouterHosting, Late Oct-Nov 22 2026; framework not stated per IP (Wiz) | medium | CISA-SIGMA-261455 (T1), WIZ-20261123 (T2) |
| `118[.]107[.]19[.]99` | Multiple unrelated operators (Wiz) | Used with stolen cloud or identity credentials; CTG Server, Nov 3-23 2026; framework not stated per IP (Wiz) | medium | CISA-SIGMA-261455 (T1), WIZ-20261123 (T2) |
| `137[.]220[.]202[.]200` | Multiple unrelated operators (Wiz) | Used with stolen cloud or identity credentials; CTG Server, Nov 3-23 2026; framework not stated per IP (Wiz) | medium | CISA-SIGMA-261455 (T1), WIZ-20261123 (T2) |
| `134[.]122[.]173[.]40` | Multiple unrelated operators (Wiz) | Used with stolen cloud or identity credentials; CTG Server, Nov 3-23 2026; framework not stated per IP (Wiz) | medium | CISA-SIGMA-261455 (T1), WIZ-20261123 (T2) |
| `143[.]92[.]37[.]131` | Multiple unrelated operators (Wiz) | Used with stolen cloud or identity credentials; CTG Server, Nov 3-23 2026; framework not stated per IP (Wiz) | medium | CISA-SIGMA-261455 (T1), WIZ-20261123 (T2) |
| `68[.]166[.]169[.]20` | Multiple unrelated operators (Wiz) | Used with stolen cloud or identity credentials; FDCservers, Nov 12-23 2026; framework not stated per IP (Wiz) | medium | CISA-SIGMA-261455 (T1), WIZ-20261123 (T2) |
| `134[.]222[.]209[.]136` | Multiple unrelated operators (Wiz) | Used with stolen cloud or identity credentials; EGIHosting, Nov 12-23 2026; framework not stated per IP (Wiz) | medium | CISA-SIGMA-261455 (T1), WIZ-20261123 (T2) |
| `129[.]80[.]215[.]35` | Multiple unrelated operators (Wiz) | Used with stolen cloud or identity credentials; Oracle Cloud, Nov 12-23 2026; framework not stated per IP (Wiz) | medium | CISA-SIGMA-261455 (T1), WIZ-20261123 (T2) |
| `129[.]121[.]162[.]36` | Multiple unrelated operators (Wiz) | Used with stolen cloud or identity credentials; Oracle Cloud, Nov 12-23 2026; framework not stated per IP (Wiz) | medium | CISA-SIGMA-261455 (T1), WIZ-20261123 (T2) |
| `43[.]172[.]40[.]251` | Multiple unrelated operators (Wiz) | Used with stolen cloud or identity credentials; Tencent Cloud, Nov 19-22 2026; framework not stated per IP (Wiz) | medium | CISA-SIGMA-261455 (T1), WIZ-20261123 (T2) |
| `129[.]226[.]56[.]74` | Multiple unrelated operators (Wiz) | Used with stolen cloud or identity credentials; Tencent Cloud, Nov 19-22 2026; framework not stated per IP (Wiz) | medium | CISA-SIGMA-261455 (T1), WIZ-20261123 (T2) |
| `142[.]86[.]89[.]21` | Multiple unrelated operators (Wiz) | Used with stolen cloud or identity credentials; Tencent Cloud, Nov 19-22 2026; framework not stated per IP (Wiz) | medium | CISA-SIGMA-261455 (T1), WIZ-20261123 (T2) |
| `168[.]143[.]104[.]44` | Multiple unrelated operators (Wiz) | Used with stolen cloud or identity credentials; NTT, Nov 15-23 2026; framework not stated per IP (Wiz) | medium | CISA-SIGMA-261455 (T1), WIZ-20261123 (T2) |
| `103[.]27[.]80[.]145` | Multiple unrelated operators (Wiz) | Used with stolen cloud or identity credentials; NTT, Nov 15-23 2026; framework not stated per IP (Wiz) | medium | CISA-SIGMA-261455 (T1), WIZ-20261123 (T2) |
| `216[.]203[.]20[.]186` | Multiple unrelated operators (Wiz) | Used with stolen cloud or identity credentials; BL Networks, Nov 14-19 2026; framework not stated per IP (Wiz). Airbyte lists it as an attacker address in its Nov 2026 breach | medium | CISA-SIGMA-261455 (T1), WIZ-20261123 (T2), AIRBYTE-20261201 (T4) |
| `66[.]179[.]31[.]32` | Multiple unrelated operators (Wiz) | Used with stolen cloud or identity credentials; BL Networks, Nov 14-19 2026; framework not stated per IP (Wiz) | medium | CISA-SIGMA-261455 (T1), WIZ-20261123 (T2) |
| `8[.]222[.]148[.]117` | Multiple unrelated operators (Wiz) | Used with stolen cloud or identity credentials; Alibaba Cloud, Sep 30-Nov 22 2026; framework not stated per IP (Wiz) | medium | CISA-SIGMA-261455 (T1), WIZ-20261123 (T2) |
| `47[.]79[.]40[.]236` | Multiple unrelated operators (Wiz) | Used with stolen cloud or identity credentials; Alibaba Cloud, Sep 30-Nov 22 2026; framework not stated per IP (Wiz) | medium | CISA-SIGMA-261455 (T1), WIZ-20261123 (T2) |
| `47[.]84[.]82[.]39` | Multiple unrelated operators (Wiz) | Used with stolen cloud or identity credentials; Alibaba Cloud, Sep 30-Nov 22 2026; framework not stated per IP (Wiz) | medium | CISA-SIGMA-261455 (T1), WIZ-20261123 (T2) |
| `47[.]79[.]89[.]122` | Multiple unrelated operators (Wiz) | Used with stolen cloud or identity credentials; Alibaba Cloud, Sep 30-Nov 22 2026; framework not stated per IP (Wiz) | medium | CISA-SIGMA-261455 (T1), WIZ-20261123 (T2) |
| `58[.]243[.]42[.]153` | Multiple unrelated operators (Wiz) | Used with stolen cloud or identity credentials; China Unicom, Oct 31-Nov 6 2026; framework not stated per IP (Wiz) | medium | CISA-SIGMA-261455 (T1), WIZ-20261123 (T2) |
| `123[.]116[.]51[.]114` | Multiple unrelated operators (Wiz) | Used with stolen cloud or identity credentials; China Unicom, Oct 31-Nov 6 2026; framework not stated per IP (Wiz) | medium | CISA-SIGMA-261455 (T1), WIZ-20261123 (T2) |
| `5[.]181[.]181[.]168` | Multiple unrelated operators (Wiz) | Used with stolen cloud or identity credentials; Mynymbox, Late Oct-Nov 23 2026; framework not stated per IP (Wiz) | medium | CISA-SIGMA-261455 (T1), WIZ-20261123 (T2) |
| `37[.]77[.]150[.]119` | Multiple unrelated operators (Wiz) | Used with stolen cloud or identity credentials; Proton66, Late Oct-Nov 23 2026; framework not stated per IP (Wiz) | medium | CISA-SIGMA-261455 (T1), WIZ-20261123 (T2) |
| `45[.]76[.]225[.]196` | Multiple unrelated operators (Wiz) | Used with stolen cloud or identity credentials; Vultr, Late Oct-Nov 23 2026; framework not stated per IP (Wiz) | medium | CISA-SIGMA-261455 (T1), WIZ-20261123 (T2) |
| `72[.]57[.]131[.]24` | Multiple unrelated operators (Wiz) | Used with stolen cloud or identity credentials, Late Oct-Nov 23 2026; framework not stated per IP (Wiz) | medium | CISA-SIGMA-261455 (T1), WIZ-20261123 (T2) |
| `154[.]86[.]0[.]28` | Multiple unrelated operators (Wiz) | Used with stolen cloud or identity credentials; LightLayer, Late Oct-Nov 23 2026; framework not stated per IP (Wiz) | medium | CISA-SIGMA-261455 (T1), WIZ-20261123 (T2) |
| `162[.]251[.]248[.]190` | Multiple unrelated operators (Wiz) | Used with stolen cloud or identity credentials, Late Oct-Nov 23 2026; framework not stated per IP (Wiz) | medium | CISA-SIGMA-261455 (T1), WIZ-20261123 (T2) |
| `166[.]0[.]23[.]89` | Multiple unrelated operators (Wiz) | Used with stolen cloud or identity credentials; Evoxt, Late Oct-Nov 23 2026; framework not stated per IP (Wiz) | medium | CISA-SIGMA-261455 (T1), WIZ-20261123 (T2) |
| `180[.]178[.]51[.]150` | Multiple unrelated operators (Wiz) | Used with stolen cloud or identity credentials; N963, Late Oct-Nov 23 2026; framework not stated per IP (Wiz) | medium | CISA-SIGMA-261455 (T1), WIZ-20261123 (T2) |
| `187[.]77[.]250[.]192` | Multiple unrelated operators (Wiz) | Used with stolen cloud or identity credentials; Hostinger, Late Oct-Nov 23 2026; framework not stated per IP (Wiz) | medium | CISA-SIGMA-261455 (T1), WIZ-20261123 (T2) |
| `194[.]59[.]30[.]231` | Multiple unrelated operators (Wiz) | Used with stolen cloud or identity credentials, Late Oct-Nov 23 2026; framework not stated per IP (Wiz) | medium | CISA-SIGMA-261455 (T1), WIZ-20261123 (T2) |
| `45[.]199[.]130[.]250` | Multiple unrelated operators (Wiz) | Used with stolen cloud or identity credentials; Zillion Network, Late Oct-Nov 23 2026; framework not stated per IP (Wiz) | medium | CISA-SIGMA-261455 (T1), WIZ-20261123 (T2) |
| `111[.]223[.]247[.]165` | Multiple unrelated operators (Wiz) | Used with stolen cloud or identity credentials; BGP Network, Late Oct-Nov 23 2026; framework not stated per IP (Wiz) | medium | CISA-SIGMA-261455 (T1), WIZ-20261123 (T2) |
| `45[.]38[.]20[.]153` | Multiple unrelated operators (Wiz) | Used with stolen cloud or identity credentials; Aokigahara, Late Oct-Nov 23 2026; framework not stated per IP (Wiz) | medium | CISA-SIGMA-261455 (T1), WIZ-20261123 (T2) |
| `85[.]193[.]69[.]250` | Multiple unrelated operators (Wiz) | Used with stolen cloud or identity credentials; B2 Net Solutions, Late Oct-Nov 23 2026; framework not stated per IP (Wiz) | medium | CISA-SIGMA-261455 (T1), WIZ-20261123 (T2) |
| `82[.]29[.]53[.]185` | Multiple unrelated operators (Wiz) | Used with stolen cloud or identity credentials; Hosteons, Late Oct-Nov 23 2026; framework not stated per IP (Wiz) | medium | WIZ-20261123 (T2) |
| `68[.]68[.]250[.]114` | Multiple unrelated operators (Wiz) | ARTEX operator host, Late Oct-Nov 1 2026 (Wiz) | medium | CISA-SIGMA-261455 (T1), WIZ-20261123 (T2) |
| `192[.]238[.]246[.]157` | Multiple unrelated operators (Wiz) | ARTEX operator host, Late Oct-Nov 1 2026 (Wiz) | medium | CISA-SIGMA-261455 (T1), WIZ-20261123 (T2) |
| `45[.]199[.]130[.]245` | Multiple unrelated operators (Wiz) | Used with stolen credentials and for wide probing and password spraying (match may be a failed attempt); Zillion Network, Oct 31-Nov 23 2026; framework not stated per IP (Wiz). Listed in the NYDFS ARTEX alert, no per-value context | medium | CISA-SIGMA-261455 (T1), WIZ-20261123 (T2), NYDFS-20261121 (T1) |
| `13[.]206[.]0[.]162` | ARTEX (generic) | Listed in the NYDFS ARTEX alert, no per-value context | medium | NYDFS-20261121 (T1) |
| `185[.]218[.]86[.]26` | ARTEX (generic) | Listed in the NYDFS ARTEX alert, no per-value context | medium | NYDFS-20261121 (T1) |
| `185[.]218[.]86[.]27` | ARTEX (generic) | Listed in the NYDFS ARTEX alert, no per-value context | medium | NYDFS-20261121 (T1) |
| `91[.]224[.]92[.]49` | ARTEX (generic) | Listed in the NYDFS ARTEX alert, no per-value context | medium | NYDFS-20261121 (T1) |
| `45[.]95[.]42[.]53` | ARTEX (generic) | Listed in the NYDFS ARTEX alert, no per-value context | medium | NYDFS-20261121 (T1) |
| `93[.]123[.]109[.]117` | ARTEX (generic) | Listed in the NYDFS ARTEX alert, no per-value context | medium | NYDFS-20261121 (T1) |
| `43[.]228[.]157[.]90` | ARTEX (generic) | Listed in the NYDFS ARTEX alert, no per-value context | medium | NYDFS-20261121 (T1) |
| `43[.]173[.]160[.]193` | ARTEX (generic) | Listed in the NYDFS ARTEX alert, no per-value context | medium | NYDFS-20261121 (T1) |
| `108[.]61[.]192[.]36` | ARTEX (generic) | Listed in the NYDFS ARTEX alert, no per-value context | medium | NYDFS-20261121 (T1) |
| `104[.]207[.]73[.]202` | ARTEX (generic) | Listed in the NYDFS ARTEX alert, no per-value context | medium | NYDFS-20261121 (T1) |
| `45[.]148[.]10[.]95` | ARTEX (generic) | Listed in the NYDFS ARTEX alert, no per-value context | medium | NYDFS-20261121 (T1) |
| `185[.]209[.]178[.]153` | ARTEX (generic) | Dosu breach: main attack address, 2 Nov 2026 (Latitude.sh) | medium | CISA-SIGMA-261455 (T1), WIZ-20261216 (T2), DOSU-20261108 (T4) |
| `56[.]10[.]188[.]158` | ARTEX (generic) | Dosu breach: scanning and probing, 31 Oct to 4 Nov 2026; AWS address, so reassignable | medium | CISA-SIGMA-261455 (T1), WIZ-20261216 (T2), DOSU-20261108 (T4) |
| `45[.]148[.]10[.]183` | ARTEX (generic) | Highest-volume ARTEX source seen by Arctic Wolf, 23 Oct to 24 Nov 2026 | medium | AWN-20261202 (T2) |
| `2[.]57[.]122[.]207` | ARTEX (generic) | High-volume ARTEX source seen by Arctic Wolf, 23 Oct to 24 Nov 2026 | medium | AWN-20261202 (T2) |
| `154[.]12[.]32[.]118` | ARTEX (generic) | High-volume ARTEX source seen by Arctic Wolf, 23 Oct to 24 Nov 2026 | medium | AWN-20261202 (T2) |
| `80[.]82[.]65[.]22` | ARTEX (generic) | High-volume ARTEX source seen by Arctic Wolf, 23 Oct to 24 Nov 2026 | medium | AWN-20261202 (T2) |
| `213[.]199[.]49[.]235` | ARTEX (generic) | Cloud bucket scanning with the cloud-bucket-osint/1.0 UA | medium | AWN-20261202 (T2) |
| `43[.]166[.]214[.]43` | AntiFox operator (Arctic Wolf) | AntiFox panel on 80/tcp (Tencent, AS132203); source of the Microsoft 365 sign-ins, MFA enrolment and SharePoint collection | medium | AWN-20261203 (T2) |
| `179[.]43[.]140[.]215` | Unattributed (NemesIIS, ARTEX panel) | ARTEX panel that tried NemesIIS against 27 servers at 15 customers in about four hours on 10 Dec 2026 and exploited two | high | ESENTIRE-20261210 (T2) |
| `179[.]43[.]175[.]22` | Unattributed (NemesIIS, ARTEX panel) | FleetAgent C2 and payload host used after the ARTEX panel exploited NemesIIS | high | ESENTIRE-20261210 (T2) |
| `43[.]162[.]217[.]241` | Storm-3429 | Observed by Microsoft in the Ivanti integration credential campaign. Commercial cloud address, so an IP match alone does not confirm compromise. Microsoft says an agentic offensive framework, not named as ARTEX | medium | MSFT-20261222 (T2) |
| `43[.]162[.]133[.]89` | Storm-3429 | Observed by Microsoft in the Ivanti integration credential campaign. Commercial cloud address, so an IP match alone does not confirm compromise. Microsoft says an agentic offensive framework, not named as ARTEX | medium | MSFT-20261222 (T2) |
| `119[.]28[.]10[.]96` | Storm-3429 | Observed by Microsoft in the Ivanti integration credential campaign. Commercial cloud address, so an IP match alone does not confirm compromise. Microsoft says an agentic offensive framework, not named as ARTEX | medium | MSFT-20261222 (T2) |
| `101[.]32[.]76[.]2` | Storm-3429 | Observed by Microsoft in the Ivanti integration credential campaign. Commercial cloud address, so an IP match alone does not confirm compromise. Microsoft says an agentic offensive framework, not named as ARTEX | medium | MSFT-20261222 (T2) |
| `43[.]132[.]115[.]221` | Storm-3429 | Observed by Microsoft in the Ivanti integration credential campaign. Commercial cloud address, so an IP match alone does not confirm compromise. Microsoft says an agentic offensive framework, not named as ARTEX | medium | MSFT-20261222 (T2) |
| `43[.]132[.]131[.]52` | Storm-3429 | Observed by Microsoft in the Ivanti integration credential campaign. Commercial cloud address, so an IP match alone does not confirm compromise. Microsoft says an agentic offensive framework, not named as ARTEX | medium | MSFT-20261222 (T2) |
| `43[.]162[.]132[.]81` | Storm-3429 | Observed by Microsoft in the Ivanti integration credential campaign. Commercial cloud address, so an IP match alone does not confirm compromise. Microsoft says an agentic offensive framework, not named as ARTEX | medium | MSFT-20261222 (T2) |
| `101[.]32[.]72[.]225` | Storm-3429 | Observed by Microsoft in the Ivanti integration credential campaign. Commercial cloud address, so an IP match alone does not confirm compromise. Microsoft says an agentic offensive framework, not named as ARTEX | medium | MSFT-20261222 (T2) |
| `43[.]132[.]193[.]105` | Storm-3429 | Observed by Microsoft in the Ivanti integration credential campaign. Commercial cloud address, so an IP match alone does not confirm compromise. Microsoft says an agentic offensive framework, not named as ARTEX | medium | MSFT-20261222 (T2) |
| `43[.]154[.]207[.]124` | Storm-3429 | Observed by Microsoft in the Ivanti integration credential campaign. Commercial cloud address, so an IP match alone does not confirm compromise. Microsoft says an agentic offensive framework, not named as ARTEX | medium | MSFT-20261222 (T2) |
| `129[.]226[.]120[.]225` | Storm-3429 | Observed by Microsoft in the Ivanti integration credential campaign. Commercial cloud address, so an IP match alone does not confirm compromise. Microsoft says an agentic offensive framework, not named as ARTEX | medium | MSFT-20261222 (T2) |
| `43[.]135[.]41[.]35` | Storm-3429 | Observed by Microsoft and listed in Ivanti's advisory (per Microsoft), Ivanti integration credential campaign. Commercial cloud address, so an IP match alone does not confirm compromise. Microsoft says an agentic offensive framework, not named as ARTEX | medium | MSFT-20261222 (T2) |
| `43[.]135[.]19[.]148` | Storm-3429 | Observed by Microsoft and listed in Ivanti's advisory (per Microsoft), Ivanti integration credential campaign. Commercial cloud address, so an IP match alone does not confirm compromise. Microsoft says an agentic offensive framework, not named as ARTEX | medium | MSFT-20261222 (T2) |
| `43[.]129[.]162[.]44` | Storm-3429 | Observed by Microsoft and listed in Ivanti's advisory (per Microsoft), Ivanti integration credential campaign. Commercial cloud address, so an IP match alone does not confirm compromise. Microsoft says an agentic offensive framework, not named as ARTEX | medium | MSFT-20261222 (T2) |
| `43[.]135[.]87[.]132` | Storm-3429 | Observed by Microsoft and listed in Ivanti's advisory (per Microsoft), Ivanti integration credential campaign. Commercial cloud address, so an IP match alone does not confirm compromise. Microsoft says an agentic offensive framework, not named as ARTEX | medium | MSFT-20261222 (T2) |
| `43[.]135[.]15[.]21` | Storm-3429 | Observed by Microsoft and listed in Ivanti's advisory (per Microsoft), Ivanti integration credential campaign. Commercial cloud address, so an IP match alone does not confirm compromise. Microsoft says an agentic offensive framework, not named as ARTEX | medium | MSFT-20261222 (T2) |
| `43[.]132[.]198[.]185` | Storm-3429 | Observed by Microsoft and listed in Ivanti's advisory (per Microsoft), Ivanti integration credential campaign. Commercial cloud address, so an IP match alone does not confirm compromise. Microsoft says an agentic offensive framework, not named as ARTEX | medium | MSFT-20261222 (T2) |
| `43[.]132[.]192[.]10` | Storm-3429 | Observed by Microsoft and listed in Ivanti's advisory (per Microsoft), Ivanti integration credential campaign. Commercial cloud address, so an IP match alone does not confirm compromise. Microsoft says an agentic offensive framework, not named as ARTEX | medium | MSFT-20261222 (T2) |
| `101[.]32[.]202[.]214` | Storm-3429 | Observed by Microsoft and listed in Ivanti's advisory (per Microsoft), Ivanti integration credential campaign. Commercial cloud address, so an IP match alone does not confirm compromise. Microsoft says an agentic offensive framework, not named as ARTEX | medium | MSFT-20261222 (T2) |
| `124[.]156[.]107[.]54` | Storm-3429 | Observed by Microsoft and listed in Ivanti's advisory (per Microsoft), Ivanti integration credential campaign. Commercial cloud address, so an IP match alone does not confirm compromise. Microsoft says an agentic offensive framework, not named as ARTEX | medium | MSFT-20261222 (T2) |
| `43[.]159[.]193[.]195` | Storm-3429 | Observed by Microsoft and listed in Ivanti's advisory (per Microsoft), Ivanti integration credential campaign. Commercial cloud address, so an IP match alone does not confirm compromise. Microsoft says an agentic offensive framework, not named as ARTEX | medium | MSFT-20261222 (T2) |
| `150[.]109[.]104[.]46` | Storm-3429 | Observed by Microsoft and listed in Ivanti's advisory (per Microsoft), Ivanti integration credential campaign. Commercial cloud address, so an IP match alone does not confirm compromise. Microsoft says an agentic offensive framework, not named as ARTEX | medium | MSFT-20261222 (T2) |
| `101[.]32[.]207[.]229` | Storm-3429 | Observed by Microsoft and listed in Ivanti's advisory (per Microsoft), Ivanti integration credential campaign. Commercial cloud address, so an IP match alone does not confirm compromise. Microsoft says an agentic offensive framework, not named as ARTEX | medium | MSFT-20261222 (T2) |
| `151[.]247[.]210[.]210` | Unattributed (NukeRAT operators) | C2 of two NukeRAT samples (443/tcp) on a server that also ran ARTEX; NukeRAT team server on 9000/tcp. ReversingLabs says this shows shared hosting, not that agents controlled the implants | medium | RL-NUKERAT-202612 (T2) |

## email (9)

| Indicator | Actor | Context | Confidence | Sources (tier) |
|---|---|---|---|---|
| `wanyyj999@gmail.com` | ARTEX (generic) | Bitrise breach: throwaway address used to register an actor account | low | CISA-SIGMA-261455 (T1), WIZ-20261216 (T2), BITRISE-20261119 (T4) |
| `pentest-probe-1d2bf9@maxxspace.com` | ARTEX (generic) | Bitrise breach: throwaway address used to register an actor account | low | CISA-SIGMA-261455 (T1), WIZ-20261216 (T2), BITRISE-20261119 (T4) |
| `pentest-probe-9cede9@maxxspace.com` | ARTEX (generic) | Bitrise breach: throwaway address used to register an actor account | low | CISA-SIGMA-261455 (T1), WIZ-20261216 (T2), BITRISE-20261119 (T4) |
| `test-5fowzn6@srv1.mail-tester.com` | ARTEX (generic) | Bitrise breach: throwaway address used to register an actor account | low | CISA-SIGMA-261455 (T1), WIZ-20261216 (T2), BITRISE-20261119 (T4) |
| `pentestprobeq7m4z2@olipii.com` | ARTEX (generic) | Bitrise breach: throwaway address used to register an actor account | low | CISA-SIGMA-261455 (T1), WIZ-20261216 (T2), BITRISE-20261119 (T4) |
| `pentestprobv2mbjlcuxr@ruutukf.com` | ARTEX (generic) | Bitrise breach: throwaway address used to register an actor account | low | CISA-SIGMA-261455 (T1), WIZ-20261216 (T2), BITRISE-20261119 (T4) |
| `bsd3b8a0f967@maxxspace.com` | ARTEX (generic) | Bitrise breach: throwaway address used to register an actor account | low | CISA-SIGMA-261455 (T1), WIZ-20261216 (T2), BITRISE-20261119 (T4) |
| `bsc69064bfb3@maxxspace.com` | ARTEX (generic) | Bitrise breach: throwaway address used to register an actor account | low | CISA-SIGMA-261455 (T1), WIZ-20261216 (T2), BITRISE-20261119 (T4) |
| `u04tjp6@gmail.com` | ARTEX (generic) | Bitrise breach: throwaway address used to register an actor account | low | CISA-SIGMA-261455 (T1), WIZ-20261216 (T2), BITRISE-20261119 (T4) |

## http-cookie (3)

| Indicator | Actor | Context | Confidence | Sources (tier) |
|---|---|---|---|---|
| `kaiyang_token` | Kaiyang (ARTEX fork) | Session cookie of the Kaiyang console (server/auth.go) | high | KAIYANG-SRC (T3) |
| `artex_basic_auth` | RuoJi6 ARTEX (fork) | Cookie set after HTTP Basic authentication to the console (server/basic_auth.go) | high | RUOJI6-SRC (T3) |
| `artex_gate` | ARTEX (generic) | Cookie set by a server, matched by Proofpoint ET rules; may also be authorised testing | medium | PROOFPOINT-20261221 (T2) |

## ipv4-cidr (1)

| Indicator | Actor | Context | Confidence | Sources (tier) |
|---|---|---|---|---|
| `45[.]138[.]12[.]0/24` | ARTEX (generic) | Listed in the NYDFS ARTEX alert, no per-value context; whole /24, so not in the blocklists: hunt first | medium | NYDFS-20261121 (T1) |

## ipv6 (3)

| Indicator | Actor | Context | Confidence | Sources (tier) |
|---|---|---|---|---|
| `240e[:]3b2[:]1959[:]e4b0[:]b282[:]e2ff[:]fe48[:]d1ca` | ARTEX (generic) | Listed in CISA ARTEX Sigma rule 261455 (no per-value context given). CISA notes some entries are historical, research-console or low-confidence correlation addresses: hunt, do not block on this alone | low | CISA-SIGMA-261455 (T1) |
| `240e[:]3b2[:]195a[:]8b20[:]b282[:]e2ff[:]fe48[:]d1ca` | ARTEX (generic) | Listed in CISA ARTEX Sigma rule 261455 (no per-value context given). CISA notes some entries are historical, research-console or low-confidence correlation addresses: hunt, do not block on this alone | low | CISA-SIGMA-261455 (T1) |
| `2a09[:]bac1[:]76c0[:]118[:][:]4fa[:]67` | ARTEX (generic) | Listed in the NYDFS ARTEX alert, no per-value context; Cloudflare range, likely shared egress such as WARP: hunt only, don't block | low | NYDFS-20261121 (T1) |

## ja4 (5)

| Indicator | Actor | Context | Confidence | Sources (tier) |
|---|---|---|---|---|
| `t13d3013h1_1d37bd780c83_8537cf56674e` | ARTEX (generic) | Listed in CISA ARTEX Sigma rule 261455 (no per-value context given) | low | CISA-SIGMA-261455 (T1) |
| `t13d3013h2_1d37bd780c83_8537cf56674e` | ARTEX (generic) | Listed in CISA ARTEX Sigma rule 261455 (no per-value context given) | low | CISA-SIGMA-261455 (T1) |
| `t13d3014h1_1d37bd780c83_5ae85263eb3b` | ARTEX (generic) | Listed in CISA ARTEX Sigma rule 261455 (no per-value context given) | low | CISA-SIGMA-261455 (T1) |
| `t13d3112h2_e8f1e7e78f70_b26ce05bbdd6` | ARTEX (generic) | Dosu breach: TLS fingerprint of the attacker's curl client; other curl builds share it | low | CISA-SIGMA-261455 (T1), WIZ-20261216 (T2), DOSU-20261108 (T4) |
| `t13d1813h1_85036bcba153_d339722ba4af` | ARTEX (generic) | Dosu breach: TLS fingerprint of the attacker's Python client; other Python clients share it | low | CISA-SIGMA-261455 (T1), WIZ-20261216 (T2), DOSU-20261108 (T4) |

## scheduled-task (3)

| Indicator | Actor | Context | Confidence | Sources (tier) |
|---|---|---|---|---|
| `WinWatchdog` | Unattributed (NemesIIS, ARTEX panel) | Scheduled task that runs C:\ProgramData\winsvc.exe every five minutes | high | ESENTIRE-20261210 (T2), CHECKPOINT-20261216 (T2) |
| `WinComponent` | Unattributed (NemesIIS, ARTEX panel) | Scheduled task that starts FleetAgent V8 (winsvc.exe) | medium | CHECKPOINT-20261216 (T2) |
| `WinUpdate` | Unattributed (NemesIIS, ARTEX panel) | Scheduled task that starts FleetAgent V8 as SYSTEM. The name is generic: check that it runs C:\ProgramData\winsvc.exe | low | CHECKPOINT-20261216 (T2) |
