def TwinPrime (p : ℕ) : Prop := p.Prime ∧ (p + 2).Prime

def PrimitiveTriple (a b c : ℕ) : Prop := a ^ 2 + b ^ 2 = c ^ 2 ∧ Nat.Coprime a b

def lcm' (a b : ℕ) : ℕ := a * b / Nat.gcd a b

def q1 : Fin 4 := 2
def q2 : Fin 4 := 1
def q3 : Bool := false
