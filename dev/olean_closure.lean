import Lean
open Lean

/-- Print the modules (with sizes) reachable from the module names given on the command line. -/
def main (args : List String) : IO Unit := do
  initSearchPath (← getBuildDir) (← searchPathRef.get)
  let env ← importModules (args.toArray.map fun m => { module := m.toName }) {} 0
  let sp ← searchPathRef.get
  let mut out := #[]
  for m in env.header.moduleNames do
    let some f ← sp.findWithExt "olean" m | continue
    let md ← System.FilePath.metadata f
    out := out.push s!"{md.byteSize}\t{m}"
  IO.println ("\n".intercalate out.toList)
