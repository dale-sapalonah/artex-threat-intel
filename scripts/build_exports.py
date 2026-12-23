#!/usr/bin/env python3
"""Build every derived IOC export from iocs/iocs.csv and iocs/sources.csv.

iocs.csv is the single source of truth. Edit it, then run:
    python3 scripts/build_exports.py
Outputs (all regenerated, do not hand-edit):
    iocs/iocs.json, iocs/stix2.json, iocs/misp-event.json,
    iocs/blocklists/*.txt, iocs/IOCS.md
"""
import csv
import json
import os
import re
import uuid
from datetime import datetime, timezone

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
IOC_DIR = os.path.join(ROOT, "iocs")
NS = uuid.UUID("6f1d8a52-9a0e-4f52-9b8e-a27e7c0a1e11")  # fixed namespace -> stable STIX ids
CONF = {"high": 85, "medium": 60, "low": 30}
ISO_DATE = re.compile(r"\d{4}-\d{2}-\d{2}")


def defang(v, t):
    if t in ("ipv4", "domain", "domain-dualuse"):
        return v.replace(".", "[.]")
    if t == "ipv4-cidr":
        return v.replace(".", "[.]")
    if t == "ipv6":
        return v.replace(":", "[:]")
    return v


def load():
    with open(os.path.join(IOC_DIR, "iocs.csv"), newline="") as f:
        iocs = list(csv.DictReader(f))
    with open(os.path.join(IOC_DIR, "sources.csv"), newline="") as f:
        sources = {r["source_id"]: r for r in csv.DictReader(f)}
    for sid, s in sources.items():
        if s.get("tier") not in ("1", "2", "3", "4"):
            raise SystemExit(f"Source {sid}: tier must be 1-4, got {s.get('tier')!r}")
        if not ISO_DATE.fullmatch(s["date"]):
            raise SystemExit(f"Source {sid}: date must be YYYY-MM-DD, got {s['date']!r}")
    seen = set()
    for r in iocs:
        key = (r["type"], r["indicator"])
        if key in seen:
            raise SystemExit(f"Duplicate indicator {r['indicator']} ({r['type']}): merge the rows and their sources")
        seen.add(key)
        for s in r["sources"].split(";"):
            if s not in sources:
                raise SystemExit(f"Unknown source id {s!r} on {r['indicator']}")
        if r["first_seen"] and not ISO_DATE.fullmatch(r["first_seen"]):
            raise SystemExit(f"first_seen must be empty or YYYY-MM-DD on {r['indicator']}, got {r['first_seen']!r}")
    return iocs, sources


def stix_pattern(r):
    v, t = r["indicator"], r["type"]
    esc = v.replace("\\", "\\\\").replace("'", "\\'")
    return {
        "ipv4": f"[ipv4-addr:value = '{esc}']",
        "ipv6": f"[ipv6-addr:value = '{esc}']",
        "ipv4-cidr": f"[ipv4-addr:value ISSUBSET '{esc}']",
        "domain": f"[domain-name:value = '{esc}']",
        "sha256": f"[file:hashes.'SHA-256' = '{esc}']",
        "sha1": f"[file:hashes.'SHA-1' = '{esc}']",
        "md5": f"[file:hashes.MD5 = '{esc}']",
        "x509-cn": f"[x509-certificate:subject LIKE '%CN={esc}%']",
        "x509-sha256": f"[x509-certificate:hashes.'SHA-256' = '{esc}']",
        "filename": f"[file:name = '{esc}']",
        "uri-path": f"[url:value LIKE '%{esc}%']",
        "user-agent": f"[network-traffic:extensions.'http-request-ext'.request_header.'User-Agent' LIKE '%{esc}%']",
    }.get(t)


