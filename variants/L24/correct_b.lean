-- all terms are equal (already done)
def Constant (u : ℕ → ℤ) : Prop := ∀ m n, u m = u n

-- the terms stay between -M and M for one fixed M
def Bounded (u : ℕ → ℤ) : Prop :=
  ∃ M : ℕ, ∀ n, -M ≤ u n ∧ u n ≤ M

-- if m ≤ n then u m ≤ u n
def NonDecreasing (u : ℕ → ℤ) : Prop :=
  ∀ n, u n ≤ u (n + 1)

-- different inputs have different outputs
def Injective (f : ℕ → ℕ) : Prop :=
  ∀ a b, a ≠ b → f a ≠ f b

-- every y is the output of some x
def Surjective (f : ℕ → ℕ) : Prop :=
  ∀ y, ∃ x, y = f x
