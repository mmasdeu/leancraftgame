/- Hidden test battery for T1 Sets and families. -/
import LeanCraftGame.Referee
import LeanCraftGame.T1.Player

#no_sorry T1.IsCover
#no_sorry T1.ClosedUnderUnions
#no_sorry T1.ClosedUnderBinaryIntersections
#no_sorry T1.counterexampleMap
#level_start "Sets and families"

#expect_true "{0, 1} is covered by {{0}, {1}} is true" unfolding T1.IsCover :
  T1.IsCover ({0, 1} : Set Nat) {{0}, {1}}

#expect_false "{0, 1, 2} is covered by {{0, 1}, {1}} is false" unfolding T1.IsCover :
  T1.IsCover ({0, 1, 2} : Set Nat) {{0, 1}, {1}}

#expect_true "a cover may be bigger than the set" unfolding T1.IsCover :
  T1.IsCover ({0} : Set Nat) {{0, 1, 2}}

#expect_true "the empty set is covered by every family" unfolding T1.IsCover :
  T1.IsCover (∅ : Set Nat) {{0}}

#expect_true "union closure applies to every subfamily" unfolding T1.ClosedUnderUnions :
  ∀ {α : Type*} (C D : Set (Set α)), T1.ClosedUnderUnions C → D ⊆ C → ⋃₀ D ∈ C

#expect_false "the empty family is closed under unions is false" unfolding T1.ClosedUnderUnions :
  T1.ClosedUnderUnions (∅ : Set (Set Nat))

#expect_true "{∅, univ} is closed under unions" unfolding T1.ClosedUnderUnions :
  T1.ClosedUnderUnions ({∅, Set.univ} : Set (Set Nat))

#expect_true "binary intersection closure applies to every pair" unfolding T1.ClosedUnderBinaryIntersections :
  ∀ {α : Type*} (C : Set (Set α)) (s t : Set α),
    T1.ClosedUnderBinaryIntersections C → s ∈ C → t ∈ C → s ∩ t ∈ C

#expect_true "the empty family is closed under binary intersections is true" unfolding T1.ClosedUnderBinaryIntersections :
  T1.ClosedUnderBinaryIntersections (∅ : Set (Set Nat))

#expect_true "{∅, univ} is closed under binary intersections" unfolding T1.ClosedUnderBinaryIntersections :
  T1.ClosedUnderBinaryIntersections ({∅, Set.univ} : Set (Set Nat))

#expect_true "your map breaks the claim: the image of {true} ∩ {false} differs from the intersection of the images" unfolding T1.counterexampleMap :
  T1.counterexampleMap '' (({true} : Set Bool) ∩ {false}) ≠
    T1.counterexampleMap '' {true} ∩ T1.counterexampleMap '' {false}

#level_report
