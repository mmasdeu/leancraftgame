open LeanCraftGame.Topology

def SubspaceOpen {α : Type*} (τ : MyTopology α) (A s : Set α) : Prop :=
  s ⊆ A ∧ ∃ U, τ.IsOpen U ∧ s ⊆ U

def subspaceTopology {α : Type*} (τ : TopologicalSpace α) (A : Set α) :
    TopologicalSpace A := TopologicalSpace.induced (fun x : A => x.1) τ

def subsetA : Set (Fin 3) := {1, 2}

def openInA : Set (Fin 3) := {1}
