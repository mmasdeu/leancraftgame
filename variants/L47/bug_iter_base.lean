structure FibPair where
  cur : ℕ := 0
  nxt : ℕ := 1

def lucas : FibPair := { cur := 2 }

def FibPair.advance (p : FibPair) : FibPair := ⟨p.nxt, p.cur + p.nxt⟩

def FibPair.iter (p : FibPair) : ℕ → FibPair
  | 0 => p.advance
  | n + 1 => (FibPair.iter p n).advance

structure Run extends FibPair where
  steps : ℕ

def Run.advanceBy (r : Run) (k : ℕ) : Run :=
  { r with toFibPair := r.toFibPair.iter k, steps := r.steps + k }
