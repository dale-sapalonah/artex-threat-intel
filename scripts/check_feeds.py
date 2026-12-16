#!/usr/bin/env python3
"""Check the machine-readable ARTEX sources and update iocs.csv / sources.csv.

Run by .github/workflows/feed-check.yml. It reads two local clones that the
workflow makes (it never runs code from them):

    python3 scripts/check_feeds.py --talos DIR --artex DIR --report FILE

What it does:
  1. Talos IOC list (TALOS-RL-202611): adds any new IPv4 values as low
     confidence, hunt-only rows, with first_seen set to the run date (the
     day the value was first seen in the published list). Removed values
     are reported, not deleted.
  2. Talos repo: reports new files from this month or last month that
     mention ARTEX. These need a human to add a source entry first.
  3. ARTEX source (ARTEX-SRC): checks that every ARTEX-SRC indicator still
     exists at upstream HEAD. Moves the pin to HEAD when all of them are
     found and either a new release tag exists or the pin is older than
     PIN_MAX_AGE_DAYS. Missing indicators are reported and block the move.

Writes a Markdown report to --report and prints changed=/drift= lines for
$GITHUB_OUTPUT. Exports are rebuilt by the workflow, not here.
"""
import argparse
import base64
import csv
import datetime as dt
import hashlib
import os
import re
import struct
import subprocess
import sys

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
IOCS = os.path.join(ROOT, "iocs", "iocs.csv")
SOURCES = os.path.join(ROOT, "iocs", "sources.csv")
TALOS_ID = "TALOS-RL-202611"
TALOS_FILE = "2026/11/artex-and-beyond.txt"
TALOS_CONTEXT = "ARTEX infrastructure seen by Talos/ReversingLabs (largely exposed consoles): hunt, not proof of misuse"
ARTEX_ID = "ARTEX-SRC"
FAVICON = "web/src/app/favicon.ico"
PIN_MAX_AGE_DAYS = 28
IPV4 = re.compile(r"^(?:\d{1,3}\.){3}\d{1,3}$")


def read_csv(path):
    with open(path, newline="", encoding="utf-8") as f:
        rd = csv.DictReader(f)
        return rd.fieldnames, list(rd)


def write_csv(path, fields, rows):
    with open(path, "w", newline="", encoding="utf-8") as f:
        w = csv.DictWriter(f, fieldnames=fields, lineterminator="\r\n")
        w.writeheader()
        w.writerows(rows)


def git(repo, *args):
    return subprocess.run(["git", "-C", repo, *args], check=True, capture_output=True, text=True).stdout


