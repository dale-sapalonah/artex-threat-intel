# Upstream rules from ARTEX Beta Detections

Seven KQL rules copied **unchanged** from [noodlemctwoodle/artex-beta-detections](https://github.com/noodlemctwoodle/artex-beta-detections) at commit [`4eb619f`](https://github.com/noodlemctwoodle/artex-beta-detections/tree/4eb619f721146b38fad823265b70e1cf8a08c303) (22 Dec 2026). Copyright 2026 noodlemctwoodle, [Apache License 2.0](LICENSE), with the upstream [NOTICE](NOTICE). The CC BY 4.0 licence on the rest of this repo does not apply to this folder. None of these seven are among the rules upstream adapted from ThreatDefence or Sentinel-As-Code.

**Community content (tier 4, test level E).** The author tuned some of these against their own ARTEX runs. The figures below are the author's claims, and we have not reproduced them. We checked that every query parses, but have not run them on data. Run them alert-only first.

| File | Platform | What it finds | Before you deploy |
|---|---|---|---|
| `agent-driven-web-attack.yaml` | Sentinel | One source showing 3 or more of 5 signs of automation (or 2 with login brute force). Author: an overnight ARTEX run scored 5 of 5, no internet scanner reached 3 | Add your scanners to `ApprovedScanners` and your CDN or load balancer to `CdnRanges`. Only Cloudflare is listed |
| `web-trap-agent-canary.yaml` | Sentinel | A request to a path that only planted, hidden instructions mention | Needs a canary page on your site. Set `CanaryPath` and keep it private. Search crawlers and link checkers that read page source may also hit it |
| `web-trap-decoy-api.yaml` | Sentinel | A client working through a decoy API: journal pages, fake logins, bait files | Needs a decoy API. Set the four path settings to your own |
| `web-trap-human-check-automation.yaml` | Sentinel | A script fetching or failing a "prove you're human" challenge | Needs such a challenge. Set `CheckPath`, plus `AppEventIdent` or `AppEventSource` for failed answers |
| `imds-token-from-server.yaml` | Defender XDR | A server process reaching the cloud metadata endpoint | Lists **Windows process names only**, so Linux servers are not covered despite the description. Also fires when no URL was recorded, so expect noise from legitimate Azure SDK use |
| `managed-identity-new-ip.yaml` | Sentinel | A managed identity signing in from an IP not seen for it in 14 days. Pair it with the rule above | Needs `AADManagedIdentitySignInLogs`. New identities and changing egress IPs will alert |
| `webshell-lateral-from-w3wp.yaml` | Defender XDR | Lateral movement commands run under the IIS worker. Author: 34 matches in a live ARTEX run | Looks at process command lines only. The SMB, SQL and LDAP connections in the description are not queried as network events |

Don't edit these files in place. To update, re-copy from a newer commit and change the pin above. Upstream plans to merge into [Sentinel-As-Code](https://github.com/noodlemctwoodle/Sentinel-As-Code) and archive this repository.

## Not copied

- `web-app-object-id-walk.yaml`: with its default `ObjectPath` it cannot fire at `4eb619f`. The first capture group is the record type (`orders`), not the ID. Changing `(orders|tickets|invoices)` to `(?:orders|tickets|invoices)` fixes it.
- `mutated-then-success-iis.yaml`: it alerts even when no request succeeded. `FailedThenSucceeded` is only a column.
- `11-network-iocs.yaml`: a mixed-vendor list without a source link per value. Leads only.
- The rest were not selected. Many overlap with hunts and SigmaHQ rules already in this repo.
