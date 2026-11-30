def TwinPrime (p : ℕ) : Prop := Nat.Prime p ∧ Nat.Prime (p + 2)

def PrimitiveTriple (a b c : ℕ) : Prop := a * a + b * b = c * c ∧ Nat.gcd (Nat.gcd a b) c = 1

def lcm' (a b : ℕ) : ℕ := a / Nat.gcd a b * b

def q1 : Fin 4 := 2
def q2 : Fin 4 := 1
def q3 : Bool := true
