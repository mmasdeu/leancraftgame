# Hosting the game on your own servers

Players open the game at your address and play it fully online. Two machines, no administrator
rights needed on either:

* **A**, open to the public, an ordinary web server with PHP: serves the game as **static files**, plus
  one PHP page (`api/run.php`) that passes each check to B over ssh. It needs PHP with `proc_open`
  and an `ssh` program, but no Lean and no Python.
* **B**, private: has Lean 4, Mathlib and [bubblewrap](https://github.com/containers/bubblewrap), all
  installed in a normal user's home folder. A reaches it over ssh and runs `deploy/leancraft-run`,
  which runs Lean on the player's code inside a sandbox.

```
browser ──▶ static files on A
browser ──▶ api/run.php (A) ──ssh──▶ leancraft-run level (B) ──bwrap──▶ lean
```

B caches verdicts, so a repeated check of the same code is instant. The game counts as "online" in the
usage counts.

*(If A can run a long-lived Python process instead, see "Alternative: a Python server on A" at the end.)*

## Why the sandbox matters

Players' code is run by Lean, and Lean can run programs (`#eval`). `leancraft-run` therefore starts
Lean under bubblewrap: no network, no access to B's files other than the game and the Lean toolchain
(read-only), a private `/tmp`, killed when A hangs up or a check times out. It **refuses to run without
bubblewrap**. Tested (`tests/hosted_php.py`): writes outside `/tmp`, reading `/etc`, and network access
from `#eval` all fail. A kernel or bubblewrap bug is still possible: use a dedicated account on B and keep
nothing private there.

## 1. Server B

As the account that will run the checks (a dedicated one is best), without administrator rights:

```bash
curl https://elan.lean-lang.org/elan-init.sh -sSf | sh     # elan, in ~/.elan; then log in again
```

**bubblewrap** needs unprivileged user namespaces; check with `bwrap --version` or, if it is not
installed, `unshare -rn true && echo ok`. To get the program without root, any one of:

```bash
conda install -c conda-forge bubblewrap            # if you use conda: bwrap lands in the env's bin
apt download bubblewrap && dpkg -x bubblewrap_*.deb ~/bwrap-pkg && cp ~/bwrap-pkg/usr/bin/bwrap ~/bin/
```

(or build it from source: meson and a C compiler.) Put it in `~/bin` or `~/.local/bin`, which
`leancraft-run` searches, or name it in `LEANCRAFT_BWRAP` (step 2). If `bwrap` starts but says
`Creating new namespace failed` the server forbids user namespaces: then B cannot sandbox, and you
should not run public code on it.

## 2. The key from A to B

On A (where PHP runs, as the web server's user or in your account), make a key outside the folder the
web server publishes:

```bash
mkdir -p ~/leancraft && ssh-keygen -t ed25519 -N '' -f ~/leancraft/id_ed25519
ssh-keyscan -t ed25519 B.example.org > ~/leancraft/known_hosts       # B's host key (check its fingerprint!)
chmod 600 ~/leancraft/id_ed25519
```

On B, in `~/.ssh/authorized_keys`, add the public key **with these restrictions**: it can then do
nothing but run the checker (A sends the word `level`, `run` or `fingerprint`):

```
restrict,command="LEANCRAFT_DIR=/home/lcg/leancraftgame LEANCRAFT_MAX_LEAN=4 /home/lcg/leancraftgame/deploy/leancraft-run" ssh-ed25519 AAAA… leancraftgame@A
```

Settings go before the path (see the top of [deploy/leancraft-run](deploy/leancraft-run)):
`LEANCRAFT_DIR` (where step 3 puts the game), `LEANCRAFT_MAX_LEAN` (Lean processes at once, over all
players: size it to B's cores and memory), `LEANCRAFT_JOBS` (tests of one level in parallel, default `LEANCRAFT_MAX_LEAN`),
`LEANCRAFT_BWRAP` (the program, if it is not in `~/bin`).

Hosts that run PHP in a jail (no `ssh` binary, `proc_open` in `disable_functions`) cannot do this: ask the
host, or use a different A.

## 3. The game files on B

From this checkout, copy the game to B and build the referee there:

```bash
deploy/sync.sh lcg@B                      # first run: downloads Mathlib's cache, several GB
```

(`rsync` and ssh access to B are needed on your own machine, not on A.) Run it again after every change
to the levels, `Referee.lean`, the toolchain or Mathlib.

## 4. The static site on A

```bash
python3 deploy/build_static.py --out dist/hosted
```

Upload the content of `dist/hosted/` to A (any folder: the page uses relative addresses). Then, on A:

1. Copy `api/config.example.php` to `api/config.php` and edit it: the address of B, the key and the
   `known_hosts` file from step 2.
2. Check that `https://your.site/api/config.php` is **not** readable (the included `.htaccess` blocks it on
   Apache; on nginx deny that file).

Build and upload again after every change to the levels (the levels are files). The build is rebuilt from the same checkout you synced to B: keep them together.

`api/run.php` limits: 100 000 characters of code per check, `per_ip` checks at once per address
(`config.php`), and a check ends after `max_seconds`. If a player closes the page, A stops the ssh
connection and B stops Lean at once.

**Streaming:** the page streams each test's verdict as it arrives. Some hosts hold PHP's output in a buffer
until it fills (found on a `mod_fcgid` setup with an 8 KB buffer: nothing arrived until the whole check
was over). `run.php` therefore follows each batch of events with `stream_padding` bytes of an SSE
comment (default 9000, about 270 KB per level), which the browser ignores and which pushes the batch
out. To test your host, put a small page that echoes numbers with `sleep(1)` and `flush()` on it and compare `?pad=0` with `?pad=16384` using `curl -N`.
With nginx in front, `proxy_buffering off` / `fastcgi_buffering off` for that file; then
`'stream_padding' => 0` is enough.

## A local copy of the compiled files on B

If B's home folder is on a network disk, every Lean start reads Mathlib over the network (about 10 s each).
`leancraft-run` therefore keeps a copy of the compiled files on a local disk (`LEANCRAFT_FAST_DIR`, default
`/tmp/leancraftgame-<uid>`, about 8 GB) and uses it while it matches the current build. It fills the copy in
the background when it is missing or out of date (after `deploy/sync.sh`, a Mathlib update or a cleaned
`/tmp`), and uses the network files meanwhile. To fill it by hand, once:

```bash
ssh B 'LEANCRAFT_DIR=$HOME/leancraftgame SSH_ORIGINAL_COMMAND=warm ~/leancraftgame/deploy/leancraft-run'
```

On the setup this was written for (home on NFS), a 13-test level went from 62 s to 8 s with the copy.

## What a player's check costs

Each level has a handful of tests and each test is one Lean process that imports Mathlib (a few seconds,
more on a loaded machine). With `LEANCRAFT_MAX_LEAN=4`, a busy B queues checks instead of overloading:
players see the tests start one after another. Raise it when B has the cores.

## Updating

`deploy/deploy.sh` does every step, for any pair of ssh hosts (it asks before each step; `--yes` does
not, `--dry-run` only prints the commands):

```
git pull
deploy/deploy.sh SERVER_A SERVER_B                       # defaults: ~/www/leancraft on A, ~/leancraftgame on B
deploy/deploy.sh math antz4 --a-dir www-source/static/leancraft \
    --after-a 'cd www-source && zola build' --url https://example.org/leancraft
```

The steps: (1) B: rsync the game files and `lake build` (`deploy/sync.sh`); (2) B: `leancraft-run warm`,
which refreshes the local-disk copy of the compiled files; (3) here: `deploy/build_static.py`; (4) A: rsync
`dist/hosted/` (never touching `api/config.php`); (5) A: the `--after-a` command, for a generated site;
(6) a check that `api/levels.json` answers. `--skip-b` and `--skip-a` do one side only. By hand, the same is:
`deploy/sync.sh lcg@B`, `python3 deploy/build_static.py`, upload `dist/hosted/` except `api/config.php`.

## Checking the setup

* `python3 tests/hosted_php.py` runs the whole path with PHP's built-in server and a stand-in for ssh on
  this machine: the static files, `run.php`, the sandbox and the cancel. Needs php, Lean, bubblewrap and
  `lake build LeanCraftGame`.
* On A: `ssh -i ~/leancraft/id_ed25519 -o UserKnownHostsFile=~/leancraft/known_hosts lcg@B fingerprint`
  prints a hash (sha256 of `lean-toolchain`, `lake-manifest.json` and `LeanCraftGame/Referee.lean`
  concatenated) when the key works. If PHP cannot reach B, `error_log` of the web server has the reason.

## Alternative: a Python server on A

If A can run a long-lived Python 3 process (a VPS), `web/server.py` can serve the game and send each
Lean file to B instead of PHP: 

```bash
python3 web/server.py --remote lcg@B --ssh-opt "-i ~/leancraft/id_ed25519" --port 8000 --max-lean 4 --proxy
```

Put a reverse proxy in front for HTTPS (samples: `deploy/nginx.conf`, `deploy/leancraftgame.service`;
nginx: `proxy_buffering off` for `/api/`). It refuses to start when B's `lean-toolchain`,
`lake-manifest.json` or `Referee.lean` differ from its own. B's key command is the same one as above.
`python3 tests/hosted.py` tests this path. Options: `--max-lean`, `--per-ip`, `--proxy`, `--timeout`,
`--host`, `--goatcounter`; see `--help`.
