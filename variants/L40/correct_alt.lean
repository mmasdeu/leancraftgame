-- u converges to a (already done)
def ConvergesTo (u : ℕ → ℝ) (a : ℝ) : Prop := ∀ ε > 0, ∃ N, ∀ n ≥ N, |u n - a| < ε

def IsDeltaFor (f : ℝ → ℝ) (a ε δ : ℝ) : Prop :=
  δ > 0 ∧ ∀ x, |x - a| < δ → |f x - f a| < ε

def ContAt (f : ℝ → ℝ) (a : ℝ) : Prop :=
  ∀ ε > 0, ∃ δ > 0, ∀ x, |x - a| < δ → |f x - f a| < ε

def IsCauchy (u : ℕ → ℝ) : Prop := ∀ ε > 0, ∃ N, ∀ m n, N ≤ m → N ≤ n → |u m - u n| < ε

def IsSubseqLimit (u : ℕ → ℝ) (φ : ℕ → ℕ) (a : ℝ) : Prop :=
  (∀ n, φ n < φ (n + 1)) ∧ ∀ ε > 0, ∃ N, ∀ n ≥ N, |u (φ n) - a| < ε
