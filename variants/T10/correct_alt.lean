open LeanCraftGame.Topology

def SubspaceOpen {α : Type*} (τ : MyTopology α) (A s : Set α) : Prop :=
  ∃ U, τ.IsOpen U ∧ ∀ x, x ∈ s ↔ x ∈ A ∧ x ∈ U

def subspaceTopology {α : Type*} (τ : TopologicalSpace α) (A : Set α) :
    TopologicalSpace A := TopologicalSpace.induced Subtype.val τ

def productTopology {α β : Type*} (τs : TopologicalSpace α) (τt : TopologicalSpace β) :
    TopologicalSpace (α × β) :=
  TopologicalSpace.induced Prod.fst τs ⊓ TopologicalSpace.induced Prod.snd τt

def FiniteBox {ι α : Type*} (S : Finset ι) (U : ι → Set α) : Set (ι → α) := {f | ∀ i, i ∈ S → f i ∈ U i}
