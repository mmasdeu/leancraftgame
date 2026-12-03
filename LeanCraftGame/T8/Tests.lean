/- Hidden test battery for T8 Continuous maps. -/
import LeanCraftGame.Referee
import LeanCraftGame.Topology.Maps
import LeanCraftGame.T8.Player

open LeanCraftGame.Topology

/- Helper simp lemmas for the referee (not part of the player's task). -/
theorem t8_forall_set_bool (P : Set Bool → Prop) :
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
theorem t8_exists_set_bool (P : Set Bool → Prop) :
    (∃ C, P C) ↔ P ∅ ∨ P {false} ∨ P {true} ∨ P Set.univ := by
  refine ⟨fun ⟨C, hC⟩ => ?_, fun h => ?_⟩
  · by_cases ht : true ∈ C <;> by_cases hf : false ∈ C
    · have : C = Set.univ := Set.eq_univ_of_forall fun b => by cases b <;> assumption
      exact Or.inr (Or.inr (Or.inr (this ▸ hC)))
    · have : C = {true} := Set.ext fun b => by cases b <;> simp_all
      exact Or.inr (Or.inr (Or.inl (this ▸ hC)))
    · have : C = {false} := Set.ext fun b => by cases b <;> simp_all
      exact Or.inr (Or.inl (this ▸ hC))
    · have : C = ∅ := Set.ext fun b => by cases b <;> simp_all
      exact Or.inl (this ▸ hC)
  · rcases h with h | h | h | h <;> exact ⟨_, h⟩
@[simp] theorem t8_indiscrete_isOpen {α : Type*} (s : Set α) :
    (indiscrete α).IsOpen s ↔ s = ∅ ∨ s = Set.univ := Iff.rfl
@[simp] theorem t8_discrete_isOpen {α : Type*} (s : Set α) : (discrete α).IsOpen s := trivial
@[simp] theorem t8_sierpinski_isOpen (s : Set Bool) :
    sierpinski.IsOpen s ↔ s = ∅ ∨ s = {true} ∨ s = Set.univ := sierpinski_isOpen_iff s
attribute [-simp] Bool.univ_eq Bool.compl_singleton
attribute [simp] Set.ext_iff Bool.forall_bool Set.eq_univ_iff_forall t8_forall_set_bool t8_exists_set_bool Set.preimage_const

#no_sorry T8.MyContinuous
#no_sorry T8.MyOpenMap
#no_sorry T8.continuousNotOpen
#no_sorry T8.openNotContinuous
#level_start "Continuous maps"

#expect_true "the identity map is continuous (any topology)" unfolding T8.MyContinuous :
  ∀ {α : Type*} (τ : MyTopology α), T8.MyContinuous τ τ id

#expect_true "the identity from the discrete topology to Sierpinski is continuous" unfolding T8.MyContinuous :
  T8.MyContinuous (discrete Bool) sierpinski id
#expect_false "the identity from Sierpinski to the discrete topology is continuous" unfolding T8.MyContinuous :
  T8.MyContinuous sierpinski (discrete Bool) id
#expect_true "the identity from Sierpinski to the indiscrete topology is continuous" unfolding T8.MyContinuous :
  T8.MyContinuous sierpinski (indiscrete Bool) id
#expect_false "the identity from the indiscrete topology to Sierpinski is continuous" unfolding T8.MyContinuous :
  T8.MyContinuous (indiscrete Bool) sierpinski id
#expect_false "swapping true and false on Sierpinski is continuous" unfolding T8.MyContinuous :
  T8.MyContinuous sierpinski sierpinski (fun b => !b)
#expect_true "a constant map from Sierpinski to Sierpinski is continuous" unfolding T8.MyContinuous :
  T8.MyContinuous sierpinski sierpinski (fun _ => false)

#expect_false "the identity from the discrete topology to Sierpinski is an open map" unfolding T8.MyOpenMap :
  T8.MyOpenMap (discrete Bool) sierpinski id
#expect_true "the identity from Sierpinski to the discrete topology is an open map" unfolding T8.MyOpenMap :
  T8.MyOpenMap sierpinski (discrete Bool) id
#expect_false "a constant map from Sierpinski to Sierpinski is an open map" unfolding T8.MyOpenMap :
  T8.MyOpenMap sierpinski sierpinski (fun _ => false)

#expect_true "continuousNotOpen is continuous from the discrete topology to Sierpinski" unfolding T8.MyContinuous T8.continuousNotOpen :
  T8.MyContinuous (discrete Bool) sierpinski T8.continuousNotOpen
#expect_false "continuousNotOpen is an open map from the discrete topology to Sierpinski" unfolding T8.MyOpenMap T8.continuousNotOpen :
  T8.MyOpenMap (discrete Bool) sierpinski T8.continuousNotOpen
#expect_true "continuousNotOpen sends some point to false (so an open set has image {false})" unfolding T8.continuousNotOpen :
  ∃ x, T8.continuousNotOpen x = false
#expect_true "openNotContinuous is an open map from Sierpinski to the discrete topology" unfolding T8.MyOpenMap T8.openNotContinuous :
  T8.MyOpenMap sierpinski (discrete Bool) T8.openNotContinuous
#expect_false "openNotContinuous is continuous from Sierpinski to the discrete topology" unfolding T8.MyContinuous T8.openNotContinuous :
  T8.MyContinuous sierpinski (discrete Bool) T8.openNotContinuous
#expect_true "openNotContinuous takes different values at true and false (a constant map is continuous)" unfolding T8.openNotContinuous :
  T8.openNotContinuous true ≠ T8.openNotContinuous false

#level_report
