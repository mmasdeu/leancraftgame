/- Hidden test battery: Endomorphisms, matrices, dimension. -/
import LeanCraftGame.Referee
import LeanCraftGame.L36.Player

open L36

#no_sorry exists_eig
#no_sorry rotM
#no_sorry q1
#no_sorry q2
#no_sorry q3
#no_sorry q4
#level_start "Endomorphisms, matrices, dimension"

#expect_choice "Question 1: the entry `M 1 0`" : q1 = 2
#expect_choice "Question 2: the theorem without `[Nontrivial V]`" : q2 = false
#expect_choice "Question 3: the theorem over ℝ" : q3 = false
#expect_choice "Question 4: `finrank ℝ (ℕ → ℝ)`" : q4 = true

#expect_equiv "exists_eig states the theorem, with every hypothesis" :
  L36.exists_eig ↔ ∀ {V : Type} [AddCommGroup V] [Module ℂ V] [FiniteDimensional ℂ V]
    [Nontrivial V] (f : Module.End ℂ V), ∃ c : ℂ, f.HasEigenvalue c
  using fun f => Module.End.exists_eigenvalue f
#expect_true "rotM sends ![1, 0] to ![0, 1]" unfolding rotM : rotM.mulVec ![1, 0] = ![0, 1]
#expect_true "rotM sends ![0, 1] to ![-1, 0]" unfolding rotM : rotM.mulVec ![0, 1] = ![-1, 0]
#expect_true "rotM ^ 4 is the identity" unfolding rotM : rotM ^ 4 = 1

#level_report
