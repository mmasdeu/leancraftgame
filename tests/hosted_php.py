#!/usr/bin/env python3
"""The static + PHP hosting end to end on this machine: deploy/build_static.py, PHP's built-in web
server running api/run.php, and a stand-in for ssh that runs deploy/leancraft-run locally.

    python3 tests/hosted_php.py [LEVEL]        (default level 9)

Needs php, Lean, bubblewrap and `lake build LeanCraftGame` done in this checkout."""
import json
import os
import socket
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
PORT = 8792
BASE = f"http://127.0.0.1:{PORT}"


def post(body, level=LEVEL):
    req = urllib.request.Request(f"{BASE}/api/run.php?level={level}", json.dumps(body).encode(),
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
        tmp = Path(tmp)
        site = tmp / "site"
        subprocess.run([sys.executable, str(ROOT / "deploy" / "build_static.py"), "--out", str(site.relative_to(ROOT))
                        if site.is_relative_to(ROOT) else "dist/hosted-test"], check=True, capture_output=True)
        site = ROOT / "dist" / "hosted-test"
        work = tmp / "work"
        fake = tmp / "ssh"
        fake.write_text(f'#!/bin/bash\nfor a; do last=$a; done\n'
                        f'export SSH_ORIGINAL_COMMAND=$last LEANCRAFT_DIR={ROOT} LEANCRAFT_WORK={work} LEANCRAFT_MAX_LEAN=2\n'
                        f'exec {ROOT}/deploy/leancraft-run\n')
        fake.chmod(0o755)
        (site / "api" / "config.php").write_text(
            "<?php function lcg_config(): array { return ['ssh' => '%s', 'remote' => 'lcg@fake', 'ssh_options' => [], "
            "'remote_command' => '', 'per_ip' => 2, 'max_code' => 100000, 'max_seconds' => 300, "
            "'forwarded_header' => '']; }\n" % fake)
        srv = subprocess.Popen(["php", "-S", f"127.0.0.1:{PORT}", "-t", str(site)], stdout=subprocess.DEVNULL,
                               stderr=subprocess.DEVNULL, env={**os.environ, "PHP_CLI_SERVER_WORKERS": "4"})
        try:
            for _ in range(40):
                time.sleep(0.25)
                try:
                    urllib.request.urlopen(f"{BASE}/api/levels.json", timeout=2)
                    break
                except OSError:
                    pass
            lv = json.load(urllib.request.urlopen(f"{BASE}/api/levels/{LEVEL}.json"))
            check(str(lv.get("id")) == LEVEL, "the level is a static file")
            code = (ROOT / "variants" / FOLDER / "correct.lean").read_text()
            ev = events(post({"code": code + f"\n-- {time.time()}", "tests": None, "stopOnFail": False}))
            done = dict(ev).get("done", {})
            check(done.get("failed") == 0 and done.get("passed") == done.get("total") and done.get("total"),
                  f"the correct answer clears level {LEVEL}: {done}")
            bug = sorted((ROOT / "variants" / FOLDER).glob("bug*.lean"))[0]
            ev = events(post({"code": bug.read_text() + f"\n-- {time.time()}"}))
            d = dict(ev)
            check(d.get("done", {}).get("failed", 0) > 0 or d.get("compile", {}).get("ok") is False,
                  f"{bug.name} is caught (a ❌, or refused by the signature checks)")
            evil = ("#eval IO.FS.writeFile \"/home/escaped.txt\" \"x\"\n#eval IO.FS.readFile \"/etc/hostname\" >>= IO.println\n"
                    "#eval IO.Process.output {cmd := \"curl\", args := #[\"-sI\", \"https://example.org\"]} >>= fun o => IO.println o.exitCode\n")
            text = json.dumps(events(post({"code": evil + f"\n-- {time.time()}"})))
            check(not Path("/home/escaped.txt").exists() and "HTTP/" not in text, "player code stays in its sandbox")
            try:
                post({"code": "a" * 500_000})
                check(False, "too much code is refused")
            except urllib.error.HTTPError as e:
                check(e.code == 413, "too much code is refused (413)")
            # a player who leaves: the Lean processes on "B" must end
            sleepy = "#eval IO.sleep 100000000\n"
            s = socket.create_connection(("127.0.0.1", PORT))
            body = json.dumps({"code": sleepy + f"\n-- {time.time()}"}).encode()
            s.sendall(f"POST /api/run.php?level={LEVEL} HTTP/1.1\r\nHost: x\r\nContent-Length: {len(body)}\r\n"
                      "Content-Type: application/json\r\n\r\n".encode() + body)
            time.sleep(12)
            busy = subprocess.run(["pgrep", "-f", "[l]ean --json /work/"], capture_output=True, text=True).stdout.split()
            s.close()
            for _ in range(30):                    # PHP notices at its next ping (about a second)
                time.sleep(1)
                left = subprocess.run(["pgrep", "-f", "[l]ean --json /work/"], capture_output=True, text=True).stdout.split()
                if not left:
                    break
            check(busy and not left, f"leaving the page stops Lean on B ({len(busy)} processes while open, {len(left)} after)")
        finally:
            srv.terminate()
            srv.wait(timeout=10)
            subprocess.run(["rm", "-rf", str(ROOT / "dist" / "hosted-test")])
    print("\nAll good." if ok else "\nSomething failed.")
    sys.exit(0 if ok else 1)


main()
