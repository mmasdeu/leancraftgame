def evens : Set ℕ := {n | n % 2 = 0}
def primes : Set ℕ := {p | p.Prime}
def oddPrimes : Set ℕ := primes ∩ evensᶜ
def k₁ : ℕ := 3
def n₁ : ℕ := 6
def multiples (k : ℕ) : Set ℕ := {n | n % k = 0}
def fourOrSix : Set ℕ := multiples 4 ∪ multiples 6
def A : Bool → Bool → Set ℕ := fun i j => if i = j then Set.univ else ∅
def x₂ : ℕ := 5
def q1 : Bool := true
def q2 : Fin 4 := 1
