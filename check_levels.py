#!/usr/bin/env python3
"""Check every level against its sample answers in variants/L<n>/.

    python3 check_levels.py            all levels, in the order they are played
    python3 check_levels.py 1 4        only the levels in LeanCraftGame/L1 and LeanCraftGame/L4

* An answer named `correct*.lean` or `fix*.lean` must pass every test.
* An answer named `bug*.lean` must fail at least one test (❌), or be rejected
  before the tests run (for example by a check in level.json).
* An answer named `other*.lean` is a statement other than the one asked for that no proof
  within the referee's reach refutes: a *true* one (such as `(a + b) ^ 2 = (a + b) ^ 2` for
  the binomial formula), or a false one whose counterexample the referee cannot build. It
  must not clear the level, and must get no ❌ (only ❓).
* The starting code (`Player.lean` as the player sees it) must not clear the level.
* Every level's metadata (predictions, public tests, hints) must match its tests.

    python3 check_levels.py --static   only check the metadata (no Lean needed)
    python3 check_levels.py 5 --batch  one Lean process per answer, not per test: several times
                                       faster (the verdicts are the same; see `run_batch`)

Prints one line per answer and exits with status 1 if anything is unexpected.
"""
import argparse
import json
import re
import queue
import subprocess
import sys
import threading
import time
from concurrent.futures import ThreadPoolExecutor
from pathlib import Path

ROOT = Path(__file__).resolve().parent
sys.path.insert(0, str(ROOT / "web"))
import server  # noqa: E402

tidy = getattr(server, "tidy", lambda text: text)      # this checkout may not have the newer helper

ICON = {"pass": "✅", "fail": "❌", "unknown": "❓", "error": "⚠️"}


def run(n, code, jobs, timeout, cache):
    """Run level `n` on `code`; return (compile result, results by test id, summary)."""
    events = queue.Queue()
    threading.Thread(target=server.run_level, daemon=True,
                     args=(server.Run(), n, code, events, jobs, timeout, cache)).start()
    compiled, results, done = None, {}, None
    while (ev := events.get()) is not None:
        kind, data = ev
        if kind == "compile":
            compiled = data
        elif kind == "result":
            results[data["id"]] = data
        elif kind == "done":
            done = data
        elif kind == "fatal":
            raise RuntimeError(data["message"])
    return compiled, results, done


def run_batch(n, code, jobs, timeout, cache):
    """Like `run`, but the whole battery goes through ONE Lean process per answer, so that
    Mathlib, the referee and the player's code are loaded and compiled once, not once per test.

    The price: no per-test time limit. The batch gets a generous total limit; a test that has no
    verdict when it ends (it was still running, or never started) and every `#expect_open`
    test (which passes by *not* being settled, so it needs the clock) is run on its own, by
    the same code as in the game, with its own limit."""
    lv = server.load_level(n)
    timeout = max(timeout, lv.get("timeout", 0))
    tests = lv["tests"]
    results = {}
    graded = {i: server.grade_answer(lv, t, code) for i, t in enumerate(tests) if "answer" in t} \
        if hasattr(server, "grade_answer") else {}
    missing = [g for g in graded.values() if isinstance(g, str)]
    if missing:
        return {"ok": False, "diagnostics": [], "problems": missing}, {}, None
    for i, res in graded.items():
        results[i] = res
    batch = [i for i, t in enumerate(tests) if i not in graded and t["kind"] != "expect_open"]
    alone = [i for i, t in enumerate(tests) if i not in graded and t["kind"] == "expect_open"]
    compiled = {"ok": True, "diagnostics": [], "problems": []}
    if batch:
        extra = [("gate", g, None) for g in lv["gates"]]
        extra += [("check", c["lean"], c["message"]) for c in lv.get("checks", [])]
        extra += [("test", tests[i]["src"], i) for i in batch]
        text, ranges = server.assemble(lv, code, extra)
        run = server.Run()
        run.dir.mkdir(parents=True, exist_ok=True)
        path, outpath = run.dir / "batch.lean", run.dir / "batch.json"
        path.write_text(text, encoding="utf-8")
        total = timeout * max(2, min(len(batch), 8))
        with open(outpath, "w", encoding="utf-8") as out:
            p = subprocess.Popen([server.LEAN_ENV["LEAN"], "--json", str(path)], cwd=server.WORK,
                                 env=server.LEAN_ENV, stdout=out, stderr=subprocess.STDOUT)
            try:
                p.wait(timeout=total)
            except subprocess.TimeoutExpired:
                p.kill()
                p.wait()
        msgs = []
        for line in outpath.read_text(encoding="utf-8", errors="replace").splitlines():
            try:
                msgs.append(json.loads(line))
            except ValueError:
                if line.strip():
                    msgs.append({"severity": "error", "data": line, "pos": None})
        server.shutil.rmtree(run.dir, ignore_errors=True)
        per_test, diags, problems = {}, [], []
        for m in msgs:
            kind, lo, info = server.locate(m, ranges)
            if kind == "test":
                per_test.setdefault(info, []).append(m)
                continue
            sev = m.get("severity", "error")
            if kind == "player":
                pos, end = m.get("pos") or {}, m.get("endPos") or m.get("pos") or {}
                diags.append({"severity": sev, "text": tidy(m["data"]),
                              "line": pos.get("line", lo) - lo + 1, "col": pos.get("column", 0),
                              "endLine": end.get("line", lo) - lo + 1, "endCol": end.get("column", 0)})
            elif sev == "error" and kind != "read":
                data = tidy(m["data"])
                problems.append(f"{info}\n\nLean says: {data}" if kind == "check" else data)
        player_errors = any(d["severity"] == "error" for d in diags)
        compiled = {"ok": not player_errors and not problems, "diagnostics": diags,
                    "problems": [] if player_errors else problems}
        if not compiled["ok"]:
            return compiled, {}, None
        for i in batch:
            if any(m.get("data", "")[:1] in server.ICONS or m.get("severity") == "error"
                   for m in per_test.get(i, [])):
                results[i] = server.interpret(per_test[i], ranges) | {"seconds": 0}
            else:
                alone.append(i)         # no verdict: it never ran, or the batch was cut off
    if alone:
        events = queue.Queue()
        threading.Thread(target=server.run_level, daemon=True,
                         args=(server.Run(), n, code, events, jobs, timeout, cache, set(alone))).start()
        while (ev := events.get()) is not None:
            kind, data = ev
            if kind == "compile":
                compiled = data
            elif kind == "result":
                results[data["id"]] = data
            elif kind == "fatal":
                raise RuntimeError(data["message"])
            elif kind == "done":
                break
        if not compiled["ok"]:
            return compiled, {}, None
    count = lambda st: sum(r["status"] == st for r in results.values())
    return compiled, results, {"total": len(tests), "passed": count("pass"), "failed": count("fail"),
                               "unknown": count("unknown"), "errors": count("error")}


