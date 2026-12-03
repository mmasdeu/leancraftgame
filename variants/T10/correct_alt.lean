open LeanCraftGame.Topology

def SubspaceOpen {α : Type*} (τ : MyTopology α) (A s : Set α) : Prop :=
  ∃ U, τ.IsOpen U ∧ ∀ x, x ∈ s ↔ x ∈ A ∧ x ∈ U

def subspaceTopology {α : Type*} (τ : TopologicalSpace α) (A : Set α) :
    TopologicalSpace A := TopologicalSpace.induced Subtype.val τ

def subsetA : Set (Fin 3) := {2, 1}

def openInA : Set (Fin 3) := {2}
