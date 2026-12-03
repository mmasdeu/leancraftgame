/- Hidden test battery for T9 Homeomorphisms. -/
import LeanCraftGame.Referee
import LeanCraftGame.Topology.Maps
import LeanCraftGame.T9.Player

open LeanCraftGame.Topology

/- Helper simp lemmas for the referee (not part of the player's task). -/
theorem t9_forall_set_bool (P : Set Bool → Prop) :
    (∀ C, P C) ↔ P ∅ ∧ P {false} ∧ P {true} ∧ P Set.univ := by
  refine ⟨fun h => ⟨h _, h _, h _, h _⟩, fun ⟨h1, h2, h3, h4⟩ C => ?_⟩
  by_cases ht : true ∈ C <;> by_cases hf : false ∈ C
  · have : C = Set.univ := Set.eq_univ_of_forall fun b => by cases b <;> assumption
    rwa [this]
  · have : C = {true} := Set.ext fun b => by cases b <;> simp_all
    rwa [this]
  · have : C = {false} := Set.ext fun b => by cases b <;> simp_all
    rwa [this]
  · have : C = ∅ := Set.ext fun b => by cases b <;> simp_all
    rwa [this]
@[simp] theorem t9_indiscrete_isOpen {α : Type*} (s : Set α) :
    (indiscrete α).IsOpen s ↔ s = ∅ ∨ s = Set.univ := Iff.rfl
@[simp] theorem t9_discrete_isOpen {α : Type*} (s : Set α) : (discrete α).IsOpen s := trivial
@[simp] theorem t9_sierpinski_isOpen (s : Set Bool) :
    sierpinski.IsOpen s ↔ s = ∅ ∨ s = {true} ∨ s = Set.univ := sierpinski_isOpen_iff s
@[simp] theorem t9_particular_isOpen {α : Type*} (p : α) (s : Set α) :
    (particularPoint p).IsOpen s ↔ s = ∅ ∨ p ∈ s := Iff.rfl
attribute [-simp] Bool.univ_eq Bool.compl_singleton
attribute [simp] Set.ext_iff Bool.forall_bool Set.eq_univ_iff_forall t9_forall_set_bool
attribute [simp] MyContinuous Function.LeftInverse Function.RightInverse

#no_sorry T9.MyHomeomorph
#no_sorry T9.badSource
#no_sorry T9.badTarget
#no_sorry T9.badMap
#no_sorry T9.badInv
#level_start "Bijective need not mean homeomorphic"

#expect_model "swapping the points of the discrete Bool is a homeomorphism" :
  T9.MyHomeomorph.mk (τs := discrete Bool) (τt := discrete Bool) (fun b => !b) (fun b => !b)
#expect_model "the identity of the indiscrete Bool is a homeomorphism" :
  T9.MyHomeomorph.mk (τs := indiscrete Bool) (τt := indiscrete Bool) id id
#expect_not_model "swapping the points of Sierpinski space is a homeomorphism" :
  T9.MyHomeomorph.mk (τs := sierpinski) (τt := sierpinski) (fun b => !b) (fun b => !b)
#expect_not_model "the identity from the discrete to the indiscrete Bool is a homeomorphism" :
  T9.MyHomeomorph.mk (τs := discrete Bool) (τt := indiscrete Bool) id id
#expect_not_model "the identity from the indiscrete to the discrete Bool is a homeomorphism" :
  T9.MyHomeomorph.mk (τs := indiscrete Bool) (τt := discrete Bool) id id
#expect_not_model "a map from a one-point space into Bool is a homeomorphism" :
  T9.MyHomeomorph.mk (τs := discrete Unit) (τt := discrete Bool) (fun _ => true) (fun _ => ())

#expect_true "badInv undoes badMap" unfolding T9.badMap T9.badInv :
  Function.LeftInverse T9.badInv T9.badMap
#expect_true "badMap undoes badInv" unfolding T9.badMap T9.badInv :
  Function.RightInverse T9.badInv T9.badMap
#expect_true "badMap is continuous" unfolding T9.badMap T9.badSource T9.badTarget MyContinuous :
  MyContinuous T9.badSource T9.badTarget T9.badMap
#expect_false "badInv is continuous" unfolding T9.badInv T9.badSource T9.badTarget MyContinuous :
  MyContinuous T9.badTarget T9.badSource T9.badInv

#level_report