def main():
    iocs, sources = load()
    now = datetime.now(timezone.utc).strftime("%Y-%m-%dT%H:%M:%SZ")

    # JSON
    out = []
    for r in iocs:
        out.append({**r, "sources": [
            {"id": s, "publisher": sources[s]["publisher"], "date": sources[s]["date"], "url": sources[s]["url"]}
            for s in r["sources"].split(";")]})
    with open(os.path.join(IOC_DIR, "iocs.json"), "w") as f:
        json.dump({"generated": now, "count": len(out), "indicators": out}, f, indent=2)

    # STIX 2.1
    objs = [{"type": "identity", "spec_version": "2.1", "id": "identity--" + str(uuid.uuid5(NS, "producer")),
             "created": "2026-12-12T00:00:00Z", "modified": "2026-12-12T00:00:00Z",
             "name": "artex-threat-intel (community)", "identity_class": "organization"}]
    ident = objs[0]["id"]
    for r in iocs:
        p = stix_pattern(r)
        if not p or r["type"] == "domain-dualuse":
            continue
        src = [sources[s] for s in r["sources"].split(";")]
        objs.append({
            "type": "indicator", "spec_version": "2.1",
            "id": "indicator--" + str(uuid.uuid5(NS, r["type"] + ":" + r["indicator"])),
            "created_by_ref": ident, "created": "2026-12-12T00:00:00Z", "modified": now,
            "name": f"{r['actor']}: {r['context']}"[:250], "pattern": p, "pattern_type": "stix",
            "valid_from": min(s["date"] for s in src) + "T00:00:00Z",
            "confidence": CONF.get(r["confidence"], 50), "labels": ["artex", r["type"]],
            "external_references": [{"source_name": s["publisher"], "description": s["title"], "url": s["url"]} for s in src],
            "object_marking_refs": ["marking-definition--94868c89-83c2-464b-929b-a1a8aa3c8487"],  # TLP:CLEAR
        })
    with open(os.path.join(IOC_DIR, "stix2.json"), "w") as f:
        json.dump({"type": "bundle", "id": "bundle--" + str(uuid.uuid5(NS, "bundle")), "objects": objs}, f, indent=2)

    # MISP
    mtype = {"ipv4": ("Network activity", "ip-dst"), "ipv6": ("Network activity", "ip-dst"), "domain": ("Network activity", "domain"),
             "domain-dualuse": ("Network activity", "domain"), "sha256": ("Payload delivery", "sha256"), "sha1": ("Payload delivery", "sha1"), "md5": ("Payload delivery", "md5"),
             "ipv4-cidr": ("Network activity", "ip-dst"),
             "x509-sha256": ("Network activity", "x509-fingerprint-sha256"), "filename": ("Artifacts dropped", "filename"),
             "user-agent": ("Network activity", "user-agent"), "path": ("Artifacts dropped", "filename"),
             "filename-pattern": ("Artifacts dropped", "filename"), "docker-image": ("Artifacts dropped", "text")}
    attrs = []
    for r in iocs:
        if r["type"] not in mtype:
            continue
        cat, t = mtype[r["type"]]
        attrs.append({"uuid": str(uuid.uuid5(NS, "misp:" + r["type"] + ":" + r["indicator"])), "category": cat, "type": t,
                      "value": r["indicator"], "comment": f"{r['actor']} | {r['context']} | {r['sources']}"[:255],
                      "to_ids": r["confidence"] == "high" and r["type"] in ("ipv4", "domain", "sha256", "user-agent", "filename")})
    misp = {"Event": {"uuid": str(uuid.uuid5(NS, "misp-event")), "info": "ARTEX agentic AI framework intrusions (community IOC set)",
                      "date": now[:10], "threat_level_id": "1", "analysis": "1", "distribution": "3",
                      "Tag": [{"name": "tlp:clear"}, {"name": "misp-galaxy:tool=\"ARTEX\""}], "Attribute": attrs}}
    with open(os.path.join(IOC_DIR, "misp-event.json"), "w") as f:
        json.dump(misp, f, indent=2)

    # Blocklists (high/medium confidence only; dual-use never)
    bl = os.path.join(IOC_DIR, "blocklists")
    os.makedirs(bl, exist_ok=True)
    groups = {"ipv4.txt": ["ipv4"], "domains.txt": ["domain"], "hashes.txt": ["sha256", "sha1", "md5"], "user-agents.txt": ["user-agent"]}
    for fn, types in groups.items():
        vals = sorted({r["indicator"] for r in iocs if r["type"] in types and r["confidence"] in ("high", "medium")})
        with open(os.path.join(bl, fn), "w") as f:
            f.write(f"# ARTEX community IOCs ({', '.join(types)}), high+medium confidence. Generated {now}.\n")
            f.write("# Network IOCs are short-lived and may be reassigned: hunt first, block with care.\n")
            f.write("\n".join(vals) + "\n")
    low_ips = sorted({r["indicator"] for r in iocs if r["type"] == "ipv4" and r["confidence"] == "low"})
    with open(os.path.join(bl, "ipv4-hunt-low.txt"), "w") as f:
        f.write(f"# ARTEX-related IPs at LOW confidence (mostly exposed ARTEX consoles from Talos/ReversingLabs scans). Generated {now}.\n")
        f.write("# HUNT ONLY: match against logs for context. Do not block; exposure is not proof of misuse.\n")
        f.write("\n".join(low_ips) + "\n")

    # Markdown table
    tier_of = {k: v.get("tier", "?") for k, v in sources.items()}
    order = ["sha256", "sha1", "md5", "x509-sha256", "x509-cn", "favicon-mmh3", "favicon-sha256", "http-title", "http-header", "port", "string", "domain", "domain-dualuse", "user-agent", "user-agent-pattern", "aws-session-name", "cloud-resource-name-pattern", "cloud-resource-name", "entra-app-id", "filename", "filename-pattern",
             "path", "account-pattern", "sql-agent-job", "intent-id", "docker-image", "av-detection", "uri-path", "s3-key", "banner-sha1", "ipv4"]
    order += sorted({r["type"] for r in iocs} - set(order))  # new types are listed last, never dropped
    lines = ["# ARTEX IOC table", "", f"_Generated {now} from `iocs.csv`. Network values are defanged here; raw values are in the CSV/JSON/STIX/MISP files._", "",
             f"**{len(iocs)} indicators.** Every row is traceable to at least one source in [sources.csv](sources.csv). Tiers: T1 government, T2 major vendor, T3 primary artifact (ARTEX source code), T4 community/corroboration only.", ""]
    for t in order:
        rows = [r for r in iocs if r["type"] == t]
        if not rows:
            continue
        hidden = 0
        if t == "ipv4":
            hidden = sum(1 for r in rows if r["confidence"] == "low")
            rows = [r for r in rows if r["confidence"] != "low"]
        lines += [f"## {t} ({len(rows) + hidden})", ""]
        if hidden:
            lines += [f"_{hidden} low-confidence IPs (mostly exposed ARTEX consoles from Talos/ReversingLabs scanning) are not listed here; see [blocklists/ipv4-hunt-low.txt](blocklists/ipv4-hunt-low.txt). Hunt only._", ""]
        lines += ["| Indicator | Actor | Context | Confidence | Sources (tier) |", "|---|---|---|---|---|"]
        for r in rows:
            v = defang(r["indicator"], t).replace("|", "\\|")
            src = ", ".join(f"{x} (T{tier_of.get(x, '?')})" for x in r["sources"].split(";"))
            lines.append(f"| `{v}` | {r['actor']} | {r['context']} | {r['confidence']} | {src} |")
        lines.append("")
    with open(os.path.join(IOC_DIR, "IOCS.md"), "w") as f:
        f.write("\n".join(lines))
    print(f"Built exports for {len(iocs)} indicators ({len(objs) - 1} STIX indicators, {len(attrs)} MISP attributes)")


if __name__ == "__main__":
    main()
