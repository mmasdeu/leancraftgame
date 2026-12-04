-- every term of u at an even index is at most B (already done)
def EvenBelow {α : Type*} [Preorder α] (u : ℕ → α) (B : α) : Prop :=
  ∀ n, Even n → u n ≤ B

-- p and p + 2 are both prime          (TwinPrime 5 is true: 5 and 7)
def TwinPrime (p : ℕ) : Prop := Nat.Prime p ∧ Nat.Prime (p + 2)

-- d divides both a and b              (CommonDivisor 3 6 9 is true)
def CommonDivisor (d a b : ℕ) : Prop := d ∣ a ∧ d ∣ b

-- a ≤ x ≤ b, in any ordered type     (Between 2 5 3 is true)
def Between {α : Type*} [Preorder α] (a b x : α) : Prop := a ≤ x ∧ x ≤ b

-- the larger of a and b, in any linearly ordered type
def largest {α : Type*} [LinearOrder α] (a b : α) : α := if a ≤ b then b else a
