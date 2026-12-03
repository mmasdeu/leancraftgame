/- Hidden test battery for T10 Subspace topology. -/
import LeanCraftGame.Referee
import LeanCraftGame.Topology.Maps
import LeanCraftGame.T10.Player

open LeanCraftGame.Topology

/- Helper simp lemmas for the referee (not part of the player's task). -/
def t10_three : MyTopology (Fin 3) := particularPoint 0
theorem t10_exists_set_fin3 (P : Set (Fin 3) → Prop) :
    (∃ C, P C) ↔ P ∅ ∨ P {0} ∨ P {1} ∨ P {2} ∨ P {0, 1} ∨ P {0, 2} ∨ P {1, 2} ∨ P Set.univ := by
  refine ⟨fun ⟨C, hC⟩ => ?_, fun h => ?_⟩
  · have key : C = ∅ ∨ C = {0} ∨ C = {1} ∨ C = {2} ∨ C = {0, 1} ∨ C = {0, 2} ∨ C = {1, 2} ∨ C = Set.univ := by
      by_cases h0 : (0 : Fin 3) ∈ C <;> by_cases h1 : (1 : Fin 3) ∈ C <;> by_cases h2 : (2 : Fin 3) ∈ C
      · exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Set.ext fun x => by fin_cases x <;> simp_all)))))))
      · exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inl (Set.ext fun x => by fin_cases x <;> simp_all)))))
      · exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl (Set.ext fun x => by fin_cases x <;> simp_all))))))
      · exact Or.inr (Or.inl (Set.ext fun x => by fin_cases x <;> simp_all))
      · exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl (Set.ext fun x => by fin_cases x <;> simp_all)))))))
      · exact Or.inr (Or.inr (Or.inl (Set.ext fun x => by fin_cases x <;> simp_all)))
      · exact Or.inr (Or.inr (Or.inr (Or.inl (Set.ext fun x => by fin_cases x <;> simp_all))))
      · exact Or.inl (Set.ext fun x => by fin_cases x <;> simp_all)
    rcases key with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> simp [hC]
  · rcases h with h | h | h | h | h | h | h | h <;> exact ⟨_, h⟩
@[simp] theorem t10_particular_isOpen {α : Type*} (p : α) (s : Set α) :
    (particularPoint p).IsOpen s ↔ s = ∅ ∨ p ∈ s := Iff.rfl
attribute [-simp] Bool.univ_eq Bool.compl_singleton
attribute [simp] Set.ext_iff Fin.forall_fin_succ Fin.exists_fin_succ t10_exists_set_fin3

#no_sorry T10.SubspaceOpen
#no_sorry T10.subspaceTopology
#no_sorry T10.subsetA
#no_sorry T10.openInA
#level_start "Subspace topology"

#expect_true "{1} is open in the subspace {1,2} (but not in the whole space)" unfolding T10.SubspaceOpen t10_three :
  T10.SubspaceOpen t10_three {1, 2} {1}
#expect_true "{1,2} is open in the subspace {1,2}" unfolding T10.SubspaceOpen t10_three :
  T10.SubspaceOpen t10_three {1, 2} {1, 2}
#expect_true "{0} is open in the subspace {0,1}" unfolding T10.SubspaceOpen t10_three :
  T10.SubspaceOpen t10_three {0, 1} {0}
#expect_false "{1} is open in the subspace {0,1}" unfolding T10.SubspaceOpen t10_three :
  T10.SubspaceOpen t10_three {0, 1} {1}
#expect_false "{0,1} is open in the subspace {1,2} (it is not even a subset)" unfolding T10.SubspaceOpen t10_three :
  T10.SubspaceOpen t10_three {1, 2} {0, 1}

#expect_true "the subspace topology is the topology induced by the inclusion" unfolding T10.subspaceTopology T10.pullbackTopology :
  ∀ {α : Type*} (τ : TopologicalSpace α) (A : Set α),
    T10.subspaceTopology τ A = TopologicalSpace.induced (fun x : A => x.1) τ

#expect_true "openInA is a subset of subsetA" unfolding T10.openInA T10.subsetA :
  T10.openInA ⊆ T10.subsetA
#expect_true "openInA is open in the subspace subsetA" unfolding T10.SubspaceOpen T10.openInA T10.subsetA t10_three :
  T10.SubspaceOpen t10_three T10.subsetA T10.openInA
#expect_false "openInA is open in the whole space" unfolding T10.openInA t10_three :
  t10_three.IsOpen T10.openInA

#level_report
