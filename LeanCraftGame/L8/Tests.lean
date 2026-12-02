/- Hidden test battery: The right generality. -/
import LeanCraftGame.Referee
import LeanCraftGame.L8.Player

#no_sorry L8.add_sq'
#no_sorry L8.mul_inv_rev'
#no_sorry L8.max_cases'
#no_sorry L8.add_div'
#no_sorry L8.q1
#no_sorry L8.q2
#no_sorry L8.q3
#level_start "The right generality"

#expect_choice "Question 1: an instance `CommRing ℕ`" : L8.q1 = false
#expect_choice "Question 2: a lemma for `[Ring R]` at 2 × 2 matrices" : L8.q2 = true
#expect_choice "Question 3: a lemma for `[CommRing R]` at 2 × 2 matrices" : L8.q3 = false
#expect_type "add_sq' applies to ℕ, as `h 3 2`" :
  (fun h : L8.add_sq' => h (3 : ℕ) 2) : L8.add_sq' → _
#expect_equiv "add_sq' says (a + b)² = a² + 2ab + b² in every commutative semiring" :
  L8.add_sq' ↔ ∀ {R : Type} [CommSemiring R] (a b : R), (a + b) ^ 2 = a ^ 2 + 2 * a * b + b ^ 2
  using fun a b => add_pow_two a b
#expect_type "mul_inv_rev' applies to permutations of Fin 3" :
  (fun h : L8.mul_inv_rev' => h (Equiv.swap (0 : Fin 3) 1) (Equiv.swap 1 2)) : L8.mul_inv_rev' → _
#expect_equiv "mul_inv_rev' says (ab)⁻¹ = b⁻¹a⁻¹ in every group" :
  L8.mul_inv_rev' ↔ ∀ {G : Type} [Group G] (a b : G), (a * b)⁻¹ = b⁻¹ * a⁻¹
  using fun a b => mul_inv_rev a b
#expect_type "max_cases' applies to ℕ, as `h 3 2`" :
  (fun h : L8.max_cases' => h (3 : ℕ) 2) : L8.max_cases' → _
#expect_false "max {0} {1} is {0} or {1}, for finite sets" :
  max ({0} : Finset (Fin 2)) {1} = {0} ∨ max ({0} : Finset (Fin 2)) {1} = {1}
#expect_equiv "max_cases' says max a b = a ∨ max a b = b in every linear order" :
  L8.max_cases' ↔ ∀ {α : Type} [LinearOrder α] (a b : α), max a b = a ∨ max a b = b
  using fun a b => max_choice a b
#expect_type "add_div' applies to ℂ, as `h 1 2 3`" :
  (fun h : L8.add_div' => h (1 : ℂ) 2 3) : L8.add_div' → _
#expect_equiv "add_div' says (a + b) / c = a / c + b / c in every field" :
  L8.add_div' ↔ ∀ {K : Type} [Field K] (a b c : K), (a + b) / c = a / c + b / c
  using fun a b c => add_div a b c

#level_report
