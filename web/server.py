#!/usr/bin/env python3
"""Lean Craft Game in the browser: a local web server that runs the referee on the player's code.

    python3 web/server.py                    serve the game on http://localhost:8000
    python3 web/server.py --run 1 FILE       run level 1 on FILE and print the report

Only the Python standard library is needed. Each test in LeanCraftGame/L<n>/Tests.lean
runs as its own Lean process, with the player's code pasted in, so tests run in
parallel and their verdicts stream to the browser as they arrive.

Run from a checkout, the server uses `lake` to build the referee and find Lean. The
desktop app (app/launcher.py) instead sets LEANCRAFT_ROOT (the game files),
LEANCRAFT_WORK (a writable folder), LEAN_ENV and SETUP itself.
"""
import argparse
import hashlib
import json
import os
import queue
import re
import shutil
import subprocess
import sys
import threading
import time
import uuid
import webbrowser
from http.server import BaseHTTPRequestHandler, ThreadingHTTPServer
from pathlib import Path

ROOT = Path(os.environ.get("LEANCRAFT_ROOT") or Path(__file__).resolve().parent.parent)
STATIC = (ROOT / "web" / "static").resolve()   # resolved: f.resolve() below must compare equal (macOS /var -> /private/var)
WORK = Path(os.environ.get("LEANCRAFT_WORK") or ROOT / ".lake" / "leancraftgame-web")
RUNS = WORK / "runs"
CACHE_FILE = WORK / "cache.json"
# Levels in the order they are played. Original levels keep their numeric IDs so saved games
# stay compatible; later worlds may use prefixed IDs such as T1. The ID is the directory name,
# the URL segment and the player's stable storage key. A world is a run of consecutive levels.
def level_id(text):
    """Parse an API/CLI level ID without turning the existing numeric IDs into strings."""
    text = str(text)
    if re.fullmatch(r"[1-9]\d*", text):
        return int(text)
    if re.fullmatch(r"[A-Z]+[1-9]\d*", text):
        return text
    raise ValueError(f"invalid level ID: {text!r}")


def level_dir(n):
    return f"L{n}" if isinstance(n, int) else n


LEVELS = ([n for n in sorted(int(d.name[1:]) for d in (ROOT / "LeanCraftGame").glob("L[0-9]*")
                           if d.is_dir() and d.name[1:].isdigit())] +
          sorted((d.name for d in (ROOT / "LeanCraftGame").iterdir()
                  if d.is_dir() and re.fullmatch(r"(?!L\d+$)[A-Z]+[1-9]\d*", d.name)),
                 key=lambda s: (re.match(r"[A-Z]+", s).group(), int(re.search(r"\d+", s).group()))))
LEAN_ENV = {}       # environment for running Lean (LEAN, LEAN_PATH, …), see prepare_lean()
# The app's first-launch setup (an object with status() and retry()), or None when the
# server runs from a checkout and Lean is ready from the start.
SETUP = None
# Hosted mode (`--remote`): the server is public and Lean runs on another machine, see DEPLOY.md.
REMOTE = None       # the ssh command that starts deploy/leancraft-run on that machine, as a list
LEAN_ARGV = None    # a function path -> the command that checks that file (deploy/leancraft-run: sandboxed Lean)
LEAN_SLOTS = None   # at most this many Lean processes at once, over all players (a Semaphore)
MAX_CODE = 100_000  # characters of player code accepted per run, hosted mode
UTF8 = {"encoding": "utf-8", "errors": "replace"}

# What the Welcome page says when the code goes to the hosting server (see Intro.md)
LOCAL_NOTE = re.compile(r"The \*\*Report a problem\*\* button only\s+opens a prefilled GitHub page, which you choose whether to send\.")
HOSTED_NOTE = ("When you run the tests, your code is sent to this website's server, which checks it with Lean: "
               "do not put anything private in it. It is not stored. "
               "The **Report a problem** button at the top only opens a prefilled page on GitHub, "
               "which you send yourself.")

ICONS = {"✅": "pass", "❌": "fail", "❓": "unknown"}


# ---------------------------------------------------------------- levels

def split_intro(player):
    """Split Player.lean into its opening comment (shown as the level text) and the rest."""
    m = re.match(r"\s*/-(?![-!])(.*?)-/[ \t]*\n?", player, re.S)
    if not m:
        return "", player
    return m.group(1).strip("\n"), player[m.end():].lstrip("\n")


