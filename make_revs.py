#!/usr/bin/env python3
"""The fingerprints of the levels at a git revision (see `fingerprints` in web/server.py).

    python3 make_revs.py REF               print {slug: {num, tpl, rev, pred}} as JSON
    python3 make_revs.py REF --write       ... into web/static/legacy-revs.json
    python3 make_revs.py --since REF       which levels changed since REF, and how

`legacy-revs.json` is the baseline for players whose progress was saved before the game kept
fingerprints (it is the content of the first release that kept none, v3.0.0): a level they
cleared counts as done only if its fingerprint is still the one in that file. Keep the file, and
regenerate it from the same tag whenever `fingerprints` changes.
"""
import argparse
import json
import subprocess
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent
sys.path.insert(0, str(ROOT / "web"))
import server  # noqa: E402


def git(*args):
    r = subprocess.run(["git", *args], cwd=ROOT, capture_output=True, text=True)
    return r.stdout if r.returncode == 0 else None


def at(ref):
    """{slug: {num, tpl, rev, pred}} for the levels of `ref` (the working tree when ref is "WORK")."""
    out = {}
    if ref == "WORK":
        folders = [(n, lambda f, n=n: (ROOT / "LeanCraftGame" / f"L{n}" / f).read_text(encoding="utf-8"))
                   for n in server.LEVELS]
    else:
        names = (git("ls-tree", "--name-only", ref, "LeanCraftGame/") or "").split()
        nums = sorted(int(x.rsplit("/L", 1)[1]) for x in names if x.rsplit("/", 1)[-1][1:].isdigit()
                      and x.rsplit("/", 1)[-1].startswith("L"))
        folders = [(n, lambda f, n=n: git("show", f"{ref}:LeanCraftGame/L{n}/{f}")) for n in nums]
    for pos, (n, read) in enumerate(folders, 1):
        files = {f: read(f) for f in ("Player.lean", "Tests.lean", "level.json")}
        if None in files.values():
            continue
        slug = json.loads(files["level.json"]).get("slug")
        if slug:
            out[slug] = {"num": n} | server.fingerprints(files["Player.lean"], files["Tests.lean"], files["level.json"])
    return out


def main():
    ap = argparse.ArgumentParser(description=__doc__.split("\n")[0])
    ap.add_argument("ref", nargs="?", help="a git revision (a tag)")
    ap.add_argument("--since", metavar="REF", help="report the levels that changed since REF")
    ap.add_argument("--write", action="store_true", help="write web/static/legacy-revs.json")
    opts = ap.parse_args()
    if opts.since:
        old, new = at(opts.since), at("WORK")
        for slug, e in new.items():
            o = old.get(slug)
            what = ("new level" if o is None else "task changed: players must clear it again (unless their code still passes)"
                    if o["rev"] != e["rev"] else "starting code changed" if o["tpl"] != e["tpl"]
                    else "predictions changed" if o["pred"] != e["pred"] else "")
            if what:
                print(f"L{e['num']:<3}{slug:24s}{what}")
        for slug in old.keys() - new.keys():
            print(f"removed: {slug}")
        return
    if not opts.ref:
        ap.error("give a REF or --since REF")
    text = json.dumps(at(opts.ref), indent=1, sort_keys=False) + "\n"
    if opts.write:
        (ROOT / "web" / "static" / "legacy-revs.json").write_text(text, encoding="utf-8")
        print(f"Wrote web/static/legacy-revs.json ({len(text.splitlines())} lines)")
    else:
        sys.stdout.write(text)


if __name__ == "__main__":
    main()
