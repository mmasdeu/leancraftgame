open LeanCraftGame.Topology

def SubspaceOpen {α : Type*} (τ : MyTopology α) (A s : Set α) : Prop :=
  ∃ U, τ.IsOpen U ∧ s = A ∩ U

def subspaceTopology {α : Type*} (τ : TopologicalSpace α) (A : Set α) :
    TopologicalSpace A := ⊤

def subsetA : Set (Fin 3) := {1, 2}

def openInA : Set (Fin 3) := {1}