def split_tests(src):
    """Cut Tests.lean into commands: a command starts at column 0, indented lines continue it."""
    src = re.sub(r"/-.*?-/", "", src, flags=re.S)
    cmds = []
    for line in src.splitlines():
        if not line.strip() or re.match(r"\s*--", line):
            continue
        if line[0].isspace() and cmds:
            cmds[-1] += "\n" + line
        else:
            cmds.append(line)
    out = {"imports": [], "preamble": [], "gates": [], "tests": []}
    for c in cmds:
        if c.startswith("import "):
            if not re.match(r"import LeanCraftGame\.(?:L\d+|[A-Z]+\d+)\.Player\s*$", c):
                out["imports"].append(c)
        elif c.startswith("#no_sorry"):
            out["gates"].append(c)
        elif c.startswith(("#level_start", "#level_report")):
            pass
        elif c.startswith("#expect_"):
            m = re.match(r'#(expect_\w+)\s+"((?:[^"\\]|\\.)*)"', c)
            out["tests"].append({"kind": m.group(1), "name": json.loads('"' + m.group(2) + '"'), "src": c})
        else:
            out["preamble"].append(c)
    return out


def strip_namespace(code, ns):
    """The player's code without the `namespace <ns>` … `end <ns>` lines around it.

    Player.lean files keep these lines so that they compile as modules, but the player never
    sees them: the template shown in the editor is the inside, and `assemble` puts them back."""
    lines = code.strip("\n").split("\n")
    if lines and lines[0].strip() == f"namespace {ns}":
        lines = lines[1:]
    if lines and lines[-1].strip() == f"end {ns}":
        lines = lines[:-1]
    return "\n".join(lines).strip("\n") + "\n"


def has_namespace(code, ns):
    """Does the code open the level's namespace itself (a draft saved before the lines were hidden)?"""
    return re.search(rf"^\s*namespace\s+{re.escape(ns)}\s*$", code, re.M) is not None


def load_level(n):
    n = level_id(n)
    d = ROOT / "LeanCraftGame" / level_dir(n)
    meta = json.loads((d / "level.json").read_text(encoding="utf-8"))
    intro, template = split_intro((d / "Player.lean").read_text(encoding="utf-8"))
    ns = level_dir(n)
    return {**meta, "id": n, "num": LEVELS.index(n) + 1, "intro": intro, "namespace": ns,
            "template": strip_namespace(template, ns),
            **split_tests((d / "Tests.lean").read_text(encoding="utf-8"))}


# What the browser needs to know about a level, besides its tests. `predict`, `public` and
# `hintsAfter` drive the predictions, the hidden tests and the hint gates (see
# validate_level and web/static/app.js).
PUBLIC_KEYS = ("id", "num", "world", "title", "skill", "intro", "template", "hints",
               "predict", "public", "hintsAfter", "namespace", "exercises")


def public_level(lv):
    return {k: lv[k] for k in PUBLIC_KEYS if k in lv} | {
        "tests": [{"id": i, "name": t["name"], "kind": t["kind"]} for i, t in enumerate(lv["tests"])]}


