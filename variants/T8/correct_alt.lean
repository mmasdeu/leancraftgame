open LeanCraftGame.Topology

def MyContinuous {α β : Type*} (τs : MyTopology α) (τt : MyTopology β)
    (f : α → β) : Prop :=
  ∀ s, τt.IsOpen s → τs.IsOpen {x | f x ∈ s}

def MyOpenMap {α β : Type*} (τs : MyTopology α) (τt : MyTopology β)
    (f : α → β) : Prop :=
  ∀ s, τs.IsOpen s → τt.IsOpen (f '' s)

def continuousNotOpen : Bool → Bool := fun _ => false

def openNotContinuous : Bool → Bool := fun b => !b
