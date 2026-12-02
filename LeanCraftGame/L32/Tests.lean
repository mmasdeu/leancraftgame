/- Hidden test battery for the level "Sub-objects". -/
import LeanCraftGame.Referee
import LeanCraftGame.L32.Player

open L32

#no_sorry junk
#no_sorry q1
#no_sorry q2
#no_sorry q3
#level_start "Sub-objects"

#expect_model "the even numbers are an additive submonoid of ℕ" :
  AddSubmonoid₁.mk (M := ℕ) {n | n % 2 = 0}
#expect_model "the multiples of 3 are an additive submonoid of ℕ" :
  AddSubmonoid₁.mk (M := ℕ) {n | 3 ∣ n}
#expect_model "{0} is an additive submonoid of ℕ" :
  AddSubmonoid₁.mk (M := ℕ) {0}
#expect_model "all of ℤ is an additive submonoid of ℤ" :
  AddSubmonoid₁.mk (M := ℤ) Set.univ
#expect_not_model "the odd numbers are not an additive submonoid" :
  AddSubmonoid₁.mk (M := ℕ) {n | n % 2 = 1}
#expect_not_model "the numbers ≥ 1 are not an additive submonoid" :
  AddSubmonoid₁.mk (M := ℕ) {n | 1 ≤ n}
#expect_model "0 together with the numbers ≥ 2 is an additive submonoid" :
  AddSubmonoid₁.mk (M := ℕ) {n | n = 0 ∨ 2 ≤ n}
#expect_not_model "{0, 1} is not an additive submonoid" :
  AddSubmonoid₁.mk (M := ℕ) {0, 1}
#expect_not_model "the numbers other than 2 are not an additive submonoid" :
  AddSubmonoid₁.mk (M := ℕ) {n | n ≠ 2}
#expect_true "junk contains 0 and is closed under +" unfolding junk :
  0 ∈ junk ∧ ∀ a b, a ∈ junk → b ∈ junk → a + b ∈ junk
#expect_true "…and yet junk is not closed under negation" unfolding junk :
  ∃ a, a ∈ junk ∧ -a ∉ junk
#expect_choice "Question 1: H ⊔ K and H ∪ K" : q1 = false
#expect_choice "Question 2: H ⊓ K and H ∩ K" : q2 = true
#expect_choice "Question 3: an element of ↥H" : q3 = 0

#level_report