def validate_level(lv):
    """Problems with a level's metadata (level.json against Tests.lean), as strings.

    * `predict`: [{"test": name, "statement": text}], tests the player must predict before
      the first run. They must be true/false or model tests, not open ones.
    * `public`: "all", or a list of test names shown from the start. Every other test is
      hidden until it fails, or until the level is cleared.
    * `hintsAfter`: failed runs before the first hint unlocks (default 2).
    * hints: {"match", "hint", "steps"?}. The steps come first, one more after each
      failed run, and the `hint` itself last."""
    names = {t["name"]: t["kind"] for t in lv["tests"]}
    out = []
    for p in lv.get("predict", []):
        if set(p) != {"test", "statement"}:
            out.append(f"predict entry {p} needs exactly the keys `test` and `statement`")
        elif p["test"] not in names:
            out.append(f"predict: no test is called {p['test']!r}")
        elif names[p["test"]] not in ("expect_true", "expect_false", "expect_model", "expect_not_model"):
            out.append(f"predict: {p['test']!r} is an {names[p['test']]} test, which cannot be predicted")
    public = lv.get("public", [])
    if public != "all":
        if not isinstance(public, list):
            out.append('public must be "all" or a list of test names')
        else:
            out += [f"public: no test is called {n!r}" for n in public if n not in names]
    exercise_types = {"construct", "repair", "classify", "refute", "referee", "connect"}
    for i, ex in enumerate(lv.get("exercises", []), 1):
        missing = {"title", "type", "objective", "success"} - set(ex)
        if missing:
            out.append(f"exercise {i} is missing {', '.join(sorted(missing))}")
            continue
        if ex["type"] not in exercise_types:
            out.append(f"exercise {i}: unknown type {ex['type']!r}")
        if not isinstance(ex["success"], list) or not ex["success"]:
            out.append(f"exercise {i}: success must be a nonempty list of test names")
        else:
            out += [f"exercise {i}: no test is called {name!r}"
                    for name in ex["success"] if name not in names]
    if not isinstance(lv.get("hintsAfter", 0), int) or lv.get("hintsAfter", 0) < 0:
        out.append("hintsAfter must be a natural number")
    for h in lv.get("hints", []):
        if "hint" not in h or "match" not in h:
            out.append(f"hint {h} needs `match` and `hint`")
        if not isinstance(h.get("steps", []), list):
            out.append(f"hint {h.get('match')!r}: steps must be a list")
    return out


def assemble(lv, code, extra):
    """Build a Lean file from segments; return its text and the line range of each segment.

    The player's `import` lines move to the head of the file (Lean wants them first);
    they are blanked in place so that line numbers in the player's code stay the same.
    The level's namespace wraps the player's code in segments of their own, unless the
    code already opens it (an old draft that still has the lines)."""
    lines = code.rstrip("\n").split("\n")
    imports = [l.strip() for l in lines if re.match(r"import\s", l)]
    code = "\n".join("" if re.match(r"import\s", l) else l for l in lines)
    ns = lv["namespace"]
    wrap = not has_namespace(code, ns)
    segs = [("head", "\n".join(["import LeanCraftGame.Referee"] + lv["imports"] + imports), None)]
    segs += [("namespace", f"namespace {ns}", None)] if wrap else []
    segs += [("player", code, None)]
    segs += [("namespace", f"end {ns}", None)] if wrap else []
    segs += [("preamble", "\n".join(lv["preamble"]), None)] + extra
    lines, ranges, cur = [], [], 1
    for kind, text, info in segs:
        n = text.count("\n") + 1
        lines.append(text)
        ranges.append((kind, cur, cur + n - 1, info))
        cur += n
    return "\n".join(lines) + "\n", ranges


def locate(msg, ranges):
    line = (msg.get("pos") or {}).get("line", 0)
    for kind, lo, hi, info in ranges:
        if lo <= line <= hi:
            return kind, lo, info
    return "unknown", 1, None


# ---------------------------------------------------------------- running Lean

