statement div_mul {p : ℕ} [hp : Fact (Nat.Prime p)] {a b : ZMod p} : b ≠ 0 → a / b * b = a
statement fermat : ∀ {p : ℕ} [Fact p.Prime] (x : ZMod p), x ≠ 0 → x ^ (p - 1) = 1
def q1 : Bool := false
def q2 : Bool := false
def q3 : Bool := false
def q4 : Bool := false
def q5 : Bool := true
def q6 : Bool := true
