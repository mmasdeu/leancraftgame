#!/usr/bin/env python3
"""Build the hosted site: static files for any web server with PHP, plus api/run.php.

    python3 deploy/build_static.py --out dist/hosted

Upload the folder's content to the web server, copy api/config.example.php to api/config.php and
edit it (DEPLOY.md). Everything the browser reads (levels, lessons) is a file; only checking code
goes through api/run.php to server B. Run it again after a change to the levels."""
import argparse
import json
import shutil
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
sys.path.insert(0, str(ROOT / "web"))
import server  # noqa: E402


def main():
    ap = argparse.ArgumentParser(description=__doc__.split("\n")[0])
    ap.add_argument("--out", default="dist/hosted")
    ap.add_argument("--goatcounter", default="mmasdeu", help="GoatCounter site code (empty: no counting)")
    opts = ap.parse_args()
    out = ROOT / opts.out
    shutil.rmtree(out, ignore_errors=True)
    shutil.copytree(ROOT / "web" / "static", out)
    api = out / "api"
    (api / "levels").mkdir(parents=True)
    (out / "config.js").write_text('window.LEANCRAFT = { online: false, hosted: true, staticApi: true, '
                                   f'goatcounter: {json.dumps(opts.goatcounter)} }};\n', encoding="utf-8")
    numbers = server.level_numbers()
    listing = []
    for n in server.LEVELS:
        lv = server.load_level(n, numbers)
        listing.append({k: lv[k] for k in ("id", "num", "slug", "tpl", "rev", "pred", "world", "title", "skill")})
        (api / "levels" / f"{n}.json").write_text(json.dumps(server.public_level(server.load_level(n))), encoding="utf-8")
    (api / "levels.json").write_text(json.dumps(listing), encoding="utf-8")
    intro = (ROOT / "LeanCraftGame" / "Intro.md").read_text(encoding="utf-8")
    (api / "intro.json").write_text(json.dumps({"markdown": server.LOCAL_NOTE.sub(server.HOSTED_NOTE, intro)}),
                                    encoding="utf-8")
    php = ROOT / "deploy" / "php"
    shutil.copy(php / "run.php", api / "run.php")
    shutil.copy(php / "config.example.php", api / "config.example.php")
    shutil.copy(php / "htaccess", api / ".htaccess")
    print(f"Built {out} ({len(server.LEVELS)} levels). Upload it, then create api/config.php (DEPLOY.md).")


if __name__ == "__main__":
    main()