class Run:
    """One submission. Cancelling it kills every Lean process it started and ends the
    run; stopping the tests (after a failure) kills them too, but the run still reports."""

    def __init__(self):
        self.id = uuid.uuid4().hex[:12]
        self.dir = RUNS / self.id
        self.cancelled = False
        self.stopped = False
        self.procs = set()
        self.killed = set()
        self.lock = threading.Lock()

    def _kill_all(self):
        for p in self.procs:
            self.killed.add(p)
            try:
                p.kill()
            except OSError:
                pass

    def cancel(self):
        with self.lock:
            self.cancelled = True
            self._kill_all()

    def stop_tests(self):
        with self.lock:
            self.stopped = True
            self._kill_all()

    def lean(self, name, text, timeout):
        """Run `lean --json` on `text`. Returns the messages, or None on timeout or cancel."""
        path = self.dir / f"{name}.lean"
        path.write_text(text, encoding="utf-8")
        if LEAN_SLOTS is not None:                  # hosted: wait for a free slot, unless cancelled meanwhile
            while not LEAN_SLOTS.acquire(timeout=0.5):
                if self.cancelled or self.stopped:
                    return None
        try:
            return self._lean(path, text, timeout)
        finally:
            if LEAN_SLOTS is not None:
                LEAN_SLOTS.release()

    def _lean(self, path, text, timeout):
        with self.lock:
            if self.cancelled or self.stopped:
                return None
            if REMOTE:
                p = subprocess.Popen(REMOTE, stdin=subprocess.PIPE, stdout=subprocess.PIPE,
                                     stderr=subprocess.STDOUT)
            elif LEAN_ARGV:
                p = subprocess.Popen(LEAN_ARGV(path), cwd=ROOT, stdout=subprocess.PIPE, stderr=subprocess.STDOUT,
                                     start_new_session=True)
            else:
                p = subprocess.Popen([LEAN_ENV["LEAN"], "--json", str(path)], cwd=WORK, env=LEAN_ENV,
                                     stdout=subprocess.PIPE, stderr=subprocess.STDOUT,
                                     creationflags=getattr(subprocess, "CREATE_NO_WINDOW", 0))
            self.procs.add(p)
        timed_out = []

        def expire():
            timed_out.append(True)
            p.kill()

        timer = threading.Timer(timeout, expire)
        timer.start()
        try:
            if REMOTE:
                # leancraft-run reads "<bytes>\n<source>" and then watches stdin: when this ssh
                # dies (cancel, timeout) it sees the end of stdin and kills Lean on the far side.
                # So stdin stays open until the output is complete.
                data = text.encode("utf-8")
                try:
                    p.stdin.write(str(len(data)).encode() + b"\n" + data)
                    p.stdin.flush()
                except OSError:
                    pass
            out = p.stdout.read()
            p.wait()
        finally:
            timer.cancel()
            if p.stdin:
                try:
                    p.stdin.close()
                except OSError:
                    pass
            p.stdout.close()
            with self.lock:
                self.procs.discard(p)
        if timed_out:
            return None
        if self.cancelled or p in self.killed:
            return None
        msgs = []
        out = out.decode("utf-8", "replace")
        for line in out.splitlines():
            try:
                msgs.append(json.loads(line))
            except ValueError:
                if line.strip():
                    msgs.append({"severity": "error", "data": line, "pos": None})
        return msgs


class Cache:
    """Verdicts keyed by the exact Lean file and the referee version, kept on disk."""

    def __init__(self):
        self.lock = threading.Lock()
        try:
            self.data = json.loads(CACHE_FILE.read_text(encoding="utf-8"))
        except (OSError, ValueError):
            self.data = {}

    @staticmethod
    def key(text):
        h = hashlib.sha256()
        for f in ("lean-toolchain", "lake-manifest.json", "LeanCraftGame/Referee.lean"):
            h.update((ROOT / f).read_bytes())
        h.update(text.encode())
        return h.hexdigest()

    def get(self, key):
        with self.lock:
            return self.data.get(key)

    def put(self, key, value):
        with self.lock:
            self.data[key] = value
            WORK.mkdir(parents=True, exist_ok=True)
            tmp = CACHE_FILE.with_name(f"cache.{os.getpid()}.tmp")      # several servers may share the file:
            tmp.write_text(json.dumps(self.data), encoding="utf-8")     # replace it whole, never half-written
            tmp.replace(CACHE_FILE)


def compile_check(run, lv, code, timeout):
    """Elaborate the player's code with the level's gates and signature checks."""
    extra = [("gate", g, None) for g in lv["gates"]]
    extra += [("check", c["lean"], c["message"]) for c in lv.get("checks", [])]
    text, ranges = assemble(lv, code, extra)
    msgs = run.lean("check", text, timeout)
    if msgs is None:
        return None
    diags, problems = [], []
    for m in msgs:
        kind, lo, info = locate(m, ranges)
        sev = m.get("severity", "error")
        if kind == "player":
            pos, end = m.get("pos") or {}, m.get("endPos") or m.get("pos") or {}
            diags.append({"severity": sev, "text": m["data"],
                          "line": pos.get("line", lo) - lo + 1, "col": pos.get("column", 0),
                          "endLine": end.get("line", lo) - lo + 1, "endCol": end.get("column", 0)})
        elif sev == "error":
            problems.append(f"{info}\n\nLean says: {m['data']}" if kind == "check" else
                            m["data"] if kind == "gate" else
                            f"Your imports could not be loaded:\n{m['data']}" if kind == "head" else
                            f"The level could not be set up with your code:\n{m['data']}")
    player_errors = any(d["severity"] == "error" for d in diags)
    return {"ok": not player_errors and not problems, "diagnostics": diags,
            "problems": [] if player_errors else problems}


