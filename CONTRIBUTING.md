# Contributing

Pull requests and issues with new ARTEX intelligence, detections or fixes are welcome.

## Sourcing policy

Every indicator and claim must trace to a **credible, citable source**. In order of preference:

1. **Government and national CERTs**: FBI/IC3, CISA, NSA, NCSC (UK), ASD's ACSC, CCCS, NIST, CERT-EU, JPCERT, national CERTs.
2. **Major security vendors and research teams**: CrowdStrike, Mandiant / Google Threat Intelligence Group, Microsoft Threat Intelligence, Kaspersky GReAT, Palo Alto Unit 42, Cisco Talos, SentinelOne, Sophos, ESET, Trend Micro, Elastic Security Labs, Recorded Future, Check Point. MITRE ATT&CK also counts as tier 2, but its entries compile other reports, so they are not independent confirmation of those reports.
3. **Primary artifacts**: the ARTEX source code itself, or your own first-hand incident data (say so explicitly).
4. Smaller vendors and blogs are accepted **only as corroboration** of 1 to 3, and are labelled as such.

Each source in `iocs/sources.csv` carries a `tier` (1 to 4) matching this list. Tier 4 sources may appear only alongside a tier 1 to 3 source for the same value, never alone in the blocklists.

Community projects are catalogued in [`community/`](community/README.md). Use them to find original reports, and import from those reports.

**Not accepted:** AI-generated summaries, uncited social media posts, or "copied from another feed" without the original source. If you can't link to it, it doesn't go in.

## Adding IOCs

1. Add rows to `iocs/iocs.csv`. Fill `sources` with one or more `source_id`s from `iocs/sources.csv`, separated by `;`. Add the source first if it's new.
   Set `first_seen` (YYYY-MM-DD) to the earliest publication date among the row's sources, which is the date the indicator was first publicly reported. Leave it blank when the only sources are undated (such as RL-202611) or are the ARTEX source code, whose commit date is not a report date. The build rejects any other format.
2. Run `python3 scripts/build_exports.py` to regenerate JSON, STIX 2.1, MISP, blocklists and `IOCS.md`.
3. Note the change in `CHANGELOG.md`.

Confidence levels:
- `high`: specific to ARTEX or the campaign and confirmed by a tier 1 or 2 source.
- `medium`: single-source, or likely reassigned infrastructure (proxies, VPNs).
- `low`: generic or dual-use (common user agents, legitimate services). Hunt with it, don't block on it.

## Adding detections

- Sigma: follow the [SigmaHQ conventions](https://github.com/SigmaHQ/sigma-specification), use a new UUID, `status: experimental` until field-tested.
- YARA, Suricata, SPL, KQL and PowerQuery: include the source reference, expected false positives, and the data source required.
- Suricata SIDs: use the 9926001 to 9926999 range. CI loads the rules with `suricata -T`; to check them first, run `suricata -T -S detections/suricata/artex.rules -l /tmp`.
