/- Hidden test battery for Level 43: Audit: faithful to the paper? -/
import LeanCraftGame.Referee
import LeanCraftGame.L43.Player

open L43

-- `n ↦ n / 2` is monotone, not strictly: `0 / 2 = 1 / 2`
@[simp] theorem L43T.not_strictMono_half : ¬ StrictMono (fun n : ℕ => n / 2) := fun h => by
  have := h (show 0 < 1 by omega)
  simp at this

#no_sorry phi
#no_sorry ab
#no_sorry nOff
#no_sorry L43.geom
#no_sorry q1
#no_sorry q2
#no_sorry q3
#level_start "Audit: faithful to the paper?"

#expect_choice "Question 1: Bolzano–Weierstrass" : q1 = 2
#expect_choice "Question 2: the extreme value theorem" : q2 = 1
#expect_choice "Question 3: the telescoping sum" : q3 = 0

-- Evidence
#expect_true "phi: it is Monotone" unfolding phi :
  ∀ m n, m ≤ n → phi m ≤ phi n
#expect_true "phi: every sequence is constant along it, so converges" unfolding phi :
  ∀ n, phi n = phi 0
#expect_true "ab: Set.Icc ab.1 ab.2 is empty, so no c lies in it" unfolding ab :
  ∀ x : ℝ, ¬ (ab.1 ≤ x ∧ x ≤ ab.2)
#expect_true "nOff: the sum over Finset.range nOff is not nOff / (nOff + 1)" unfolding nOff :
  ∑ k ∈ Finset.range nOff, (1 : ℝ) / (k * (k + 1)) ≠ nOff / (nOff + 1)

#expect_true "Over ℕ, the sum of 1 / (k * (k + 1)) for k from 1 to 3 is 3 / 4" :
  ∑ k ∈ Finset.Icc 1 3, 1 / (k * (k + 1)) = 3 / 4
#expect_true "Set.Icc 1 0 is contained in Set.Ioo 5 6" :
  Set.Icc (1 : ℝ) 0 ⊆ Set.Ioo 5 6
#expect_false "The map n ↦ n / 2 on ℕ is StrictMono" :
  StrictMono (fun n : ℕ => n / 2)
#expect_false "The k = 0 term: the sum over Finset.range 1 is 1/2" :
  ∑ k ∈ Finset.range 1, (1 : ℝ) / (k * (k + 1)) = 1 / 2

-- The fourth theorem
#expect_equiv "geom says: for x ≠ 1, the sum of xᵏ for k from 0 to n" :
  L43.geom ↔ ∀ (x : ℝ) (n : ℕ), x ≠ 1 →
    ∑ k ∈ Finset.range (n + 1), x ^ k = (x ^ (n + 1) - 1) / (x - 1)
  using fun x n hx => geom_sum_eq hx (n + 1)

#level_report