def interpret(msgs, ranges):
    """Turn the messages of one test file into a verdict."""
    errors = []
    for m in msgs:
        kind, _, _ = locate(m, ranges)
        data = m.get("data", "")
        if kind == "test" and data[:1] in ICONS:
            first, _, rest = data.partition("\n")
            return {"status": ICONS[data[0]], "detail": "\n".join(l.strip() for l in rest.splitlines())}
        if m.get("severity") == "error" and kind != "player":
            errors.append(data)
    return {"status": "error", "detail": "\n".join(errors) or "The referee produced no verdict."}


def run_level(run, n, code, events, jobs, timeout, cache, only=None, stop_on_fail=False):
    """Check and test the player's code, putting (event, data) pairs on `events`.

    `only` restricts the run to these test ids. With `stop_on_fail`, the first test that
    fails (❌, or ⚠ when it cannot even be stated) stops the others; they are reported
    with a `skipped` event."""
    try:
        lv = load_level(n)
        run.dir.mkdir(parents=True, exist_ok=True)
        chosen = [i for i in range(len(lv["tests"])) if only is None or i in only]
        events.put(("tests", [{"id": i, "name": lv["tests"][i]["name"], "kind": lv["tests"][i]["kind"]}
                              for i in chosen]))
        check = compile_check(run, lv, code, timeout)
        if check is None:
            events.put(("compile", {"ok": False, "diagnostics": [],
                                    "problems": [f"Compiling your code took more than {timeout} s."]}))
            return
        events.put(("compile", check))
        if not check["ok"]:
            return

        results = {}
        slots = threading.Semaphore(jobs)

        def one(i, t):
            text, ranges = assemble(lv, code, [("test", t["src"], None)])
            key = Cache.key(text)
            hit = cache.get(key)
            if hit:
                res = hit | {"cached": True}
            else:
                with slots:
                    if run.cancelled:
                        return
                    if run.stopped:
                        events.put(("skipped", {"id": i}))
                        return
                    events.put(("start", {"id": i}))
                    t0 = time.time()
                    msgs = run.lean(f"T{i}", text, timeout)
                    secs = round(time.time() - t0, 1)
                if run.cancelled:
                    return
                if msgs is None and run.stopped:
                    events.put(("skipped", {"id": i}))
                    return
                if msgs is None and t["kind"] == "expect_open":
                    # an open statement should not be settled, and the referee did not settle it
                    res = {"status": "pass", "seconds": secs,
                           "detail": f"(the referee could not settle it within {timeout} s, as expected)"}
                elif msgs is None:
                    res = {"status": "unknown", "seconds": secs,
                           "detail": f"The referee ran out of time ({timeout} s)."}
                else:
                    res = interpret(msgs, ranges) | {"seconds": secs}
                    if res["status"] != "error":
                        cache.put(key, res)
            results[i] = res
            events.put(("result", {"id": i, **res}))
            if stop_on_fail and res["status"] in ("fail", "error"):
                run.stop_tests()

        threads = [threading.Thread(target=one, args=(i, lv["tests"][i]), daemon=True) for i in chosen]
        for th in threads:
            th.start()
        for th in threads:
            th.join()
        if run.cancelled:
            return
        count = lambda s: sum(r["status"] == s for r in results.values())
        events.put(("done", {"total": len(chosen), "passed": count("pass"), "failed": count("fail"),
                             "unknown": count("unknown"), "errors": count("error"),
                             "stopped": run.stopped}))
    except Exception as e:  # report instead of leaving the browser waiting
        events.put(("fatal", {"message": f"{type(e).__name__}: {e}"}))
    finally:
        events.put(None)
        shutil.rmtree(run.dir, ignore_errors=True)


# ---------------------------------------------------------------- HTTP

