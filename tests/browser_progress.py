"""Browser test of saved progress across versions (see "progress across versions" in app.js).

    python3 tests/browser_progress.py

Plants progress in the old format (a `cleared` list, drafts by level number) as the release before
fingerprints saved it, opens the game, and checks that

* levels whose task did not change stay done (L1, L7), and the world counter agrees;
* an updated level is marked new, and opening it runs the player's saved code on the new tests:
  a correct saved answer makes the level done again (L9), a wrong one leaves it updated, with
  the "Keep my ✓" button that makes it done without a test (L16);
* when the starting code changed, the earlier code is set aside, offered back by a button (L30).
Needs Playwright with Chromium and Lean (the tests of L9 and L16 are run).
"""
import argparse
import json
import sys
import threading
from http.server import ThreadingHTTPServer
from pathlib import Path

from playwright.sync_api import sync_playwright

ROOT = Path(__file__).resolve().parent.parent
sys.path.insert(0, str(ROOT / "web"))
import server  # noqa: E402

P = "leancraftgame.v3r."


def main():
    argparse.ArgumentParser(description=__doc__.split("\n")[0]).parse_args()
    legacy = json.loads((ROOT / "web/static/legacy-revs.json").read_text(encoding="utf-8"))
    num = {slug: e["num"] for slug, e in legacy.items()}
    cur = {server.load_level(n)["slug"]: server.load_level(n) for n in server.LEVELS}
    changed = {s for s, e in legacy.items() if s in cur and cur[s]["rev"] != e["rev"]}
    retpl = {s for s, e in legacy.items() if s in cur and cur[s]["tpl"] != e["tpl"]}
    assert "reading-a-file" not in changed and "stating-theorems" not in changed
    assert {"junk-values", "sets", "instances"} <= changed and "instances" in retpl
    server.prepare_lean()
    server.Handler.opts = argparse.Namespace(jobs=4, timeout=150)
    server.Handler.cache = server.Cache()
    httpd = ThreadingHTTPServer(("127.0.0.1", 0), server.Handler)
    threading.Thread(target=httpd.serve_forever, daemon=True).start()
    base = f"http://127.0.0.1:{httpd.server_address[1]}"
    code = lambda n, name: (ROOT / "variants" / f"L{n}" / name).read_text(encoding="utf-8")
    old = {  # what the earlier release saved
        P + "cleared": json.dumps([num["reading-a-file"], num["stating-theorems"], num["junk-values"],
                                   num["sets"], num["instances"]]),
        P + f"draft.{num['junk-values']}": json.dumps(code(num["junk-values"], "correct.lean")),
        P + f"draft.{num['sets']}": json.dumps(code(num["sets"], sorted(
            f.name for f in (ROOT / "variants" / f"L{num['sets']}").glob("bug*.lean"))[0])),
        P + f"draft.{num['instances']}": json.dumps("-- my earlier answers\n"),
        P + "level": json.dumps(num["reading-a-file"]),
    }
    try:
        with sync_playwright() as p:
            browser = p.chromium.launch(headless=True, args=["--disable-dev-shm-usage"])
            page = browser.new_page()
            errors = []
            page.on("pageerror", lambda e: errors.append(str(e)))
            page.on("dialog", lambda d: d.accept())
            page.goto(base + "/", wait_until="networkidle")
            page.evaluate("o => { localStorage.clear(); for (const [k, v] of Object.entries(o)) localStorage.setItem(k, v); }", old)
            page.goto(base + "/", wait_until="networkidle")
            ls = lambda k: page.evaluate("k => JSON.parse(localStorage.getItem(k))", P + k)
            # migrated
            assert ls("schema") == 2 and ls("cleared") is None
            assert set(ls("done")) == {"reading-a-file", "stating-theorems", "junk-values", "sets", "instances"}, ls("done")
            assert ls("level") == "reading-a-file", ls("level")
            assert ls("draft.junk-values") and page.evaluate("k => localStorage.getItem(k)", P + f"draft.{num['junk-values']}") is None
            tab = lambda slug: page.locator(f'.level-tab[data-id="{cur[slug]["id"]}"]')
            # the first world is open: L1 is done, and the world counter says 1 of 6... for the open world
            assert tab("reading-a-file").locator(".done").count() == 1
            # an untouched level stays done in the menu; the world counter counts only done levels
            first = page.locator(".world-toggle .count").first.inner_text()
            assert first.startswith("1/"), first
            # L9: updated, but the saved code still passes the new tests
            page.goto(f"{base}/?level={cur['junk-values']['id']}", wait_until="networkidle")
            page.wait_for_function("document.querySelector('#summary').textContent.includes('Level cleared')", timeout=240000)
            assert "still passes the updated tests" in page.inner_text("#summary")
            assert ls("done")["junk-values"] == cur["junk-values"]["rev"]
            assert page.locator(".notice").count() == 0
            # L16 (sets): updated, the saved code is a wrong answer: stays updated, "Keep my ✓" works
            page.goto(f"{base}/?level={cur['sets']['id']}", wait_until="networkidle")
            page.wait_for_function("document.querySelector('.notice .note-text').textContent.includes('no longer passes')",
                                   timeout=240000)
            assert ls("done")["sets"] != cur["sets"]["rev"]
            assert tab("sets").locator(".new").count() == 1
            page.click("#keep")
            assert ls("done")["sets"] == cur["sets"]["rev"] and page.locator(".notice").count() == 0
            assert tab("sets").locator(".done").count() == 1
            # L30 (instances): the starting code changed: the earlier code is set aside and can be restored
            page.goto(f"{base}/?level={cur['instances']['id']}", wait_until="networkidle")
            assert page.locator(".notice #restore").count() == 1
            assert "my earlier answers" not in page.input_value("#src")
            page.click("#restore")
            assert "my earlier answers" in page.input_value("#src")
            # a reload keeps everything
            page.reload(wait_until="networkidle")
            assert ls("schema") == 2 and not errors, errors
            browser.close()
    finally:
        httpd.shutdown()
        httpd.server_close()
    print("Progress across versions works through the browser UI.")


if __name__ == "__main__":
    main()
