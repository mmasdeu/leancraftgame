#!/usr/bin/env bash
# Copy the game files to server B and build the referee there.
#
#   deploy/sync.sh USER@B [REMOTE_DIR]       (REMOTE_DIR defaults to leancraftgame, in B's home)
#
# Run it from this checkout whenever a level, Referee.lean, the Lean toolchain or Mathlib changes
# (A refuses to start while B's lean-toolchain, lake-manifest.json or Referee.lean differ from its
# own). The first run downloads Mathlib's build cache on B (several GB): B needs elan and lake.
set -euo pipefail
B="${1:?usage: deploy/sync.sh USER@B [REMOTE_DIR]}"
DIR="${2:-leancraftgame}"
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
cd "$ROOT"
rsync -a --delete \
  --exclude '.lake/' --exclude '.git/' --exclude '.lean4web/' --exclude 'dist/' --exclude 'build/' \
  --exclude '__pycache__/' --exclude 'claude-desktop/' --exclude '.scratch/' \
  ./ "$B:$DIR/"
ssh "$B" "cd '$DIR' && export PATH=\"\$HOME/.elan/bin:\$PATH\" && lake exe cache get && lake build LeanCraftGame"
echo "B is up to date. Restart the service on A if it is running: sudo systemctl restart leancraftgame"