class Handler(BaseHTTPRequestHandler):
    current = {}                # client -> the Run in progress; a new submission of that client cancels it
    active = {}                 # IP address -> runs in progress (hosted mode limits them)
    current_lock = threading.Lock()
    opts = None
    cache = None

    def log_message(self, fmt, *args):
        pass

    def ip(self):
        """The player's address: behind the reverse proxy (--proxy), the one it reports."""
        if getattr(self.opts, "proxy", False):
            fwd = self.headers.get("X-Real-IP") or self.headers.get("X-Forwarded-For", "")
            if fwd:
                return fwd.split(",")[-1].strip()
        return self.client_address[0]

    def send(self, status, body, ctype="application/json; charset=utf-8"):
        if not isinstance(body, bytes):
            body = json.dumps(body).encode()
        self.send_response(status)
        self.send_header("Content-Type", ctype)
        self.send_header("Content-Length", str(len(body)))
        self.send_header("Cache-Control", "no-store")
        self.end_headers()
        self.wfile.write(body)

    def do_GET(self):
        path = self.path.split("?")[0]
        if path == "/api/setup":
            return self.send(200, SETUP.status() if SETUP else {"ready": True, "app": False})
        if path == "/config.js" and REMOTE:             # hosted: counted as the online version
            return self.send(200, ('window.LEANCRAFT = { online: false, hosted: true, goatcounter: "%s" };\n'
                                   % getattr(self.opts, "goatcounter", "mmasdeu")).encode(), "text/javascript; charset=utf-8")
        if path == "/api/intro":
            text = (ROOT / "LeanCraftGame" / "Intro.md").read_text(encoding="utf-8")
            if REMOTE:
                text = LOCAL_NOTE.sub(HOSTED_NOTE, text)
            return self.send(200, {"markdown": text})
        if path == "/api/levels":
            out = []
            for n in LEVELS:
                lv = load_level(n)
                out.append({k: lv[k] for k in ("id", "num", "world", "title", "skill")})
            return self.send(200, out)
        m = re.fullmatch(r"/api/levels/([A-Z]*\d+)", path)
        if m and level_id(m.group(1)) in LEVELS:
            return self.send(200, public_level(load_level(m.group(1))))
        name = "index.html" if path == "/" else path.lstrip("/")
        f = (STATIC / name).resolve()
        if STATIC in f.parents and f.is_file():
            types = {".html": "text/html", ".js": "text/javascript", ".css": "text/css", ".svg": "image/svg+xml",
                     ".woff": "font/woff", ".woff2": "font/woff2", ".md": "text/plain"}
            ctype = types.get(f.suffix, "application/octet-stream")
            if ctype.startswith("text/"):
                ctype += "; charset=utf-8"
            return self.send(200, f.read_bytes(), ctype)
        self.send(404, {"error": "not found"})

    def do_POST(self):
        if self.path == "/api/setup/retry" and SETUP:
            SETUP.retry()
            return self.send(200, {"ok": True})
        if self.path == "/api/quit" and SETUP:          # only the app can be quit from the page
            self.send(200, {"ok": True})
            threading.Thread(target=self.server.shutdown, daemon=True).start()
            return
        m = re.fullmatch(r"/api/levels/([A-Z]*\d+)/run", self.path)
        if not m or level_id(m.group(1)) not in LEVELS:
            return self.send(404, {"error": "not found"})
        if SETUP and not SETUP.status()["ready"]:
            return self.send(503, {"error": "Lean and Mathlib are still being set up."})
        size = int(self.headers.get("Content-Length", 0))
        if size > 4 * MAX_CODE:
            return self.send(413, {"error": "That is too much code."})
        try:
            body = json.loads(self.rfile.read(size) or b"{}")
        except ValueError:
            return self.send(400, {"error": "bad request"})
        if REMOTE and len(body.get("code", "")) > MAX_CODE:
            return self.send(413, {"error": "That is too much code."})
        ip, client = self.ip(), str(body.get("client") or self.client_address[0])[:64]
        run, events = Run(), queue.Queue()
        with Handler.current_lock:
            old = Handler.current.get(client)
            if old:
                old.cancel()
            if REMOTE and Handler.active.get(ip, 0) - bool(old) >= getattr(self.opts, "per_ip", 3):
                return self.send(429, {"error": "Too many checks at once from your address: wait a moment."})
            Handler.current[client] = run
            Handler.active[ip] = Handler.active.get(ip, 0) + (0 if old else 1)
        threading.Thread(target=run_level, daemon=True,
                         args=(run, level_id(m.group(1)), body.get("code", ""), events,
                               self.opts.jobs, self.opts.timeout, self.cache,
                               body.get("tests"), bool(body.get("stopOnFail")))).start()
        self.send_response(200)
        self.send_header("Content-Type", "text/event-stream; charset=utf-8")
        self.send_header("Cache-Control", "no-store")
        self.end_headers()
        try:
            while True:
                try:
                    ev = events.get(timeout=1)
                except queue.Empty:
                    self.wfile.write(b": ping\n\n")   # also notices a closed tab
                    self.wfile.flush()
                    continue
                if ev is None:
                    break
                self.wfile.write(f"event: {ev[0]}\ndata: {json.dumps(ev[1])}\n\n".encode())
                self.wfile.flush()
        except (BrokenPipeError, ConnectionResetError):
            run.cancel()
        finally:
            with Handler.current_lock:
                if Handler.current.get(client) is run:
                    del Handler.current[client]
                    Handler.active[ip] = max(0, Handler.active.get(ip, 1) - 1)


