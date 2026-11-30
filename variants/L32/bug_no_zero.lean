structure AddSubmonoid₁ (M : Type) [AddMonoid M] where
  carrier : Set M
  add_mem {a b} : a ∈ carrier → b ∈ carrier → a + b ∈ carrier
def junk : Set ℤ := {n | 0 ≤ n}
def q1 : Bool := false
def q2 : Bool := true
def q3 : Fin 4 := 0
