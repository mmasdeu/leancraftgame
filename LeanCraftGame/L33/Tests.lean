/- Hidden test battery: Groups in Mathlib. -/
import LeanCraftGame.Referee
import LeanCraftGame.L33.Player

#no_sorry L33.cauchy
#no_sorry L33.σ
#no_sorry L33.q1
#no_sorry L33.q2
#no_sorry L33.q3
#no_sorry L33.q4
#level_start "Groups in Mathlib"

#expect_choice "Question 1: `orderOf (2 : ℤ)`" : L33.q1 = 0
#expect_choice "Question 2: which permutation acts first in a product" : L33.q2 = 1
#expect_choice "Question 3: Cauchy without a finiteness assumption" : L33.q3 = false
#expect_choice "Question 4: `Fintype.card H` for a subgroup `H`" : L33.q4 = false

#expect_equiv "cauchy: a prime divisor of the order of a finite group is the order of an element" :
  L33.cauchy ↔ ∀ {G : Type} [Group G] [Finite G] (p : ℕ), p.Prime → p ∣ Nat.card G →
    ∃ x : G, orderOf x = p
  using fun p hp hd => @exists_prime_orderOf_dvd_card' _ _ _ p ⟨hp⟩ hd
#expect_true "σ ^ 3 = 1" unfolding L33.σ :
  L33.σ ^ 3 = 1
#expect_true "σ ≠ 1" unfolding L33.σ :
  L33.σ ≠ 1
#expect_false "In ZMod 12, orderOf 1 = 12" :
  orderOf (1 : ZMod 12) = 12
#expect_true "Every element of S₃ satisfies x ^ 6 = 1" :
  ∀ x : Equiv.Perm (Fin 3), x ^ 6 = 1
#expect_true "In Mathlib, orderOf (-1 : ℤ) = 2" :
  orderOf (-1 : ℤ) = 2

#level_report
