/- Hidden test battery for T5 Standard examples. -/
import LeanCraftGame.Referee
import LeanCraftGame.Topology.Basic
import LeanCraftGame.T5.Player

open LeanCraftGame.Topology

#no_sorry T5.discreteOnNat
#no_sorry T5.indiscreteOnNat
#no_sorry T5.sierpinskiSpace
#no_sorry T5.particularPointAtZero
#no_sorry T5.cofiniteOnNat
#level_start "Standard examples of topologies"

#expect_true "discrete opens every set" unfolding T5.discreteOnNat discrete :
  ∀ s : Set Nat, T5.discreteOnNat.IsOpen s

#expect_true "indiscrete opens the empty set" unfolding T5.indiscreteOnNat indiscrete :
  T5.indiscreteOnNat.IsOpen ∅

#expect_true "indiscrete opens the universal set" unfolding T5.indiscreteOnNat indiscrete :
  T5.indiscreteOnNat.IsOpen Set.univ

#expect_false "{0} is open in the indiscrete topology on ℕ is false" unfolding T5.indiscreteOnNat indiscrete :
  T5.indiscreteOnNat.IsOpen {0}

#expect_true "{true} is open in Sierpinski space is true" unfolding T5.sierpinskiSpace sierpinski particularPoint :
  T5.sierpinskiSpace.IsOpen {true}

#expect_false "{false} is open in Sierpinski space is false" unfolding T5.sierpinskiSpace sierpinski particularPoint :
  T5.sierpinskiSpace.IsOpen {false}

#expect_true "{0, 1} is open in the particular-point topology at 0" unfolding T5.particularPointAtZero particularPoint :
  T5.particularPointAtZero.IsOpen {0, 1}

#expect_false "{1} is open in the particular-point topology at 0 is false" unfolding T5.particularPointAtZero particularPoint :
  T5.particularPointAtZero.IsOpen {1}

#expect_true "a cofinite complement is open is true" unfolding T5.cofiniteOnNat cofinite :
  T5.cofiniteOnNat.IsOpen {n : Nat | n ≠ 0}

#expect_true "the empty set is open in the cofinite topology" unfolding T5.cofiniteOnNat cofinite :
  T5.cofiniteOnNat.IsOpen ∅

#level_report