# ---------------------------------------------------------------- main

def prepare_lean():
    """From a checkout: build the referee with lake and ask lake for Lean's environment."""
    print("Building the referee (lake build LeanCraftGame.Referee)…", flush=True)
    r = subprocess.run(["lake", "build", "LeanCraftGame.Referee"], cwd=ROOT, capture_output=True, **UTF8)
    if r.returncode != 0:
        sys.exit(f"`lake build LeanCraftGame.Referee` failed:\n{r.stdout}{r.stderr}")
    # Ask lake once for LEAN, LEAN_PATH, …: running `lake env` for every test would be
    # slower, and parallel calls can contend for lake's lock.
    r = subprocess.run(["lake", "env"], cwd=ROOT, capture_output=True, check=True, **UTF8)
    LEAN_ENV.update(os.environ)
    LEAN_ENV.update(l.split("=", 1) for l in r.stdout.splitlines() if re.match(r"(LEAN|LAKE|ELAN)\w*=", l))


def setup_remote(opts):
    """Hosted mode: build the ssh command, and refuse to start if B has other game files than A."""
    global REMOTE, LEAN_SLOTS
    base = ["ssh", "-T", "-o", "BatchMode=yes", "-o", "ConnectTimeout=10",
            "-o", "ServerAliveInterval=15", "-o", "ControlMaster=auto",
            "-o", f"ControlPath={WORK}/ssh-%C", "-o", "ControlPersist=10m"]
    for o in opts.ssh_opt:
        base += o.split(None, 1)
    # the last word says what to do; a forced command in B's authorized_keys receives it
    # in SSH_ORIGINAL_COMMAND, and otherwise it follows --remote-cmd
    prefix = opts.remote_cmd + " " if opts.remote_cmd else ""
    REMOTE = base + [opts.remote, prefix + "run"]
    LEAN_SLOTS = threading.Semaphore(opts.max_lean)
    h = hashlib.sha256()
    for f in ("lean-toolchain", "lake-manifest.json", "LeanCraftGame/Referee.lean"):
        h.update((ROOT / f).read_bytes())
    try:
        r = subprocess.run(base + [opts.remote, prefix + "fingerprint"], capture_output=True, text=True, timeout=60)
    except subprocess.TimeoutExpired:
        sys.exit(f"Could not reach {opts.remote} over ssh (timeout).")
    if r.returncode != 0:
        sys.exit(f"Could not run leancraft-run on {opts.remote}:\n{r.stdout}{r.stderr}")
    if r.stdout.strip() != h.hexdigest():
        sys.exit(f"{opts.remote} has other game files (lean-toolchain, lake-manifest.json or Referee.lean) "
                 "than this machine: run deploy/sync.sh.")
    print(f"Lean checks run on {opts.remote} (up to {opts.max_lean} at once).", flush=True)


def clean_old_runs():
    # Each run deletes its own folder when it ends; only clear leftovers from crashed
    # servers here, so that several servers (or --run) can work side by side.
    for d in RUNS.glob("*"):
        if time.time() - d.stat().st_mtime > 3600:
            shutil.rmtree(d, ignore_errors=True)


def serve(port, jobs, timeout, open_browser=False, host="127.0.0.1", **opts):
    """Serve the game on localhost (or `host`) until Ctrl+C or, in the app, the Quit button."""
    WORK.mkdir(parents=True, exist_ok=True)
    clean_old_runs()
    Handler.opts = argparse.Namespace(**({"jobs": jobs, "timeout": timeout, "proxy": False, "per_ip": 3,
                                          "goatcounter": "mmasdeu"} | opts))
    Handler.cache = Cache()
    server = ThreadingHTTPServer((host, port), Handler)
    server.daemon_threads = True
    url = f"http://localhost:{port}/"
    print(f"Lean Craft Game is running at {url if host == '127.0.0.1' else f'http://{host}:{port}/'}"
          "  (Ctrl+C to stop)", flush=True)
    if open_browser:
        webbrowser.open(url)
    try:
        server.serve_forever()
    except KeyboardInterrupt:
        pass
    finally:
        server.server_close()
        for run in list(Handler.current.values()):
            run.cancel()


