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
def Breaks4 : Option (ℝ × ℝ) → Prop
  | some (x, y) => Real.log (x * y) ≠ Real.log x + Real.log y
  | none => False

#no_sorry c1
#no_sorry c2
#no_sorry c3
#no_sorry c4
#no_sorry c5
#no_sorry s2_fixed
#no_sorry s4_fixed
#level_start "Junk values and missing hypotheses"

#expect_false "√(-1) · √(-1) = -1" : √(-1 : ℝ) * √(-1) = -1
#expect_true "s1: your verdict and counterexample" unfolding c1 Breaks1 : Breaks1 c1
#expect_true "s2: your verdict and counterexample" unfolding c2 Breaks2 : Breaks2 c2
#expect_true "s3: your verdict" unfolding c3 : c3 = none
#expect_true "s4: your verdict and counterexample" unfolding c4 Breaks4 : Breaks4 c4
#expect_true "s5: your verdict" unfolding c5 : c5 = none
#expect_equiv "Part B: s2, repaired with the weakest hypothesis" :
  L9.s2_fixed ↔ ∀ x y : ℝ, y ≠ 0 → x / y * y = x
  using fun x y h => div_mul_cancel₀ x h
#expect_equiv "Part B: s4, repaired with the weakest hypotheses" :
  L9.s4_fixed ↔ ∀ x y : ℝ, x ≠ 0 → y ≠ 0 → Real.log (x * y) = Real.log x + Real.log y
  using fun x y hx hy => Real.log_mul hx hy

#level_report
