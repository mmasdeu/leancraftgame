def FnUb (f : ℝ → ℝ) (a : ℝ) : Prop := ∀ x, f x ≤ a
def MonotoneOn' (f : ℝ → ℝ) (s : Set ℝ) : Prop := ∀ ⦃a⦄, a ∈ s → ∀ ⦃b⦄, b ∈ s → a ≤ b → f a ≤ f b
def Lipschitz (f : ℝ → ℝ) (K : ℝ) : Prop := ∀ x y, |f y - f x| ≤ K * |y - x|
def Periodic (f : ℝ → ℝ) : Prop := ∃ p, 0 < p ∧ ∀ x, f (x + p) = f x
def q1 : Fin 4 := 0
