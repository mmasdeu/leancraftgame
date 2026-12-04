open LeanCraftGame.Topology

def SubspaceOpen {α : Type*} (τ : MyTopology α) (A s : Set α) : Prop :=
  ∃ U, τ.IsOpen U ∧ s = A ∩ U

def subspaceTopology {α : Type*} (τ : TopologicalSpace α) (A : Set α) :
    TopologicalSpace A := TopologicalSpace.induced (fun x : A => x.1) τ

def productTopology {α β : Type*} (τs : TopologicalSpace α) (τt : TopologicalSpace β) :
    TopologicalSpace (α × β) :=
  TopologicalSpace.induced Prod.fst τs ⊓ TopologicalSpace.induced Prod.snd τt

def FiniteBox {ι α : Type*} (S : Finset ι) (U : ι → Set α) : Set (ι → α) := {f | ∀ i ∈ S, f i ∈ U (Classical.choice ⟨i⟩)}
