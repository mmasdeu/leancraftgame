def productTopology {α β : Type*} (τs : TopologicalSpace α) (τt : TopologicalSpace β) :
    TopologicalSpace (α × β) :=
  TopologicalSpace.induced Prod.fst τs ⊓ TopologicalSpace.induced Prod.snd τt

def Cylinder {ι α : Type*} (i : ι) (U : Set α) : Set (ι → α) := {f | f i ∈ U}

def FiniteBox {ι α : Type*} (S : Finset ι) (U : ι → Set α) : Set (ι → α) := {f | ∀ i ∈ S, ∀ j, f i ∈ U j}

def Box {ι α : Type*} (U : ι → Set α) : Set (ι → α) := {f | ∀ i, f i ∈ U i}
