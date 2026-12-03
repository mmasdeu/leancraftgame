/- Hidden test battery for T1 Sets and operations. -/
import LeanCraftGame.Referee
import LeanCraftGame.T1.Player

#no_sorry T1.MyDisjoint
#no_sorry T1.IsCover
#no_sorry T1.PreimagesPreserveOperations
#no_sorry T1.counterexampleMap
#no_sorry T1.counterexampleS
#no_sorry T1.counterexampleT
#level_start "Sets and operations"

#expect_true "a set is disjoint from its complement" unfolding T1.MyDisjoint :
  ∀ s : Set Nat, T1.MyDisjoint s sᶜ

#expect_true "the empty set is disjoint from every set" unfolding T1.MyDisjoint :
  ∀ s : Set Nat, T1.MyDisjoint ∅ s

#expect_true "{0, 1} and {2, 3} are disjoint" unfolding T1.MyDisjoint :
  T1.MyDisjoint ({0, 1} : Set Nat) {2, 3}

#expect_false "{0, 1} and {1} are different sets, but not disjoint" unfolding T1.MyDisjoint :
  T1.MyDisjoint ({0, 1} : Set Nat) {1}

#expect_true "{0, 1} is covered by {{0}, {1}} is true" unfolding T1.IsCover :
  T1.IsCover ({0, 1} : Set Nat) {{0}, {1}}

#expect_false "{0, 1, 2} is covered by {{0, 1}, {1}} is false" unfolding T1.IsCover :
  T1.IsCover ({0, 1, 2} : Set Nat) {{0, 1}, {1}}

#expect_true "a cover may be bigger than the set" unfolding T1.IsCover :
  T1.IsCover ({0} : Set Nat) {{0, 1, 2}}

#expect_true "the empty set is covered by every family" unfolding T1.IsCover :
  T1.IsCover (∅ : Set Nat) {{0}}

#expect_true "preimages preserve unions" unfolding T1.PreimagesPreserveOperations :
  ∀ {α β : Type*} (f : α → β), T1.PreimagesPreserveOperations f →
    ∀ s t : Set β, f ⁻¹' (s ∪ t) = (f ⁻¹' s) ∪ (f ⁻¹' t)

#expect_true "preimages preserve intersections" unfolding T1.PreimagesPreserveOperations :
  ∀ {α β : Type*} (f : α → β), T1.PreimagesPreserveOperations f →
    ∀ s t : Set β, f ⁻¹' (s ∩ t) = (f ⁻¹' s) ∩ (f ⁻¹' t)

#expect_true "n / 2 preserves unions and intersections under preimages" unfolding T1.PreimagesPreserveOperations :
  T1.PreimagesPreserveOperations (fun n : Nat => n / 2)

#expect_false "images under n / 2 preserve {0} ∩ {1} is false" :
  (fun n : Nat => n / 2) '' ({0} ∩ {1}) =
    ((fun n : Nat => n / 2) '' {0}) ∩ ((fun n : Nat => n / 2) '' {1})

#expect_true "preimages under n / 2 preserve {0} ∩ {1} is true" :
  (fun n : Nat => n / 2) ⁻¹' ({0} ∩ {1}) =
    ((fun n : Nat => n / 2) ⁻¹' {0}) ∩ ((fun n : Nat => n / 2) ⁻¹' {1})

#expect_true "your map and sets break the claim: the image of the intersection differs from the intersection of the images" unfolding T1.counterexampleMap T1.counterexampleS T1.counterexampleT :
  T1.counterexampleMap '' (T1.counterexampleS ∩ T1.counterexampleT) ≠
    T1.counterexampleMap '' T1.counterexampleS ∩ T1.counterexampleMap '' T1.counterexampleT

#level_report
