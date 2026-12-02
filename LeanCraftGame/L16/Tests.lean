/- Hidden test battery: Sets as predicates. -/
import LeanCraftGame.Referee
import LeanCraftGame.L16.Player

open L16

/-- Sam's definition. -/
def L16Ref.multiplesOf (k : ℕ) : Set ℕ := {n | k % n = 0}

#no_sorry evens
#no_sorry primes
#no_sorry oddPrimes
#no_sorry k₁
#no_sorry n₁
#no_sorry multiples
#no_sorry fourOrSix
#no_sorry A
#no_sorry x₂
#no_sorry q1
#no_sorry q2
#level_start "Sets as predicates"

#expect_true "6 ∈ evens" unfolding evens : 6 ∈ evens
#expect_false "7 ∉ evens" unfolding evens : 7 ∈ evens
#expect_true "7 ∈ primes" unfolding primes : 7 ∈ primes
#expect_false "1 ∉ primes" unfolding primes : 1 ∈ primes
#expect_true "3 ∈ oddPrimes" unfolding oddPrimes primes evens : 3 ∈ oddPrimes
#expect_false "2 ∉ oddPrimes" unfolding oddPrimes primes evens : 2 ∈ oddPrimes
#expect_false "9 ∉ oddPrimes" unfolding oddPrimes primes evens : 9 ∈ oddPrimes
#expect_true "2. your n₁ is a multiple of k₁" unfolding k₁ n₁ : k₁ ∣ n₁
#expect_true "2. your n₁ is not in Sam's multiplesOf k₁" unfolding k₁ n₁ L16Ref.multiplesOf :
  n₁ ∉ L16Ref.multiplesOf k₁
#expect_true "12 ∈ multiples 4" unfolding multiples : 12 ∈ multiples 4
#expect_false "4 ∉ multiples 12" unfolding multiples : 4 ∈ multiples 12
#expect_false "0 ∈ Sam's multiplesOf 5" unfolding L16Ref.multiplesOf : 0 ∈ L16Ref.multiplesOf 5
#expect_true "7 ∈ Sam's multiplesOf 0" unfolding L16Ref.multiplesOf : 7 ∈ L16Ref.multiplesOf 0
#expect_true "0 ∈ multiples 5" unfolding multiples : 0 ∈ multiples 5
#expect_false "7 ∉ multiples 2" unfolding multiples : 7 ∈ multiples 2
#expect_true "18 ∈ fourOrSix" unfolding fourOrSix multiples : 18 ∈ fourOrSix
#expect_true "8 ∈ fourOrSix" unfolding fourOrSix multiples : 8 ∈ fourOrSix
#expect_false "10 ∉ fourOrSix" unfolding fourOrSix multiples : 10 ∈ fourOrSix
#expect_true "4. x₂ is in ⋂ j, ⋃ i, A i j" unfolding x₂ A : x₂ ∈ ⋂ j, ⋃ i, A i j
#expect_true "4. x₂ is not in ⋃ i, ⋂ j, A i j" unfolding x₂ A : x₂ ∉ ⋃ i, ⋂ j, A i j
#expect_choice "Question 1: what `⋂ i : ℕ, Set.Ici i` is" : q1 = true
#expect_choice "Question 2: what `{p : ℕ | p.Prime}.Infinite` is" : q2 = 1

#level_report
