/- Hidden test battery for T6 Closed sets and closure. -/
import LeanCraftGame.Referee
import LeanCraftGame.Topology.Basic
import LeanCraftGame.T6.Player

open LeanCraftGame.Topology

/- Helper simp lemmas for the referee (not part of the player's task). -/
@[simp] theorem t6_indiscrete_isOpen {α : Type*} (s : Set α) :
    (indiscrete α).IsOpen s ↔ s = ∅ ∨ s = Set.univ := Iff.rfl
@[simp] theorem t6_discrete_isOpen {α : Type*} (s : Set α) : (discrete α).IsOpen s := trivial
theorem t6_true_ne_univ : ({true} : Set Bool) ≠ Set.univ := by
  intro h; have : false ∈ ({true} : Set Bool) := by rw [h]; trivial
  simp at this
theorem t6_false_ne_univ : ({false} : Set Bool) ≠ Set.univ := by
  intro h; have : true ∈ ({false} : Set Bool) := by rw [h]; trivial
  simp at this
theorem t6_forall_set_bool (P : Set Bool → Prop) :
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
theorem t6_exists_set_bool (P : Set Bool → Prop) :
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
attribute [-simp] Bool.univ_eq Bool.compl_singleton
attribute [simp] Set.ext_iff Bool.forall_bool Set.eq_univ_iff_forall MyTopology.isOpen_univ MyTopology.isOpen_empty
  t6_true_ne_univ t6_false_ne_univ t6_forall_set_bool t6_exists_set_bool

#no_sorry T6.MyClosed
#no_sorry T6.MyInterior
#no_sorry T6.MyClosure
#no_sorry T6.Dense
#no_sorry T6.Clopen
#level_start "Closed sets and closure"

#expect_true "{false} is closed in Sierpinski (its complement {true} is open)" unfolding T6.MyClosed sierpinski particularPoint :
  T6.MyClosed sierpinski {false}
#expect_false "{true} is closed in Sierpinski (it is open, not closed)" unfolding T6.MyClosed sierpinski particularPoint :
  T6.MyClosed sierpinski {true}
#expect_true "{true} is closed in the discrete topology" unfolding T6.MyClosed :
  T6.MyClosed (discrete Bool) {true}
#expect_false "{true} is closed in the indiscrete topology" unfolding T6.MyClosed :
  T6.MyClosed (indiscrete Bool) {true}
#expect_true "the empty set is closed in every topology" unfolding T6.MyClosed :
  ∀ {α : Type*} (τ : MyTopology α), T6.MyClosed τ ∅
#expect_true "the whole space is closed in every topology" unfolding T6.MyClosed :
  ∀ {α : Type*} (τ : MyTopology α), T6.MyClosed τ Set.univ

#expect_true "the interior of {true} in Sierpinski is {true}" unfolding T6.MyInterior T6.MyClosed sierpinski particularPoint :
  T6.MyInterior sierpinski {true} = {true}
#expect_true "the interior of {false} in Sierpinski is empty" unfolding T6.MyInterior T6.MyClosed sierpinski particularPoint :
  T6.MyInterior sierpinski {false} = ∅
#expect_true "the interior of {true} in the indiscrete topology is empty" unfolding T6.MyInterior T6.MyClosed :
  T6.MyInterior (indiscrete Bool) {true} = ∅

#expect_true "the closure of {true} in Sierpinski is everything" unfolding T6.MyClosure T6.MyClosed sierpinski particularPoint :
  T6.MyClosure sierpinski {true} = Set.univ
#expect_true "the closure of {false} in Sierpinski is {false}" unfolding T6.MyClosure T6.MyClosed sierpinski particularPoint :
  T6.MyClosure sierpinski {false} = {false}
#expect_true "the closure of {true} in the indiscrete topology is everything" unfolding T6.MyClosure T6.MyClosed :
  T6.MyClosure (indiscrete Bool) {true} = Set.univ
#expect_true "the closure of {true} in the discrete topology is {true}" unfolding T6.MyClosure T6.MyClosed :
  T6.MyClosure (discrete Bool) {true} = {true}

#expect_true "{true} is dense in Sierpinski" unfolding T6.Dense T6.MyClosure T6.MyClosed sierpinski particularPoint :
  T6.Dense sierpinski {true}
#expect_false "{false} is dense in Sierpinski" unfolding T6.Dense T6.MyClosure T6.MyClosed sierpinski particularPoint :
  T6.Dense sierpinski {false}
#expect_true "{true} is dense in the indiscrete topology" unfolding T6.Dense T6.MyClosure T6.MyClosed :
  T6.Dense (indiscrete Bool) {true}
#expect_false "{true} is dense in the discrete topology" unfolding T6.Dense T6.MyClosure T6.MyClosed :
  T6.Dense (discrete Bool) {true}

#expect_false "{true} is clopen in Sierpinski" unfolding T6.Clopen T6.MyClosed sierpinski particularPoint :
  T6.Clopen sierpinski {true}
#expect_false "{false} is clopen in Sierpinski" unfolding T6.Clopen T6.MyClosed sierpinski particularPoint :
  T6.Clopen sierpinski {false}
#expect_true "{true} is clopen in the discrete topology" unfolding T6.Clopen T6.MyClosed :
  T6.Clopen (discrete Bool) {true}
#expect_true "the empty set is clopen in the indiscrete topology" unfolding T6.Clopen T6.MyClosed :
  T6.Clopen (indiscrete Bool) ∅

#level_report
