/- Hidden test battery for the level "Structures". -/
import LeanCraftGame.Referee
import LeanCraftGame.L27.Player

open L27

#no_sorry GaussInt.mul
#no_sorry GaussInt.norm
#no_sorry q1
#level_start "Structures"

#expect_model "(1/2, 1/2, 0) is in the simplex" : StandardTwoSimplex.mk (1 / 2) (1 / 2) 0
#expect_model "(1/3, 1/3, 1/3) is in the simplex" : StandardTwoSimplex.mk (1 / 3) (1 / 3) (1 / 3)
#expect_model "(0, 0, 1) is in the simplex" : StandardTwoSimplex.mk 0 0 1
#expect_not_model "(1, 1, -1) is not in the simplex" : StandardTwoSimplex.mk 1 1 (-1)
#expect_not_model "(-1, 1, 1) is not in the simplex" : StandardTwoSimplex.mk (-1) 1 1
#expect_not_model "(1/2, 1/2, 1/2) is not in the simplex" : StandardTwoSimplex.mk (1 / 2) (1 / 2) (1 / 2)
#expect_not_model "(0, 0, 0) is not in the simplex" : StandardTwoSimplex.mk 0 0 0
#expect_true "i · i = -1" unfolding GaussInt.mul :
  (GaussInt.mul ⟨0, 1⟩ ⟨0, 1⟩).re = -1 ∧ (GaussInt.mul ⟨0, 1⟩ ⟨0, 1⟩).im = 0
#expect_true "(1 + 2i)(2 + 3i) = -4 + 7i" unfolding GaussInt.mul :
  (GaussInt.mul ⟨1, 2⟩ ⟨2, 3⟩).re = -4 ∧ (GaussInt.mul ⟨1, 2⟩ ⟨2, 3⟩).im = 7
#expect_true "(2 + i)(2 - i) = 5" unfolding GaussInt.mul :
  (GaussInt.mul ⟨2, 1⟩ ⟨2, -1⟩).re = 5 ∧ (GaussInt.mul ⟨2, 1⟩ ⟨2, -1⟩).im = 0
#expect_true "the norm of 3 + 4i is 25" unfolding GaussInt.norm : GaussInt.norm ⟨3, 4⟩ = 25
#expect_true "the norm of 1 - 2i is 5" unfolding GaussInt.norm : GaussInt.norm ⟨1, -2⟩ = 5
#expect_true "the norm is multiplicative (all parts in [-2, 2])" unfolding GaussInt.mul GaussInt.norm :
  ∀ a ∈ Finset.Icc (-2 : ℤ) 2, ∀ b ∈ Finset.Icc (-2 : ℤ) 2, ∀ c ∈ Finset.Icc (-2 : ℤ) 2, ∀ d ∈ Finset.Icc (-2 : ℤ) 2,
    (GaussInt.mul ⟨a, b⟩ ⟨c, d⟩).norm = (GaussInt.norm ⟨a, b⟩) * (GaussInt.norm ⟨c, d⟩)
#expect_choice "Question 1: what @[ext] adds" : q1 = 0

#level_report
