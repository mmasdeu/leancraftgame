/- Hidden test battery: Stating theorems from a paper. -/
import LeanCraftGame.Referee
import LeanCraftGame.L7.Player

#no_sorry L7.amgm
#no_sorry L7.bernoulli
#no_sorry L7.abs_lt'
#no_sorry L7.abs_add_lt
#level_start "Stating theorems from a paper"

#expect_false "√(ab) ≤ (a + b) / 2 for all reals" :
  ∀ a b : ℝ, √(a * b) ≤ (a + b) / 2
#expect_equiv "amgm says √(ab) ≤ (a + b) / 2 for nonnegative reals" :
  L7.amgm ↔ ∀ a b : ℝ, 0 ≤ a → 0 ≤ b → √(a * b) ≤ (a + b) / 2
  using fun a b ha hb => by
    rw [show (a + b) / 2 = √(((a + b) / 2) ^ 2) from (Real.sqrt_sq (by linarith)).symm]
    exact Real.sqrt_le_sqrt (by nlinarith [sq_nonneg (a - b)])
#expect_equiv "bernoulli says (1 + x)ⁿ ≥ 1 + nx for x ≥ -1 and n ∈ ℕ" :
  L7.bernoulli ↔ ∀ (x : ℝ) (n : ℕ), -1 ≤ x → 1 + n * x ≤ (1 + x) ^ n
  using fun x n hx => one_add_mul_le_pow (by linarith) n
#expect_equiv "abs_lt' says |x| < y ↔ -y < x ∧ x < y" :
  L7.abs_lt' ↔ ∀ x y : ℝ, |x| < y ↔ -y < x ∧ x < y
  using fun x y => abs_lt
#expect_equiv "abs_add_lt says |a + b| < |a| + |b| when ab < 0" :
  L7.abs_add_lt ↔ ∀ a b : ℝ, a * b < 0 → |a + b| < |a| + |b|
  using fun a b h => by
    rcases lt_or_gt_of_ne (show a ≠ 0 by rintro rfl; simp at h) with ha | ha <;>
    rcases lt_or_gt_of_ne (show b ≠ 0 by rintro rfl; simp at h) with hb | hb
    · nlinarith
    · rw [abs_of_neg ha, abs_of_pos hb]; rw [abs_lt]; constructor <;> linarith
    · rw [abs_of_pos ha, abs_of_neg hb]; rw [abs_lt]; constructor <;> linarith
    · nlinarith

#level_report
