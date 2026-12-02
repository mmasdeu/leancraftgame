/- Hidden test battery: Integrals and measures. -/
import LeanCraftGame.Referee
import LeanCraftGame.L41.Player

#no_sorry L41.I2
#no_sorry L41.vol
#no_sorry L41.ftc
#no_sorry L41.q1
#no_sorry L41.q2
#level_start "Integrals and measures"

@[simp] theorem L41T.int_Icc : ∫ x in Set.Icc (0:ℝ) 1, x = 1 / 2 := by
  rw [MeasureTheory.integral_Icc_eq_integral_Ioc, ← intervalIntegral.integral_of_le zero_le_one]
  simp <;> norm_num

#expect_false "In Mathlib, ∫ x in (1:ℝ)..0, x = ∫ x in Set.Icc (0:ℝ) 1, x" :
  ∫ x in (1:ℝ)..0, x = ∫ x in Set.Icc (0:ℝ) 1, x
#expect_true "In Mathlib, volume (Set.Icc 0 1) = volume (Set.Ioo 0 1)" :
  MeasureTheory.volume (Set.Icc (0:ℝ) 1) = MeasureTheory.volume (Set.Ioo (0:ℝ) 1)
#expect_true "In Mathlib, (volume (Set.Ici 0)).toReal = 0" :
  (MeasureTheory.volume (Set.Ici (0:ℝ))).toReal = 0
#expect_false "In Mathlib, ∫ x in (1:ℝ)..0, x = 1 / 2" :
  ∫ x in (1:ℝ)..0, x = 1 / 2
#expect_true "I2 is the integral of x² from 0 to 1" unfolding L41.I2 :
  L41.I2 = 1 / 3
#expect_true "vol is the length of [0, 2]" unfolding L41.vol :
  L41.vol = 2
#expect_equiv "ftc is the fundamental theorem of calculus" :
  L41.ftc ↔ ∀ (f f' : ℝ → ℝ) (a b : ℝ), (∀ x ∈ Set.uIcc a b, HasDerivAt f (f' x) x) →
    IntervalIntegrable f' MeasureTheory.volume a b → ∫ y in a..b, f' y = f b - f a
  using fun _ _ _ _ => intervalIntegral.integral_eq_sub_of_hasDerivAt
#expect_choice "Question 1: the integral of 1 / x from 0 to 1" : L41.q1 = true
#expect_choice "Question 2: what ∀ᵐ means" : L41.q2 = 1

#level_report
