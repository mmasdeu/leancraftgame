/-
# Bijective need not mean homeomorphic

A **homeomorphism** is a bijection whose inverse is continuous as well: the two
spaces have the same open sets, up to renaming the points. In Lean it is
a structure with the map `toFun`, a map `invFun` going back, the two laws that
make them inverse to each other, and two continuity conditions.

* `Function.LeftInverse g f` means `∀ x, g (f x) = x` (`g` undoes `f`);
* `Function.RightInverse g f` means `∀ y, f (g y) = y` (`f` undoes `g`).

Take Sierpiński space and swap its two points with `not`. The swap is a
bijection, and it is its own inverse. It is still not continuous, because
`not ⁻¹' {true} = {false}`, and `{false}` is not open in Sierpiński space.
So this swap is no homeomorphism, but it is not the example you need below,
since you need a map that *is* continuous.

A colleague claims: "a continuous bijection is a homeomorphism". Their code:

```lean
structure ColleagueHomeo {α β : Type*} (τs : MyTopology α) (τt : MyTopology β) where
  toFun : α → β
  bijective : Function.Bijective toFun
  continuous : MyContinuous τs τt toFun
```

## Your tasks

1. Complete the four fields of `MyHomeomorph`: both inverse laws and continuity
   in both directions.
2. Refute the colleague. Choose two topologies on `Bool`, a map `badMap` and a
   map `badInv` such that `badInv` undoes `badMap` (both ways) and `badMap` is
   continuous, but `badInv` is not continuous. Then `ColleagueHomeo` accepts
   `badMap`, while `MyHomeomorph` cannot, since its inverse would have to be
   `badInv`. Use `discrete Bool`, `indiscrete Bool` or `sierpinski`.
-/
namespace T9

open LeanCraftGame.Topology

-- inverse laws and continuity in both directions
structure MyHomeomorph {α β : Type*} (τs : MyTopology α) (τt : MyTopology β) where
  toFun : α → β
  invFun : β → α
  left_inv : sorry
  right_inv : sorry
  continuous_toFun : sorry
  continuous_invFun : sorry

-- the colleague's code, to read
structure ColleagueHomeo {α β : Type*} (τs : MyTopology α) (τt : MyTopology β) where
  toFun : α → β
  bijective : Function.Bijective toFun
  continuous : MyContinuous τs τt toFun

-- the topologies of the counterexample
def badSource : MyTopology Bool := sorry

def badTarget : MyTopology Bool := sorry

-- a continuous bijection from badSource to badTarget ...
def badMap : Bool → Bool := sorry

-- ... and its inverse, which is not continuous
def badInv : Bool → Bool := sorry

end T9
