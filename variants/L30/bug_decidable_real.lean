statement div_mul (p : ℕ) [Fact p.Prime] (a b : ZMod p) (hb : b ≠ 0) : a / b * b = a
statement fermat (p : ℕ) [Fact p.Prime] (a : ZMod p) (ha : a ≠ 0) : a ^ (p - 1) = 1
def q1 : Bool := false
def q2 : Bool := false
def q3 : Bool := false
def q4 : Bool := false
def q5 : Bool := true
def q6 : Bool := false