def source_problems(n):
    """Problems with Player.lean that the metadata cannot show.

    * The lesson is the first comment, and ends at the first `-/`: a `/-- … -/` doc comment
      inside a code block of the lesson cuts it short, and the rest of the lesson then lands in
      the player's template. After the lesson and the imports, the file must open the namespace.
    * Every import must exist (a module name that is wrong in this Mathlib fails only at run time)."""
    out = []
    text = (ROOT / "LeanCraftGame" / server.level_dir(n) / "Player.lean").read_text(encoding="utf-8")
    _, rest = server.split_intro(text)
    body = [l for l in rest.splitlines() if l.strip() and not l.startswith("import ")]
    if not body or body[0].strip() != f"namespace {server.level_dir(n)}":
        out.append(f"after the lesson and the imports, Player.lean should open `namespace {server.level_dir(n)}` "
                   f"(a `-/` inside the lesson ends it early?), but it continues with {body[0][:60]!r}"
                   if body else "Player.lean has no code after the lesson")
    roots = [ROOT / ".lake" / "build" / "lib" / "lean"] + sorted(
        (ROOT / ".lake" / "packages").glob("*/.lake/build/lib/lean"))
    for m in re.findall(r"^import (\S+)", rest, re.M):
        rel = Path(*m.split(".")).with_suffix(".olean")
        if m.startswith("LeanCraftGame."):
            src = ROOT / Path(*m.split(".")).with_suffix(".lean")
            if not src.exists():
                out.append(f"import {m}: there is no such module")
        elif roots and not any((r / rel).exists() for r in roots):
            out.append(f"import {m}: there is no such module in this Mathlib")
    return out


def world_problems():
    """web/static/worlds.json (the map on the Home page): every world of the levels is listed once,
    its prerequisites are worlds of the game, the graph has no cycle, and the first world needs nothing."""
    out = []
    names = []
    for n in server.LEVELS:
        w = server.load_level(n)["world"]
        if w not in names:
            names.append(w)
    full = json.loads((ROOT / "web" / "static" / "worlds.json").read_text(encoding="utf-8"))
    data = full["worlds"]
    ids = {str(n) for n in server.LEVELS}
    for old, now in full.get("merged", {}).items():
        if old in ids:
            out.append(f"worlds.json: level {old} is listed as merged but still exists")
        if str(now) not in ids:
            out.append(f"worlds.json: level {old} was merged into {now}, which does not exist")
    out += [f"worlds.json: level {n} is listed as dropped but still exists" for n in full.get("dropped", []) if str(n) in ids]
    listed = [w["name"] for w in data]
    out += [f"worlds.json: world {n!r} of the levels is not listed" for n in names if n not in listed]
    out += [f"worlds.json: {n!r} has no level" for n in listed if n not in names]
    out += [f"worlds.json: {n!r} is listed twice" for n in set(listed) if listed.count(n) > 1]
    for w in data:
        out += [f"worlds.json: {w['name']!r} needs unknown world {m!r}" for m in w["needs"] if m not in listed]
        if not w.get("blurb"):
            out.append(f"worlds.json: {w['name']!r} has no blurb")
    state, needs = {}, {w["name"]: w["needs"] for w in data}
    def visit(n):
        if state.get(n) == 1:
            out.append(f"worlds.json: a cycle through {n!r}")
        if n in state or n not in needs:
            return
        state[n] = 1
        for m in needs[n]:
            visit(m)
        state[n] = 2
    for n in needs:
        visit(n)
    if names and needs.get(names[0]):
        out.append(f"worlds.json: the first world {names[0]!r} must not need anything")
    return out