def cli_run(opts):
    """Run one level on a file and print the report."""
    code = Path(opts.run[1]).read_text(encoding="utf-8")
    n = level_id(opts.run[0])
    events, lv = queue.Queue(), load_level(n)
    threading.Thread(target=run_level, daemon=True,
                     args=(Run(), n, code, events, opts.jobs, opts.timeout, Cache())).start()
    names = [t["name"] for t in lv["tests"]]
    icon = {"pass": "✅", "fail": "❌", "unknown": "❓", "error": "⚠️"}
    while (ev := events.get()) is not None:
        kind, data = ev
        if kind == "compile":
            for d in data["diagnostics"]:
                print(f"{d['severity']} at line {d['line']}:{d['col']}: {d['text']}")
            for p in data["problems"]:
                print(p)
        elif kind == "result":
            extra = "cached" if data.get("cached") else f"{data['seconds']} s"
            print(f"{icon[data['status']]} {names[data['id']]}   [{extra}]")
            if data["detail"]:
                print("   " + data["detail"].replace("\n", "\n   "))
        elif kind == "done":
            print(f"Score: {data['passed']}/{data['total']} passed · {data['failed']} failed · "
                  f"{data['unknown']} unsettled · {data['errors']} errors")
        elif kind == "fatal":
            print("Error:", data["message"])


def main():
    ap = argparse.ArgumentParser(description="Lean Craft Game web server")
    ap.add_argument("--port", type=int, default=8000)
    ap.add_argument("--jobs", type=int, default=os.cpu_count() or 4, help="Lean processes run in parallel")
    ap.add_argument("--timeout", type=int, default=60, help="seconds allowed per test")
    ap.add_argument("--open", action="store_true", help="open the game in a web browser")
    ap.add_argument("--run", nargs=2, metavar=("LEVEL", "FILE"), help="run a level on a file and exit")
    host = ap.add_argument_group("hosting the game for the public, with Lean on another machine (DEPLOY.md)")
    host.add_argument("--remote", metavar="USER@HOST", help="check code on this machine over ssh "
                      "(it runs deploy/leancraft-run); this machine needs no Lean")
    host.add_argument("--remote-cmd", default="", help="the command ssh runs on that machine "
                      "(only if B's key has no forced command, see DEPLOY.md)")
    host.add_argument("--ssh-opt", action="append", default=[], metavar="OPT", help="an extra ssh option, "
                      "like -i or -o Name=value (repeatable)")
    host.add_argument("--host", default="127.0.0.1", help="address to listen on (default: this machine only)")
    host.add_argument("--max-lean", type=int, default=4, help="Lean processes at once on the remote machine, over all players")
    host.add_argument("--per-ip", type=int, default=3, help="checks running at once per player address")
    host.add_argument("--proxy", action="store_true", help="a reverse proxy in front: take addresses from X-Real-IP")
    host.add_argument("--goatcounter", default="mmasdeu", help="GoatCounter site code (empty: no counting)")
    opts = ap.parse_args()
    if hasattr(sys.stdout, "reconfigure"):
        sys.stdout.reconfigure(encoding="utf-8")       # ✅ and ❌ on a Windows console
    WORK.mkdir(parents=True, exist_ok=True)
    clean_old_runs()
    extra = {}
    if opts.remote:
        if opts.run:
            sys.exit("--run needs Lean on this machine; leave out --remote")
        setup_remote(opts)
        extra = dict(proxy=opts.proxy, per_ip=opts.per_ip, goatcounter=opts.goatcounter)
    else:
        if shutil.which("lake") is None:
            sys.exit("`lake` was not found on your PATH. See INSTALL.md.")
        prepare_lean()
    if opts.run:
        return cli_run(opts)
    try:
        serve(opts.port, opts.jobs, opts.timeout, opts.open, opts.host, **extra)
    except OSError as e:
        sys.exit(f"Could not listen on port {opts.port} ({e.strerror}). Try --port 8001.")


if __name__ == "__main__":
    main()
