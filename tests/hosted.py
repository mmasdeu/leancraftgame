#!/usr/bin/env python3
"""The hosted mode end to end on this machine: web/server.py --remote, with a stand-in for ssh
that runs deploy/leancraft-run locally (so: the game, the sandbox, the cancel and the limits).

    python3 tests/hosted.py [LEVEL]        (default level 9)

Needs Lean, bubblewrap and `lake build LeanCraftGame` done in this checkout."""
import json
import os
import subprocess
import sys
import tempfile
import time
import urllib.error
import urllib.request
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
LEVEL = sys.argv[1] if len(sys.argv) > 1 else "9"           # 9, or a prefixed id such as T1
FOLDER = f"L{LEVEL}" if LEVEL.isdigit() else LEVEL
PORT = 8791


def post(body, read=True):
    req = urllib.request.Request(f"http://127.0.0.1:{PORT}/api/levels/{LEVEL}/run", json.dumps(body).encode(),
                                 {"Content-Type": "application/json"})
    return urllib.request.urlopen(req, timeout=300)


def events(resp):
    out, name = [], None
    for line in resp.read().decode().splitlines():
        if line.startswith("event: "):
            name = line[7:]
        elif line.startswith("data: ") and name:
            out.append((name, json.loads(line[6:])))
    return out


def main():
    ok = True

    def check(cond, what):
        nonlocal ok
        print(("ok    " if cond else "FAIL  ") + what)
        ok &= bool(cond)

    with tempfile.TemporaryDirectory() as tmp:
        fake = Path(tmp) / "ssh"
        fake.write_text(f'#!/bin/bash\nfor a; do last=$a; done\n'
                        f'export SSH_ORIGINAL_COMMAND=$last LEANCRAFT_DIR={ROOT}\n'
                        f'exec {ROOT}/deploy/leancraft-run\n')
        fake.chmod(0o755)
        env = {**os.environ, "PATH": f"{tmp}:{os.environ['PATH']}", "LEANCRAFT_WORK": str(Path(tmp) / "work")}
        srv = subprocess.Popen([sys.executable, str(ROOT / "web" / "server.py"), "--remote", "lcg@fake",
                                "--port", str(PORT), "--max-lean", "3", "--per-ip", "2"], env=env,
                               stdout=subprocess.PIPE, stderr=subprocess.STDOUT, text=True)
        try:
            for _ in range(60):
                time.sleep(0.5)
                try:
                    urllib.request.urlopen(f"http://127.0.0.1:{PORT}/api/setup", timeout=2)
                    break
                except OSError:
                    if srv.poll() is not None:
                        sys.exit("server stopped:\n" + srv.stdout.read())
            cfg = urllib.request.urlopen(f"http://127.0.0.1:{PORT}/config.js").read().decode()
            check("hosted: true" in cfg, "config.js says hosted")
            code = (ROOT / "variants" / FOLDER / "correct.lean").read_text()
            ev = events(post({"code": code + f"\n-- {time.time()}", "client": "a"}))
            done = dict(ev).get("done", {})
            check(done.get("failed") == 0 and done.get("passed") == done.get("total"),
                  f"the correct answer clears level {LEVEL}: {done}")
            bug = sorted((ROOT / "variants" / FOLDER).glob("bug*.lean"))[0]
            ev = events(post({"code": bug.read_text() + f"\n-- {time.time()}", "client": "b"}))
            d = dict(ev)
            check(d.get("done", {}).get("failed", 0) > 0 or d.get("compile", {}).get("ok") is False,
                  f"{bug.name} is caught (a ❌, or refused by the signature checks)")
            evil = ("#eval IO.FS.writeFile \"/home/escaped.txt\" \"x\"\n"
                    "#eval IO.FS.readFile \"/etc/hostname\" >>= IO.println\n"
                    "#eval IO.Process.output {cmd := \"curl\", args := #[\"-sI\", \"https://example.org\"]} >>= fun o => IO.println o.exitCode\n")
            ev = events(post({"code": evil + f"\n-- {time.time()}", "client": "c"}))
            text = json.dumps(ev)
            check(not Path("/home/escaped.txt").exists() and "HTTP/" not in text,
                  "player code cannot write outside its folder or use the network")
            try:
                post({"code": "a" * 200_000})
                check(False, "too much code is refused")
            except urllib.error.HTTPError as e:
                check(e.code == 413, "too much code is refused (413)")
        finally:
            srv.terminate()
            srv.wait(timeout=10)
    print("\nAll good." if ok else "\nSomething failed.")
    sys.exit(0 if ok else 1)


main()
