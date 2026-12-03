/- Hidden test battery for T2 Families of sets. -/
import LeanCraftGame.Referee
import LeanCraftGame.Topology.Finite
import LeanCraftGame.T2.Player

open LeanCraftGame.Topology.Finite

#no_sorry T2.ClosedUnderUnions
#no_sorry T2.ClosedUnderIntersections
#no_sorry T2.ClosedUnderBinaryIntersections
#no_sorry T2.interOnly
#no_sorry T2.unionOnly
#level_start "Families of sets"

#expect_true "union closure applies to every subfamily" unfolding T2.ClosedUnderUnions :
  ∀ {α : Type*} (C D : Set (Set α)), T2.ClosedUnderUnions C → D ⊆ C → ⋃₀ D ∈ C

#expect_false "the empty family is closed under unions is false" unfolding T2.ClosedUnderUnions :
  T2.ClosedUnderUnions (∅ : Set (Set Nat))

#expect_true "{∅, univ} is closed under unions" unfolding T2.ClosedUnderUnions :
  T2.ClosedUnderUnions ({∅, Set.univ} : Set (Set Nat))

#expect_true "intersection closure applies to every subfamily" unfolding T2.ClosedUnderIntersections :
  ∀ {α : Type*} (C D : Set (Set α)), T2.ClosedUnderIntersections C → D ⊆ C → ⋂₀ D ∈ C

#expect_false "the empty family is closed under intersections is false" unfolding T2.ClosedUnderIntersections :
  T2.ClosedUnderIntersections (∅ : Set (Set Nat))

#expect_true "{univ} is closed under intersections is true" unfolding T2.ClosedUnderIntersections :
  T2.ClosedUnderIntersections ({Set.univ} : Set (Set Nat))

#expect_true "binary intersection closure applies to every pair" unfolding T2.ClosedUnderBinaryIntersections :
  ∀ {α : Type*} (C : Set (Set α)) (s t : Set α),
    T2.ClosedUnderBinaryIntersections C → s ∈ C → t ∈ C → s ∩ t ∈ C

#expect_true "the empty family is closed under binary intersections is true" unfolding T2.ClosedUnderBinaryIntersections :
  T2.ClosedUnderBinaryIntersections (∅ : Set (Set Nat))

#expect_true "{∅, univ} is closed under binary intersections" unfolding T2.ClosedUnderBinaryIntersections :
  T2.ClosedUnderBinaryIntersections ({∅, Set.univ} : Set (Set Nat))

#expect_true "interOnly contains ∅ and the whole set" unfolding T2.interOnly :
  (∅ : Finset (Fin 3)) ∈ T2.interOnly ∧ (Finset.univ : Finset (Fin 3)) ∈ T2.interOnly

#expect_true "interOnly is closed under intersections" unfolding T2.interOnly badIntersection :
  badIntersection T2.interOnly = none

#expect_true "interOnly is not closed under unions" unfolding T2.interOnly badUnion :
  (badUnion T2.interOnly).isSome = true

#expect_true "unionOnly contains ∅ and the whole set" unfolding T2.unionOnly :
  (∅ : Finset (Fin 3)) ∈ T2.unionOnly ∧ (Finset.univ : Finset (Fin 3)) ∈ T2.unionOnly

#expect_true "unionOnly is closed under unions" unfolding T2.unionOnly badUnion :
  badUnion T2.unionOnly = none

#expect_true "unionOnly is not closed under intersections" unfolding T2.unionOnly badIntersection :
  (badIntersection T2.unionOnly).isSome = true

#level_report
