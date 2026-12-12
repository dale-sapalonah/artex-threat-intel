# Upstream Microsoft Sentinel community hunting queries

Copied **unchanged** from [Azure/Azure-Sentinel](https://github.com/Azure/Azure-Sentinel/tree/master/Hunting%20Queries) (master, December 2026). That repository is licensed under the MIT License, Copyright (c) Microsoft Corporation. The MIT licence text is at https://github.com/Azure/Azure-Sentinel/blob/master/LICENSE and applies to these files.

| File | Author (from upstream metadata) |
|---|---|
| ARTEXAgentFrameworkOnHost.yaml | Anton Guzhevskiy |
| PasswordSprayAtFixedRhythm.yaml | Anton Guzhevskiy |
| ServicePrincipalTokensForManyResources.yaml | Anton Guzhevskiy |
| AIModelApiTrafficFromServers.yaml | Anton Guzhevskiy |
| AgenticOffensiveFrameworkToolBurst.yaml | Syed Ishrar Ali |
| McpServerSpawnsCredentialAccessOrDownload.yaml | Syed Ishrar Ali |

These are **Community** support tier in Sentinel. Microsoft does not support them. Import them through Sentinel > Hunting, or paste the `query:` block into Advanced hunting / Log Analytics. Mapping to ARTEX behaviours: [detections/TESTED-UPSTREAM.md](../../../detections/TESTED-UPSTREAM.md).
