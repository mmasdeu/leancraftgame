def Between (a b c : Nat) : Prop := (a ≤ b ∨ c ≤ b) ∧ (b ≤ c ∨ b ≤ a)

def IsTriangle (a b c : Nat) : Prop := ¬ (b + c ≤ a ∨ a + c ≤ b ∨ a + b ≤ c)

def ExactlyOneEven (a b c : Nat) : Prop := (a % 2 + b % 2 + c % 2 = 2)
