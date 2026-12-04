-- all terms are equal (already done)
def Constant (u : ℕ → ℤ) : Prop := ∀ m n, u m = u n

-- the terms stay between -M and M for one fixed M
def Bounded (u : ℕ → ℤ) : Prop :=
  ∃ M : ℕ, ∀ n, |u n| ≤ M

-- if m ≤ n then u m ≤ u n
def NonDecreasing (u : ℕ → ℤ) : Prop :=
  ∃ N, ∀ m n, N ≤ m → m ≤ n → u m ≤ u n

-- different inputs have different outputs
def Injective (f : ℕ → ℕ) : Prop :=
  ∀ a b, f a = f b → a = b

-- every y is the output of some x
def Surjective (f : ℕ → ℕ) : Prop :=
  ∀ y, ∃ x, f x = y
