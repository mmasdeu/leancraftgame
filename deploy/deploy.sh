#!/usr/bin/env bash
# Deploy Lean Craft Game to the public web server A (static files + api/run.php) and to the
# machine B that runs Lean. Run it from a checkout; both servers are ssh hosts (see ~/.ssh/config).
#
#   deploy/deploy.sh SERVER_A SERVER_B [options]
#
#   SERVER_A   the web server (any host with PHP): receives the static files and api/run.php
#   SERVER_B   the machine with Lean and Mathlib: receives the game files, builds them, runs the tests
#
# Options:
#   --a-dir DIR      where the site lives on A, relative to A's home (default: www/leancraft;
#                    a Zola/Hugo "static" folder works too, e.g. www-source/static/leancraft)
#   --b-dir DIR      where the game lives on B, relative to B's home (default: leancraftgame)
#   --after-a CMD    a command to run on A after the upload (e.g. 'cd www-source && zola build')
#   --url URL        the public address of the game; the last step checks api/levels.json there
#   --skip-b         do not touch B (only rebuild and upload the static files)
#   --skip-a         do not touch A (only update B)
#   --yes            do not ask before each step
#   --dry-run        print the commands and run none of them
#
# The steps, each one asked first unless --yes is given:
#   1  B: rsync the game files and `lake build` there            (deploy/sync.sh)
#   2  B: refresh the local-disk copy of the compiled files      (leancraft-run warm)
#   3  here: build the static site into dist/hosted               (deploy/build_static.py)
#   4  A: upload it (A's api/config.php, with the ssh key, is never overwritten or deleted)
#   5  A: --after-a command, if any
#   6  check that api/levels.json answers, if --url is given
#
# First-time setup of A and B (config.php, the ssh key, bubblewrap, elan) is described in DEPLOY.md.
set -euo pipefail

usage() { sed -n '2,/^set -e/p' "$0" | sed '$d' | sed 's/^# \{0,1\}//'; exit "${1:-0}"; }

A="" B=""; A_DIR="www/leancraft"; B_DIR="leancraftgame"; AFTER_A=""; URL=""
SKIP_A=0 SKIP_B=0 YES=0 DRY=0
POS=()
while [ $# -gt 0 ]; do
  case "$1" in
    --a-dir) A_DIR="${2:?--a-dir needs a value}"; shift 2 ;;
    --b-dir) B_DIR="${2:?--b-dir needs a value}"; shift 2 ;;
    --after-a) AFTER_A="${2:?--after-a needs a value}"; shift 2 ;;
    --url) URL="${2:?--url needs a value}"; shift 2 ;;
    --skip-a) SKIP_A=1; shift ;;
    --skip-b) SKIP_B=1; shift ;;
    --yes|-y) YES=1; shift ;;
    --dry-run|-n) DRY=1; shift ;;
    -h|--help) usage 0 ;;
    -*) echo "unknown option: $1" >&2; usage 2 >&2 ;;
    *) POS+=("$1"); shift ;;
  esac
done
[ "${#POS[@]}" -eq 2 ] || { echo "usage: deploy/deploy.sh SERVER_A SERVER_B [options]" >&2; exit 2; }
A="${POS[0]}"; B="${POS[1]}"

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
cd "$ROOT"
A_DIR="${A_DIR%/}"; B_DIR="${B_DIR%/}"

if [ -n "$(git status --porcelain 2>/dev/null)" ]; then
  echo "Note: the checkout has uncommitted changes; they will be deployed as they are."
fi
echo "Deploying $(git rev-parse --short HEAD 2>/dev/null || echo '?') from $ROOT"
echo "  A = $A  (site in ~/$A_DIR)"
echo "  B = $B  (game in ~/$B_DIR)"

# step NAME CMD...: show the command, ask, run it
STEP=0
step() {
  local name="$1"; shift
  STEP=$((STEP + 1))
  echo
  echo "── step $STEP: $name"
  printf '   $'; printf ' %q' "$@"; echo
  [ "$DRY" -eq 1 ] && return 0
  if [ "$YES" -eq 0 ]; then
    read -r -p "   run it? [y/N] " ok
    case "$ok" in y|Y|yes) ;; *) echo "   stopped."; exit 1 ;; esac
  fi
  "$@"
}

if [ "$SKIP_B" -eq 0 ]; then
  step "B: copy the game files and build them" deploy/sync.sh "$B" "$B_DIR"
  step "B: refresh the local copy of the compiled files (warm)" \
    ssh "$B" "cd '$B_DIR' && export PATH=\"\$HOME/.elan/bin:\$PATH\" && LEANCRAFT_DIR=\"\$PWD\" timeout 900 python3 deploy/leancraft-run warm"
fi

if [ "$SKIP_A" -eq 0 ]; then
  step "here: build the static site" python3 deploy/build_static.py --out dist/hosted
  step "A: upload it (api/config.php is kept)" \
    rsync -a --delete --exclude api/config.php dist/hosted/ "$A:$A_DIR/"
  if [ "$DRY" -eq 0 ] && ! ssh "$A" "test -f '$A_DIR/api/config.php'"; then
    echo
    echo "!! $A:$A_DIR/api/config.php does not exist: the game loads but cannot run tests."
    echo "   Create it from api/config.example.php (DEPLOY.md, \"Server A\")."
  fi
  if [ -n "$AFTER_A" ]; then
    step "A: run '$AFTER_A'" ssh "$A" "$AFTER_A"
  else
    echo
    echo "If A's site is generated (Zola, Hugo, …), rebuild it now so that $A_DIR is published."
  fi
  if [ -n "$URL" ]; then
    step "check that the site answers" curl -fsS -o /dev/null -w "   HTTP %{http_code}, %{size_download} bytes\n" "${URL%/}/api/levels.json"
  fi
fi

echo
echo "Done."
