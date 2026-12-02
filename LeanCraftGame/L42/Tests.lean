/- Hidden test battery for Level 42: Audit: true for the wrong reason. -/
import LeanCraftGame.Referee
import LeanCraftGame.L42.Player

open L42

-- Mathlib's square root as a real power, for the referee
@[simp] theorem L42T.rpow_half (x : ℝ) : x ^ (1/2 : ℝ) = √x := (Real.sqrt_eq_rpow x).symm
@[simp] theorem L42T.rpow_half' (x : ℝ) : x ^ (2⁻¹ : ℝ) = √x := by
  rw [← one_div]; exact (Real.sqrt_eq_rpow x).symm

#no_sorry BoundedOn
#no_sorry missed
#no_sorry q1
#no_sorry q2
#no_sorry q3
#no_sorry q4
#no_sorry q5
#no_sorry q6
#no_sorry q7
#no_sorry q8
#no_sorry q9
#no_sorry q10
#level_start "Audit: true for the wrong reason"

-- BoundedOn in toy worlds
#expect_true "BoundedOn: x ↦ x is bounded on [0, 1]" unfolding BoundedOn :
  BoundedOn (fun x => x) (Set.Icc 0 1)
#expect_false "BoundedOn: x ↦ x is not bounded on [0, ∞)" unfolding BoundedOn :
  BoundedOn (fun x => x) (Set.Ici 0)
#expect_false "BoundedOn: x ↦ -x is not bounded on [0, ∞)" unfolding BoundedOn :
  BoundedOn (fun x => -x) (Set.Ici 0)

-- The number ai_F leaves out
#expect_true "missed: the claim of ai_F covers it (even, from 4 to 100)" unfolding missed :
  4 ≤ missed ∧ missed ≤ 100 ∧ missed % 2 = 0
#expect_true "missed: ai_F doesn't cover it" unfolding missed :
  missed ∉ Finset.range 100

-- Conventions behind the file
#expect_false "∀ x : ℕ, x / 2 < x" : ∀ x : ℕ, x / 2 < x
#expect_true "(2 : ℝ) ^ (1/2 : ℝ) = √2" : (2 : ℝ) ^ (1/2 : ℝ) = √2
#expect_false "100 ∈ Finset.range 100" : 100 ∈ Finset.range 100
#expect_true "(4 : ℝ) ^ (1/2) = 1" : (4 : ℝ) ^ (1/2) = 1

-- The audit
#expect_choice "Audit A: 0 < x < 1 gives x² < x" : q1 = false
#expect_choice "Audit B: continuous on [0, 1] means bounded" : q2 = false
#expect_choice "Audit C: Fermat's derivative test" : q3 = true
#expect_choice "Audit D: zero derivative means constant" : q4 = false
#expect_choice "Audit E: √x ≤ x for x ≥ 1" : q5 = false
#expect_choice "Audit F: Goldbach from 4 to 100" : q6 = false
#expect_choice "Audit G: what Lean read" : q7 = 1
#expect_choice "Audit H: √(x²) = |x|" : q8 = true
#expect_choice "Audit I: the sum of the first n odd numbers" : q9 = true
#expect_choice "Which proofs go back" : q10 = 2

#level_report
