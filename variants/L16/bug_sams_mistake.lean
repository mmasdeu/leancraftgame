def evens : Set ℕ := {n | Even n}
def primes : Set ℕ := {n | Nat.Prime n}
def oddPrimes : Set ℕ := primes \ evens
def k₁ : ℕ := 2
def n₁ : ℕ := 4
def multiples (k : ℕ) : Set ℕ := {n | k % n = 0}
def fourOrSix : Set ℕ := ⋃ k ∈ ({4, 6} : Set ℕ), multiples k
def A : Bool → Bool → Set ℕ := fun i j => if i = j then {0} else ∅
def x₂ : ℕ := 0
def q1 : Bool := true
def q2 : Fin 4 := 1
