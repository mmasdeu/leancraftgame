/- Hidden test battery: Junk values and missing hypotheses. -/
import LeanCraftGame.Referee
import LeanCraftGame.L9.Player

open L9

/-- A counterexample to `s1`. -/
def Breaks1 : Option (ℕ × ℕ) → Prop
  | some (a, b) => (a - b) ^ 2 ≠ a ^ 2 - 2 * a * b + b ^ 2
  | none => False
def Breaks2 : Option (ℝ × ℝ) → Prop
  | some (x, y) => x / y * y ≠ x
  | none => False
/-- `Real.log y ≠ 0` (Mathlib's `Real.log_eq_zero`), in a form the referee can decide. -/
def LogNonzero (y : ℝ) : Prop := y ≠ 0 ∧ y ≠ 1 ∧ y ≠ -1
/-- A counterexample to `s4`, in a form the referee can decide (`breaks4_iff` below). -/
def Breaks4 : Option (ℝ × ℝ) → Prop
  | some (x, y) => (x = 0 ∧ LogNonzero y) ∨ (y = 0 ∧ LogNonzero x)
  | none => False
/-- `Breaks4` says exactly that the pair is a counterexample to `s4`. -/
theorem breaks4_iff (x y : ℝ) :
    Breaks4 (some (x, y)) ↔ Real.log (x * y) ≠ Real.log x + Real.log y := by
  simp only [Breaks4, LogNonzero]
  by_cases hx : x = 0
  · subst hx
    simp only [zero_mul, Real.log_zero, zero_add, ne_eq, eq_comm (a := (0:ℝ)), Real.log_eq_zero]
    tauto
  by_cases hy : y = 0
  · subst hy
    simp only [mul_zero, Real.log_zero, add_zero, ne_eq, eq_comm (a := (0:ℝ)), Real.log_eq_zero]
    tauto
  simp [hx, hy, Real.log_mul hx hy]

#no_sorry c1
#no_sorry c2
#no_sorry c3
#no_sorry c4
#no_sorry c5
#no_sorry s2_fixed
#no_sorry s4_fixed
#level_start "Junk values and missing hypotheses"

#expect_false "√(-1) · √(-1) = -1" : √(-1 : ℝ) * √(-1) = -1
#expect_false "√(x²) = x for all reals" :
  ∀ x : ℝ, √(x ^ 2) = x
#expect_true "log (x²) = 2 log x for all reals" :
  ∀ x : ℝ, Real.log (x ^ 2) = 2 * Real.log x
#expect_true "s1: your verdict and counterexample" unfolding c1 Breaks1 : Breaks1 c1
#expect_true "s2: your verdict and counterexample" unfolding c2 Breaks2 : Breaks2 c2
#expect_true "s3: your verdict" unfolding c3 : c3 = none
#expect_true "s4: your verdict and counterexample" unfolding c4 Breaks4 LogNonzero : Breaks4 c4
#expect_true "s5: your verdict" unfolding c5 : c5 = none
#expect_equiv "Part B: s2, repaired with the weakest hypothesis" :
  L9.s2_fixed ↔ ∀ x y : ℝ, y ≠ 0 → x / y * y = x
  using fun x y h => div_mul_cancel₀ x h
#expect_equiv "Part B: s4, repaired with the weakest hypotheses" :
  L9.s4_fixed ↔ ∀ x y : ℝ, x ≠ 0 → y ≠ 0 → Real.log (x * y) = Real.log x + Real.log y
  using fun x y hx hy => Real.log_mul hx hy

#level_report
