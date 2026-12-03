open LeanCraftGame.Topology

def MyConnected {α : Type*} (τ : MyTopology α) : Prop :=
  True

def HasNontrivialClopen {α : Type*} (τ : MyTopology α) : Prop :=
  ∃ U : Set α, τ.IsOpen U ∧ τ.IsOpen Uᶜ ∧ U ≠ ∅ ∧ U ≠ Set.univ
