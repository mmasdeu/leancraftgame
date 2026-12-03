/-
# Continuous maps

A function `f : α → β` between two spaces is **continuous** when the inverse
image of every open set is open. For `s : Set β`, the inverse image
`f ⁻¹' s = {x | f x ∈ s}` collects the points of `α` that `f` sends into `s`
(type `\-1'`). The direct image `f '' s = {y | ∃ x ∈ s, f x = y}` goes the
other way.

Two things to keep straight:

* **Continuity** looks at open sets of the *target* and pulls them back:
  `τt.IsOpen s → τs.IsOpen (f ⁻¹' s)`.
* An **open map** looks at open sets of the *source* and pushes them forward:
  `τs.IsOpen s → τt.IsOpen (f '' s)`.

Neither property implies the other.

Here is a different object built from the same ingredients: all the
preimages of open sets. A map is continuous exactly when every member of this
family is open in the source.

```lean
def Pullbacks {α β : Type*} (τt : MyTopology β) (f : α → β) : Set (Set α) :=
  {t | ∃ s, τt.IsOpen s ∧ t = f ⁻¹' s}
```

## Your tasks

Define `MyContinuous τs τt f` and `MyOpenMap τs τt f`. Then show on `Bool`
that the two ideas are independent, using `sierpinski` and `discrete Bool`
(any map `Bool → Bool` can serve; `id`, `not` and constants are all candidates):

* `continuousNotOpen`: continuous from `discrete Bool` to `sierpinski`, but not open;
* `openNotContinuous`: open from `sierpinski` to `discrete Bool`, but not continuous.
-/
namespace T8

open LeanCraftGame.Topology

-- the preimages of open sets (already done)
def Pullbacks {α β : Type*} (τt : MyTopology β) (f : α → β) : Set (Set α) :=
  {t | ∃ s, τt.IsOpen s ∧ t = f ⁻¹' s}

-- inverse images of open sets are open
def MyContinuous {α β : Type*} (τs : MyTopology α) (τt : MyTopology β)
    (f : α → β) : Prop := sorry

-- direct images of open sets are open
def MyOpenMap {α β : Type*} (τs : MyTopology α) (τt : MyTopology β)
    (f : α → β) : Prop := sorry

-- continuous from `discrete Bool` to `sierpinski`, but not an open map
def continuousNotOpen : Bool → Bool := sorry

-- an open map from `sierpinski` to `discrete Bool`, but not continuous
def openNotContinuous : Bool → Bool := sorry

end T8
