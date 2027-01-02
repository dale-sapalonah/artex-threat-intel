# Research routine: twice-weekly source check

A person or a scheduled Claude session runs this on **Tuesday and Friday**. It covers the reports a script can't parse: government advisories and vendor research. The weekly `feed-check` workflow already covers the Cisco Talos IOC list and the ARTEX source code, so skip those here.

Every change lands as a pull request. Never commit to `main`, because the KQL loader reads `iocs/iocs.csv` straight from it.

## 1. Start clean

- Check open PRs first. If an `automation/feed-check` PR or an earlier research PR is open, branch from `main` anyway and rebuild exports after rebasing, since the generated files always conflict.
- Create a branch named `research/YYYY-MM-DD`.

## 2. Check the sources

Look for anything about ARTEX, its forks (AntiFox, ScopeWeaver, LUCK, Raidlex) or agentic offensive frameworks published since the date in the last CHANGELOG entry. Read each report at the original URL, never a summary of it.

**Tier 1: government**

| Publisher | Where to look |
|---|---|
| FBI / IC3 | https://www.ic3.gov/CSA (industry alerts and FLASH), plus the PSA list on ic3.gov |
| CISA | https://www.cisa.gov/news-events/cybersecurity-advisories (alerts and joint advisories). If cisa.gov won't load, CISA's own GovDelivery email bulletins carry the same text |
| NSA | The Cybersecurity Advisories & Guidance section, linked from https://www.nsa.gov/Press-Room/ |
| NCSC (UK) | https://www.ncsc.gov.uk/section/keep-up-to-date/ncsc-news (blogs, reports) |
| ASD's ACSC | Alerts and advisories on https://www.cyber.gov.au (advisories are often undated, so note that) |
| CCCS, CERT-EU, JPCERT, CERT NZ | Their advisory pages, for ARTEX mentions |

**Tier 2: major vendors already in `sources.csv`**

Microsoft Threat Intelligence, CrowdStrike, Google Threat Intelligence Group / Mandiant, SentinelOne, Sophos CTU, Huntress, Cisco Talos (blog), ReversingLabs, Wiz Research, Datadog Security Labs, Arctic Wolf Labs. Also check Unit 42, Kaspersky GReAT, ESET, Trend Micro, Elastic Security Labs, Recorded Future and Check Point. Search each blog for "ARTEX". MITRE ATT&CK is tier 2 too: check [S9069](https://attack.mitre.org/software/S9069/) for a new version.

Also look for vendor IOC repos linked from those posts (for example `Cisco-Talos/IOCs`, `rtkwlf/wolf-tools`, `PaloAltoNetworks/Unit42-timely-threat-intel`).

Tier 4 sources (smaller vendors, community) can only corroborate a value that a tier 1 to 3 source already gives. Use `community/` to find original reports, then import from those.

## 3. Add what you found

1. **New source:** add a row to `iocs/sources.csv`: `source_id` (publisher plus date, for example `UNIT42-20261218`), `tier`, `publisher`, exact `title`, `date` (YYYY-MM-DD as published; if undated, say so in the title and give the earliest possible date), `url`. Add it even if it has no IOCs, when the repo's text cites it.
2. **New indicators:** add rows to `iocs/iocs.csv` with `sources` set to the new id. Follow the confidence rules in CONTRIBUTING (`high` needs a tier 1 or 2 source and ARTEX specificity; proxies and VPNs are `medium`; dual-use is `low`). Set `first_seen` to the source's date, or leave it blank if the source is undated.
3. **Existing indicators:** if a new source repeats a known value, append its id to that row's `sources` with `;` and keep the earliest `first_seen`.
4. Copy values exactly and refang them (`[.]` to `.`). Check for typos against the report's own tables, and note any disagreement in the overview's gaps list.
5. **Text:** update `intel/overview.md` (and the gaps list) for new claims, with the source in brackets. Don't paste copyrighted text; summarise and cite.

## 4. Rebuild and record

```
python3 scripts/build_exports.py
```

- It must finish without errors (unknown source ids, bad dates and bad tiers stop it).
- Add a dated section to the top of `CHANGELOG.md`: sources added, indicator counts, anything left out and why.
- Update `README.md`: the "Last update" date, the indicator count and the high/medium count (`python3 -c "import csv;r=list(csv.DictReader(open('iocs/iocs.csv')));print(len(r),sum(x['confidence'] in('high','medium') for x in r))"`), and the Sources list if a new publisher appears.

## 5. Open the PR

- Title: `Research update YYYY-MM-DD: <main finding>`. In the body, list each new source with its link, the rows added, and anything you couldn't verify.
- Make sure the `validate` check passes. Leave the merge to the repo owner.
- If nothing new turned up, open no PR. Just record "no new primary reporting" in the run's notes.
