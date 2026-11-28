structure AddSubmonoid₁ (M : Type) [AddMonoid M] where
  carrier : Set M
  zero_mem : (0 : M) ∈ carrier
  add_mem {a b} : a ∈ carrier → b ∈ carrier → a + b ∈ carrier
def junk : Set ℤ := {n | n % 2 = 0}
def q1 : Bool := false
def q2 : Bool := true
def q3 : Fin 4 := 0
