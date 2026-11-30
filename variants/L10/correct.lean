def FnUb (f : ℝ → ℝ) (a : ℝ) : Prop := ∀ x, f x ≤ a
def MonotoneOn' (f : ℝ → ℝ) (s : Set ℝ) : Prop := ∀ a ∈ s, ∀ b ∈ s, a ≤ b → f a ≤ f b
def Lipschitz (f : ℝ → ℝ) (K : ℝ) : Prop := ∀ x y, |f x - f y| ≤ K * |x - y|
def Periodic (f : ℝ → ℝ) : Prop := ∃ p ≠ 0, ∀ x, f (x + p) = f x
def q1 : Fin 4 := 0
