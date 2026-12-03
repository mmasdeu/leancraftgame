/- Hidden test battery for T12 Compactness. -/
import LeanCraftGame.Referee
import LeanCraftGame.Topology.Maps
import LeanCraftGame.T12.Player

open LeanCraftGame.Topology

#no_sorry T12.MyCompact
#no_sorry T12.singletonCover
#level_start "Compactness"

#expect_true "compactness returns a finite subcover" unfolding T12.MyCompact :
  ∀ {α : Type*} (τ : MyTopology α), T12.MyCompact τ →
    ∀ C : Set (Set α), (∀ s ∈ C, τ.IsOpen s) → (⋃₀ C) = Set.univ →
      ∃ F : Finset (Set α), (↑F : Set (Set α)) ⊆ C ∧ (⋃₀ (↑F : Set (Set α))) = Set.univ

#expect_true "a finite subcover for every open cover makes the space compact" unfolding T12.MyCompact :
  ∀ {α : Type*} (τ : MyTopology α),
    (∀ C : Set (Set α), (∀ s ∈ C, τ.IsOpen s) → (⋃₀ C) = Set.univ →
      ∃ F : Finset (Set α), (↑F : Set (Set α)) ⊆ C ∧ (⋃₀ (↑F : Set (Set α))) = Set.univ) →
    T12.MyCompact τ

#expect_true "{7} ∈ singletonCover is true" unfolding T12.singletonCover :
  ({7} : Set Nat) ∈ T12.singletonCover
#expect_false "∅ ∈ singletonCover is false (a one-point set has a point)" unfolding T12.singletonCover :
  (∅ : Set Nat) ∈ T12.singletonCover

#level_report
