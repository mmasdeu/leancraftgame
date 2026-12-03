open LeanCraftGame.Topology

structure MyHomeomorph {α β : Type*} (τs : MyTopology α) (τt : MyTopology β) where
  toFun : α → β
  invFun : β → α
  left_inv : Function.LeftInverse invFun toFun
  right_inv : Function.RightInverse invFun toFun
  continuous_toFun : MyContinuous τs τt toFun
  continuous_invFun : MyContinuous τt τs invFun

def badSource : MyTopology Bool := discrete Bool

def badTarget : MyTopology Bool := indiscrete Bool

def badMap : Bool → Bool := fun _ => true

def badInv : Bool → Bool := id
