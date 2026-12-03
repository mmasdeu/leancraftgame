open LeanCraftGame.Topology

def MyClosed {α : Type*} (τ : MyTopology α) (s : Set α) : Prop := τ.IsOpen sᶜ

def MyInterior {α : Type*} (τ : MyTopology α) (s : Set α) : Set α :=
  {x | ∃ U, τ.IsOpen U ∧ x ∈ U ∧ U ⊆ s}

def MyClosure {α : Type*} (τ : MyTopology α) (s : Set α) : Set α :=
  {x | ∀ C, MyClosed τ C → s ⊆ C → x ∈ C}

def Dense {α : Type*} (τ : MyTopology α) (s : Set α) : Prop := MyClosure τ s = Set.univ

def Clopen {α : Type*} (τ : MyTopology α) (s : Set α) : Prop := MyClosed τ s ∧ τ.IsOpen s
