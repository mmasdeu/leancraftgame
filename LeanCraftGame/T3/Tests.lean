/- Hidden test battery for T3 Relations and partitions. -/
import LeanCraftGame.Referee
import LeanCraftGame.T3.Player

#no_sorry T3.MyReflexive
#no_sorry T3.MySymmetric
#no_sorry T3.MyTransitive
#no_sorry T3.MyEquivalence
#no_sorry T3.EquivClass
#no_sorry T3.SameBlock
#level_start "Relations and partitions"

#expect_true "≤ is reflexive" unfolding T3.MyReflexive :
  T3.MyReflexive (fun a b : Nat => a ≤ b)

#expect_false "≠ is reflexive is false" unfolding T3.MyReflexive :
  T3.MyReflexive (fun a b : Nat => a ≠ b)

#expect_true "≠ is symmetric is true" unfolding T3.MySymmetric :
  T3.MySymmetric (fun a b : Nat => a ≠ b)

#expect_false "≤ is not symmetric" unfolding T3.MySymmetric :
  T3.MySymmetric (fun a b : Nat => a ≤ b)

#expect_true "≤ is transitive" unfolding T3.MyTransitive :
  T3.MyTransitive (fun a b : Nat => a ≤ b)

#expect_false "≠ is transitive is false" unfolding T3.MyTransitive :
  T3.MyTransitive (fun a b : Nat => a ≠ b)

#expect_false "being at most 1 apart is transitive is false" unfolding T3.MyTransitive :
  T3.MyTransitive (fun a b : Fin 4 => a.val ≤ b.val + 1 ∧ b.val ≤ a.val + 1)

#expect_model "equality is an equivalence relation" :
  T3.MyEquivalence.mk (R := fun a b : Nat => a = b)

#expect_model "having the same remainder mod 3 is an equivalence relation" :
  T3.MyEquivalence.mk (R := fun a b : Nat => a % 3 = b % 3)

#expect_true "an equivalence class collects related elements" unfolding T3.EquivClass :
  ∀ {α : Type*} (R : α → α → Prop) (x y : α), y ∈ T3.EquivClass R x ↔ R x y

#expect_true "3 is in the class of 2 under ≤" unfolding T3.EquivClass :
  3 ∈ T3.EquivClass (fun a b : Nat => a ≤ b) 2

#expect_false "1 is in the class of 2 under ≤ is false" unfolding T3.EquivClass :
  1 ∈ T3.EquivClass (fun a b : Nat => a ≤ b) 2

#expect_true "7 is in the class of 1 mod 3 is true" unfolding T3.EquivClass :
  7 ∈ T3.EquivClass (fun a b : Nat => a % 3 = b % 3) 1

#expect_false "5 is in the class of 1 mod 3" unfolding T3.EquivClass :
  5 ∈ T3.EquivClass (fun a b : Nat => a % 3 = b % 3) 1

#expect_true "0 and 1 share a block of {{0, 1}, {2}}" unfolding T3.SameBlock :
  T3.SameBlock ({{0, 1}, {2}} : Set (Set (Fin 3))) 0 1

#expect_false "1 and 2 share a block of {{0, 1}, {2}} is false" unfolding T3.SameBlock :
  T3.SameBlock ({{0, 1}, {2}} : Set (Set (Fin 3))) 1 2

#expect_true "2 shares a block with itself" unfolding T3.SameBlock :
  T3.SameBlock ({{0, 1}, {2}} : Set (Set (Fin 3))) 2 2

#level_report
