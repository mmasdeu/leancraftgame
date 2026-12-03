open LeanCraftGame.Topology

def discreteOnNat : MyTopology Nat := discrete Nat

def indiscreteOnNat : MyTopology Nat := indiscrete Nat

def sierpinskiSpace : MyTopology Bool := indiscrete Bool

def particularPointAtZero : MyTopology Nat := particularPoint 0

def cofiniteOnNat : MyTopology Nat := cofinite Nat
