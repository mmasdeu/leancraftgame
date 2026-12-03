/- Hidden test battery for T14 Separation axioms. -/
import LeanCraftGame.Referee
import LeanCraftGame.Topology.Maps
import LeanCraftGame.T14.Player

open LeanCraftGame.Topology

#no_sorry T14.MyT0
#no_sorry T14.MyT1
#no_sorry T14.MyHausdorff
#level_start "Separation axioms"

#expect_true "T0 distinguishes points in at least one direction" unfolding T14.MyT0 :
  ∀ {α : Type*} (τ : MyTopology α), T14.MyT0 τ →
    ∀ x y : α, x ≠ y → ∃ U, τ.IsOpen U ∧ (x ∈ U ∧ y ∉ U ∨ y ∈ U ∧ x ∉ U)

#expect_true "T1 separates the first point from the second" unfolding T14.MyT1 :
  ∀ {α : Type*} (τ : MyTopology α), T14.MyT1 τ →
    ∀ x y : α, x ≠ y → ∃ U, τ.IsOpen U ∧ x ∈ U ∧ y ∉ U

#expect_true "Hausdorff gives disjoint neighbourhoods" unfolding T14.MyHausdorff :
  ∀ {α : Type*} (τ : MyTopology α), T14.MyHausdorff τ →
    ∀ x y : α, x ≠ y → ∃ U V, τ.IsOpen U ∧ τ.IsOpen V ∧ x ∈ U ∧ y ∈ V ∧ U ∩ V = ∅

#expect_false "MyT1 sierpinski is false (every open set containing false contains true)" unfolding T14.MyT1 sierpinski particularPoint :
  T14.MyT1 sierpinski
#expect_false "MyT0 (indiscrete (Fin 2)) is false (the open sets cannot tell the points apart)" unfolding T14.MyT0 indiscrete :
  T14.MyT0 (indiscrete (Fin 2))
#expect_false "MyHausdorff (indiscrete (Fin 2)) is false" unfolding T14.MyHausdorff indiscrete :
  T14.MyHausdorff (indiscrete (Fin 2))
#expect_true "MyHausdorff (indiscrete Unit) is true (a single point has no pair of different points)" unfolding T14.MyHausdorff indiscrete :
  T14.MyHausdorff (indiscrete Unit)
#expect_true "MyT1 (discrete (Fin 2)) is true" unfolding T14.MyT1 discrete :
  T14.MyT1 (discrete (Fin 2))

#level_report