def mmh3_32(key):
    c1, c2, h, n = 0xcc9e2d51, 0x1b873593, 0, len(key)
    rot = lambda x, r: ((x << r) | (x >> (32 - r))) & 0xffffffff
    for i in range(n // 4):
        k = struct.unpack_from("<I", key, i * 4)[0]
        h ^= (rot((k * c1) & 0xffffffff, 15) * c2) & 0xffffffff
        h = (rot(h, 13) * 5 + 0xe6546b64) & 0xffffffff
    tail, k = key[n // 4 * 4:], 0
    for i in reversed(range(len(tail))):
        k ^= tail[i] << (8 * i)
    if tail:
        h ^= (rot((k * c1) & 0xffffffff, 15) * c2) & 0xffffffff
    h ^= n
    for s, m in ((16, 0x85ebca6b), (13, 0xc2b2ae35)):
        h = ((h ^ (h >> s)) * m) & 0xffffffff
    h ^= h >> 16
    return h - (1 << 32) if h & 0x80000000 else h


def check_talos(talos, iocs, report):
    lines = git(talos, "show", f"HEAD:{TALOS_FILE}").splitlines()
    vals, odd = set(), []
    for raw in lines:
        v = raw.strip().replace("[.]", ".")
        if not v or v.endswith(":"):
            continue
        (vals.add(v) if IPV4.match(v) else odd.append(v))
    have = {r["indicator"] for r in iocs if TALOS_ID in r["sources"].split(";")}
    known = {r["indicator"] for r in iocs}
    added = sorted(vals - known)
    for v in added:
        iocs.append({"indicator": v, "type": "ipv4", "actor": "ARTEX (generic)", "context": TALOS_CONTEXT,
                     "confidence": "low", "sources": TALOS_ID, "first_seen": dt.date.today().isoformat()})
    gone = sorted(have - vals)
    report.append(f"### Talos list `{TALOS_FILE}`\n")
    report.append(f"- Talos IOC list: {len(vals)} IPv4 values upstream, {len(added)} new rows added (low confidence, hunt only).")
    if gone:
        report.append(f"- Talos IOC list: {len(gone)} values in iocs.csv are no longer in the list. Not removed; review: " + ", ".join(f"`{g}`" for g in gone[:20]))
    if odd:
        report.append(f"- Talos IOC list: {len(odd)} lines were not IPv4 and were skipped; review: " + ", ".join(f"`{o}`" for o in odd[:20]))
    report.append("")
    return bool(added)


def talos_candidates(talos, report):
    today = dt.date.today()
    prev = (today.replace(day=1) - dt.timedelta(days=1))
    dirs = {f"{today:%Y/%m}", f"{prev:%Y/%m}"}
    files = [p for p in git(talos, "ls-tree", "-r", "--name-only", "HEAD").splitlines()
             if p.rsplit("/", 1)[0] in dirs and p.endswith(".txt") and p != TALOS_FILE]
    hits = []
    for p in files:
        body = git(talos, "show", f"HEAD:{p}")
        if "artex" in p.lower() or "artex" in body.lower():
            hits.append(p)
    if hits:
        report.append("### New Talos files that mention ARTEX (need a source entry first)\n")
        report += [f"- https://github.com/Cisco-Talos/IOCs/blob/main/{h}" for h in hits]
        report.append("")
    return hits


def artex_needle(r):
    v = r["indicator"]
    if r["type"] == "port":
        return v.split("/")[0]
    if r["type"] == "filename-pattern":
        return v.rstrip("*")
    return v


def check_artex(artex, iocs, sources, report):
    head = git(artex, "rev-parse", "HEAD").strip()
    head_date = git(artex, "log", "-1", "--format=%cs").strip()
    tags = [l.rsplit("/", 1)[-1] for l in git(artex, "ls-remote", "--tags", "origin").splitlines() if not l.endswith("^{}")]
    tags = sorted(tags, key=lambda t: [(0, int(x)) if x.isdigit() else (1, x) for x in re.split(r"[.\-]", t.lstrip("v"))])
    latest_tag = tags[-1] if tags else "none"
    texts = []
    for dirpath, dirnames, filenames in os.walk(artex):
        dirnames[:] = [d for d in dirnames if d != ".git"]
        for fn in filenames:
            try:
                with open(os.path.join(dirpath, fn), encoding="utf-8", errors="ignore") as f:
                    texts.append(f.read())
            except OSError:
                pass
    blob = "\n".join(texts)
    fav = open(os.path.join(artex, FAVICON), "rb").read() if os.path.exists(os.path.join(artex, FAVICON)) else b""
    missing = []
    for r in iocs:
        if ARTEX_ID not in r["sources"].split(";"):
            continue
        if r["type"] == "favicon-sha256":
            ok = fav and hashlib.sha256(fav).hexdigest() == r["indicator"]
        elif r["type"] == "favicon-mmh3":
            ok = fav and str(mmh3_32(base64.encodebytes(fav))) == r["indicator"]
        else:
            ok = artex_needle(r) in blob
        if not ok:
            missing.append(r["indicator"])
    src = sources[ARTEX_ID]
    pinned = re.search(r"/tree/([0-9a-f]{40})", src["url"]).group(1)
    pinned_tag = (re.search(r"latest tag (\S+?)[;)]", src["title"]) or re.search(r"\((v[\d.]+)", src["title"]))
    pinned_tag = pinned_tag.group(1) if pinned_tag else ""
    age = (dt.date.today() - dt.date.fromisoformat(src["date"])).days
    n = sum(1 for r in iocs if ARTEX_ID in r["sources"].split(";"))
    report.append("### ARTEX source (BaaRai/ARTEX)\n")
    report.append(f"- ARTEX source: upstream HEAD `{head[:8]}` ({head_date}), latest tag `{latest_tag}`. Pinned `{pinned[:8]}` ({src['date']}, {age} days old).")
    report.append(f"- ARTEX source: {n - len(missing)} of {n} ARTEX-SRC indicators found at HEAD.")
    moved = False
    if missing:
        report.append("- ARTEX source: **not found at HEAD, so the pin was not moved:** " + ", ".join(f"`{m}`" for m in missing))
    elif head != pinned and (latest_tag != pinned_tag or age > PIN_MAX_AGE_DAYS):
        src.update(title=f"ARTEX source repository at commit {head[:8]} (main; latest tag {latest_tag}); artifacts re-verified {dt.date.today().isoformat()}",
                   date=head_date, url=f"https://github.com/BaaRai/ARTEX/tree/{head}")
        report.append(f"- ARTEX source: pin moved to `{head[:8]}`.")
        moved = True
    else:
        report.append("- ARTEX source: pin left as is (no new tag, and the pin is recent).")
    report.append("")
    return moved, missing, head


def touch_docs(iocs, report_lines, artex_head):
    today = dt.date.today().isoformat()
    readme = os.path.join(ROOT, "README.md")
    t = open(readme, encoding="utf-8", newline="").read()
    t = re.sub(r"Last update: \*\*\d{4}-\d{2}-\d{2}\*\*", f"Last update: **{today}**", t)
    hm = sum(1 for r in iocs if r["confidence"] in ("high", "medium"))
    t = re.sub(r"[\d,]+ indicators \([\d,]+ high/medium\)", f"{len(iocs):,} indicators ({hm:,} high/medium)", t)
    if artex_head:
        t = re.sub(r"@ `[0-9a-f]{8}`( \([^)]*\))?", f"@ `{artex_head[:8]}` (artifacts re-verified {today})", t)
    open(readme, "w", encoding="utf-8", newline="").write(t)
    if artex_head:
        ta = os.path.join(ROOT, "intel", "tool-artifacts.md")
        t = open(ta, encoding="utf-8", newline="").read()
        t = re.sub(r"Re-checked on [^`]+ at `[0-9a-f]{8}` \([^)]*\)",
                   f"Re-checked on {today} at `{artex_head[:8]}` (the HEAD of main that day)", t)
        open(ta, "w", encoding="utf-8", newline="").write(t)
    cl = os.path.join(ROOT, "CHANGELOG.md")
    t = open(cl, encoding="utf-8", newline="").read()
    bullets = [l for l in report_lines if l.startswith("- ")]
    entry = f"## {today}: Automated feed check\n" + "\n".join(bullets) + "\n\n"
    t = t.replace("# Changelog\n\n", "# Changelog\n\n" + entry, 1)
    open(cl, "w", encoding="utf-8", newline="").write(t)


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--talos", required=True)
    ap.add_argument("--artex", required=True)
    ap.add_argument("--report", required=True)
    a = ap.parse_args()
    ifields, iocs = read_csv(IOCS)
    sfields, srows = read_csv(SOURCES)
    sources = {r["source_id"]: r for r in srows}
    report = [f"## Automated feed check, {dt.date.today().isoformat()}\n"]
    added = check_talos(a.talos, iocs, report)
    candidates = talos_candidates(a.talos, report)
    moved, missing, head = check_artex(a.artex, iocs, sources, report)
    changed = added or moved
    if changed:
        write_csv(IOCS, ifields, iocs)
        write_csv(SOURCES, sfields, srows)
        touch_docs(iocs, report, head if moved else None)
    report.append("_Generated by `scripts/check_feeds.py`. Only machine-readable sources are checked here; "
                  "government and vendor reports are covered by the research checklist in `docs/research-routine.md`._")
    open(a.report, "w", encoding="utf-8").write("\n".join(report) + "\n")
    print(f"changed={'true' if changed else 'false'}")
    print(f"drift={'true' if (missing or candidates) else 'false'}")


if __name__ == "__main__":
    sys.exit(main())
