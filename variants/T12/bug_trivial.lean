open LeanCraftGame.Topology

def MyCompact {α : Type*} (τ : MyTopology α) : Prop :=
  True

def singletonCover : Set (Set Nat) := {s | ∃ n, s = {n}}
