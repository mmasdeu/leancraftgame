#!/usr/bin/env python3
"""How much Lean/Mathlib data would an in-browser (WebAssembly) Lean need?

    python3 dev/olean_closure.py

Prints the size of the .olean files reachable from the referee (LeanCraftGame.Referee), and how
much each level's own imports add on top. Uses dev/olean_closure.lean (Lean computes the import
closure) and the pinned toolchain: run it from a checkout that has `lake build` done."""
import re
import subprocess
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
sys.path.insert(0, str(ROOT / "web"))
import server  # noqa: E402


def closure(mods):
    r = subprocess.run(["lake", "env", "lean", "--run", str(ROOT / "dev" / "olean_closure.lean"), *sorted(mods)],
                       cwd=ROOT, capture_output=True, text=True, timeout=900)
    return {l.split("\t")[1]: int(l.split("\t")[0]) for l in r.stdout.splitlines() if "\t" in l}


def main():
    base = closure(["LeanCraftGame.Referee"])
    mb = sum(base.values()) / 1e6
    print(f"referee: {len(base)} modules, {mb:.0f} MB raw (~{mb * .22:.0f}-{mb * .29:.0f} MB compressed)")
    seen = dict(base)
    for n in server.LEVELS:
        mods = [re.match(r"import (\S+)", i).group(1) for i in server.load_level(n)["imports"]]
        new = {k: v for k, v in closure([m for m in mods if m != "LeanCraftGame.Referee"]).items() if k not in seen}
        seen.update(new)
        if sum(new.values()) > 1e6:
            print(f"level {n}: +{len(new)} modules, +{sum(new.values()) / 1e6:.0f} MB")
    print(f"all levels: {len(seen)} modules, {sum(seen.values()) / 1e6:.0f} MB raw")


if __name__ == "__main__":
    main()
