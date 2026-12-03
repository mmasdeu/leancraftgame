open LeanCraftGame.Topology

def MyCompact {α : Type*} (τ : MyTopology α) : Prop :=
  ∀ C : Set (Set α), (∀ s ∈ C, τ.IsOpen s) → (⋃₀ C) = Set.univ →
    ∃ F : Set (Set α), F ⊆ C ∧ (⋃₀ F) = Set.univ

def singletonCover : Set (Set Nat) := {s | ∃ n, s = {n}}
