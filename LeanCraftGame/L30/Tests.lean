/- Hidden test battery for the level "Instance arguments in the wild". -/
import LeanCraftGame.Referee
import LeanCraftGame.L30.Player

open L30

#no_sorry divMul
#no_sorry fermat
#no_sorry q1
#no_sorry q2
#no_sorry q3
#no_sorry q4
#no_sorry q5
#no_sorry q6
#level_start "Instance arguments in the wild"

#expect_equiv "divMul says (a / b) · b = a in the field ZMod p" :
  divMul ↔ ∀ (p : ℕ) [Fact p.Prime] (a b : ZMod p), b ≠ 0 → a / b * b = a
  using fun _ _ _ _ h => div_mul_cancel₀ _ h
#expect_equiv "fermat is Fermat's little theorem in ZMod p" :
  fermat ↔ ∀ (p : ℕ) [Fact p.Prime] (a : ZMod p), a ≠ 0 → a ^ (p - 1) = 1
  using fun _ _ _ h => ZMod.pow_card_sub_one_eq_one h
#expect_choice "Question 1: Field (ZMod 7)" : q1 = false
#expect_choice "Question 2: Fintype (ZMod 12)" : q2 = true
#expect_choice "Question 3: LinearOrder ℂ" : q3 = false
#expect_choice "Question 4: Inv ℕ" : q4 = false
#expect_choice "Question 5: Fintype (Fin 3 → Bool)" : q5 = true
#expect_choice "Question 6: DecidableEq ℝ" : q6 = true

#level_report
