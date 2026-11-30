# Offline mode with Lean in WebAssembly: feasibility notes

Goal: a third backend (next to the local server and the Lean Playground) that checks the
player's code inside the browser, with no network after the first load. Status: **not
built; blocked on a Lean WASM engine** (see "What is missing").

## Measured (`python3 dev/olean_closure.py`, pinned Lean 4.35.0 and Mathlib)

| | modules | raw .olean | compressed (xz / gzip-9) |
|---|---|---|---|
| everything the 44 levels import | 5,225 | 1,138 MB | ~250 / ~330 MB |
| of which the referee's `import Mathlib.Tactic` | 4,781 | 1,034 MB | ~230 / ~300 MB |
| core Lean (Init, Std, Lean) | 1,614 | 268 MB | ~60 MB |
| Mathlib | | 814 MB | |

* The referee pulls in 91% of the data. Levels add almost nothing on top (level 36: +98 MB;
  level 41: +4 MB), so downloading per level or per world saves little. "Core Lean only" is
  impossible today: `Referee.lean` imports `Mathlib.Tactic` (for `ring`, `norm_num`,
  `push_neg`, …) and so does every level.
* The data can shrink a lot if the referee imports only the tactic modules it uses instead of
  the umbrella `Mathlib.Tactic`, and if the levels that need analysis, topology or measure
  theory form a second, optional pack. That needs a measured list of the referee's real
  dependencies; it is the first thing to do.

## Risks

* **Memory.** Native Lean maps `.olean` files; in WASM they must be read into memory. About
  1 GB of oleans plus the environment is close to the 4 GB limit of wasm32 and far beyond
  what Safari on iOS allows. Realistic only on desktop Chrome/Firefox, unless the pack shrinks.
* **Speed.** WASM Lean is several times slower than native, and the referee's searches take
  10–60 s natively. Expect minutes per test unless the browser can run them in parallel
  (Web Workers, one Lean instance each, which multiplies the memory).
* **Threads.** Lean's task manager uses threads; a WASM build without pthreads runs tasks
  inline. Check that `lean --json` style output, `Task` use in the referee, and heartbeats
  behave the same.
* **The pinned version.** The `.olean` files must come from exactly the toolchain the WASM
  engine was built from (Lean 4.35.0, Mathlib at `lake-manifest.json`).

## What is missing

A Lean 4.35.0 build for WebAssembly (compiled with Emscripten from the Lean sources: runtime,
kernel, library and the stage0 C of the compiler). The pinned toolchain installed here has
the Lean-level sources, `lean.h` and native libraries only, so it cannot be built in this
container, and Emscripten is not installed. Projects exist that run Lean in the browser
(for example a "browser-native Lean 4.35.0 IDE" that loads Init, Std and Batteries on demand);
none was inspected, because the session may not read other repositories. Whether one of them
could host Mathlib is the key open question.

## Plan once an engine is available

1. **Engine adapter.** `web/static/wasm.js` exposes `WasmRunner.run(job, emit, signal)` with
   the same events as `LiveRunner` in `live.js` (tests, compile, start, result, skipped, done,
   fatal), reusing its `assemble`/`interpret` logic for the file layout and verdicts. The engine
   only has to run one Lean file against a virtual file system and return `lean --json`-style
   messages.
2. **Pack.** `online/build.py --wasm DIR` writes `pack/manifest.json` and `.olean` files
   (xz or brotli, in chunks of a few MB) for the referee, its library and the Mathlib closure.
3. **Offline.** A service worker caches the page, `data/*`, the engine and the pack; the pack
   goes into the browser's Origin Private File System, so a second visit needs no network.
   The page shows a first-load progress bar and the size before downloading.
4. **Selection.** The page offers "Run in this browser (offline)" next to the Playground,
   remembers the choice, and falls back when the browser lacks memory or `SharedArrayBuffer`.
5. **Tests.** A headless browser clears level 1 and a Mathlib level with the network off.
