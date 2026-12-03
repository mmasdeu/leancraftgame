def Between (a b c : Nat) : Prop := (a < b ∧ b < c) ∨ (c < b ∧ b < a)

def IsTriangle (a b c : Nat) : Prop := a < b + c ∧ b < a + c ∧ c < a + b

def ExactlyOneEven (a b c : Nat) : Prop :=
  (a % 2 = 0 ∧ b % 2 ≠ 0 ∧ c % 2 ≠ 0) ∨
  (a % 2 ≠ 0 ∧ b % 2 = 0 ∧ c % 2 ≠ 0) ∨
  (a % 2 ≠ 0 ∧ b % 2 ≠ 0 ∧ c % 2 = 0)
