-- u converges to a (already done)
def ConvergesTo (u : ℕ → ℝ) (a : ℝ) : Prop := ∀ ε > 0, ∃ N, ∀ n ≥ N, |u n - a| < ε

def IsDeltaFor (f : ℝ → ℝ) (a ε δ : ℝ) : Prop :=
  0 < δ ∧ ∀ x, |x - a| < δ → |f x - f a| < ε

def ContAt (f : ℝ → ℝ) (a : ℝ) : Prop := ∀ ε > 0, ∃ δ, IsDeltaFor f a ε δ

def IsCauchy (u : ℕ → ℝ) : Prop := ∀ ε > 0, ∃ N, ∀ m ≥ N, ∀ n ≥ N, |u m - u n| < ε

def IsSubseqLimit (u : ℕ → ℝ) (φ : ℕ → ℕ) (a : ℝ) : Prop :=
  (∀ m n, m ≤ n → φ m ≤ φ n) ∧ ConvergesTo (fun n => u (φ n)) a
