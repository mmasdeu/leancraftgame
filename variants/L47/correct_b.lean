structure FibPair where
  cur : ℕ := 0
  nxt : ℕ := 1

def lucas : FibPair := ⟨2, 1⟩

def FibPair.advance : FibPair → FibPair
  | ⟨a, b⟩ => ⟨b, a + b⟩

def FibPair.iter (p : FibPair) : ℕ → FibPair
  | 0 => p
  | n + 1 => FibPair.iter p.advance n

structure Run extends FibPair where
  steps : ℕ

def Run.advanceBy (r : Run) (k : ℕ) : Run :=
  ⟨r.toFibPair.iter k, r.steps + k⟩
