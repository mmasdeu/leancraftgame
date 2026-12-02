/- Hidden test battery for the level "Big operators and casts". -/
import LeanCraftGame.Referee
import LeanCraftGame.L25.Player

namespace L25Ref
theorem gauss_formula (n : ℕ) : ∑ i ∈ Finset.range (n + 1), i = n * (n + 1) / 2 := by
  rw [Finset.sum_range_id]; simp [Nat.mul_comm]
theorem odd_sum (n : ℕ) : ∑ i ∈ Finset.range n, (2 * (i : ℤ) - 1) = (n : ℤ) ^ 2 - 2 * n := by
  induction n with
  | zero => simp
  | succ n ih => rw [Finset.sum_range_succ, ih]; push_cast; ring
end L25Ref

#no_sorry L25.H
#no_sorry L25.pairsLt
#no_sorry L25.gauss_formula
#no_sorry L25.odd_sum
#no_sorry L25.q1
#level_start "Big operators and casts"

#expect_true "Sam's samH 3 is 1" unfolding L25.samH : L25.samH 3 = 1
#expect_false "sum of i + 1 over range 4" : ∑ i ∈ Finset.range 4, i + 1 = 10
#expect_true "product over range 4" : ∏ i ∈ Finset.range 4, i = 0
#expect_true "H 1 = 1" unfolding L25.H : L25.H 1 = 1
#expect_true "H 3 = 11/6" unfolding L25.H : L25.H 3 = 11 / 6
#expect_true "H 4 = 25/12" unfolding L25.H : L25.H 4 = 25 / 12
#expect_true "pairsLt 4 = 6" unfolding L25.pairsLt : L25.pairsLt 4 = 6
#expect_true "pairsLt 1 = 0" unfolding L25.pairsLt : L25.pairsLt 1 = 0
#expect_equiv "gauss_formula is Gauss's formula" :
  L25.gauss_formula ↔ ∀ n : ℕ, ∑ i ∈ Finset.range (n + 1), i = n * (n + 1) / 2
  using L25Ref.gauss_formula
#expect_equiv "odd_sum is the identity, in ℤ" :
  L25.odd_sum ↔ ∀ n : ℕ, ∑ i ∈ Finset.range n, (2 * (i : ℤ) - 1) = (n : ℤ) ^ 2 - 2 * n
  using L25Ref.odd_sum
#expect_choice "Question 1: where n - 1 is computed" : L25.q1 = 0

#level_report