def timed(fn, *args):
    t0 = time.time()
    return fn(*args), time.time() - t0


def main():
    ap = argparse.ArgumentParser(description=__doc__.split("\n")[0])
    ap.add_argument("levels", nargs="*", type=server.level_id,
                    help="level IDs to check, such as 1, 60 or T1 (default: all)")
    ap.add_argument("--jobs", type=int, default=8, help="Lean processes run in parallel")
    ap.add_argument("--timeout", type=int, default=60, help="seconds allowed per test")
    ap.add_argument("--static", action="store_true", help="only check the levels' metadata")
    ap.add_argument("--batch", action="store_true",
                    help="one Lean process per answer instead of one per test (much faster; --jobs then "
                         "counts answers run in parallel)")
    opts = ap.parse_args()
    problems = 0
    for n in opts.levels or server.LEVELS:
        lv = server.load_level(n)
        for p in server.validate_level(lv) + source_problems(n):
            print(f"!! {server.level_dir(n):<4}{p}")
            problems += 1
        if not (ROOT / "variants" / server.level_dir(n)).is_dir():
            print(f"!! {server.level_dir(n):<4}has no sample answers in variants/{server.level_dir(n)}")
            problems += 1
    for p in (world_problems() if not opts.levels else []):    # the map covers every level: skip it for a few
        print(f"!! {p}")
        problems += 1
    if opts.static:
        print("All level metadata is consistent." if not problems else f"{problems} problem(s).")
        sys.exit(1 if problems else 0)
    if problems:
        sys.exit(f"{problems} problem(s) with the level metadata: fix them first.")
    server.prepare_lean()
    cache = server.Cache()
    unexpected = 0
    for n in opts.levels or server.LEVELS:
        lv = server.load_level(n)
        names = [t["name"] for t in lv["tests"]]
        answers = [None] + sorted((ROOT / "variants" / server.level_dir(n)).glob("*.lean"))
        if opts.batch:
            with ThreadPoolExecutor(max_workers=opts.jobs) as pool:
                futures = [pool.submit(timed, run_batch, n, lv["template"] if f is None else f.read_text(),
                                       opts.jobs, opts.timeout, cache) for f in answers]
        for k, f in enumerate(answers):
            label = "(start)" if f is None else f.stem
            code = lv["template"] if f is None else f.read_text()
            if opts.batch:
                (compiled, results, done), secs = futures[k].result()
            else:
                t0 = time.time()
                compiled, results, done = run(n, code, opts.jobs, opts.timeout, cache)
                secs = time.time() - t0
            if not compiled["ok"]:
                why = (compiled["problems"] or [d["text"] for d in compiled["diagnostics"]])[0]
                line = "rejected: " + why.replace("\n", " ")[:80]
                cleared, failed = False, None
            else:
                marks = "".join(ICON[results[i]["status"]] for i in sorted(results))
                line = f"{marks}  {done['passed']}/{done['total']}"
                cleared, failed = done["passed"] == done["total"], done["failed"]
            timed_out = not compiled["ok"] and any("took more than" in x for x in compiled["problems"])
            if timed_out:
                ok = False          # a timeout says nothing about the answer: run it again on a quieter machine
            elif label.startswith(("correct", "fix")):
                ok = cleared
            elif label.startswith("bug"):
                ok = not cleared and (failed is None or failed > 0)
            elif label.startswith("other"):
                ok = not cleared and failed == 0
            else:
                ok = not cleared
            print(f"{'  ' if ok else '!!'} {server.level_dir(n):<4}{label:22s}{line}  ({secs:.0f} s)", flush=True)
            if not ok:
                unexpected += 1
                for i in sorted(results):
                    if results[i]["status"] != "pass":
                        print(f"        {ICON[results[i]['status']]} {names[i]}")
    print("All answers behave as expected." if not unexpected else f"{unexpected} unexpected result(s).")
    sys.exit(1 if unexpected else 0)


if __name__ == "__main__":
    main()
