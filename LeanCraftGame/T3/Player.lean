/-
# Relations and partitions

A **relation** on `α` is a function `R : α → α → Prop`: `R x y` says that `x` is related
to `y`. For example `fun a b : ℕ => a ≤ b` relates `a` to `b` when `a ≤ b`. Three
properties of a relation are worth naming:

* **reflexive**: every element is related to itself;
* **symmetric**: if `x` is related to `y`, then `y` is related to `x`;
* **transitive**: if `x` is related to `y` and `y` to `z`, then `x` is related to `z`.

They are independent of each other: `≤` is reflexive and transitive, but not symmetric.
A relation with all three is an **equivalence relation**. The **equivalence class** of `x`
is the set of the elements related to `x`.

```lean
-- x and y have the same value under f
def SameFiber {α β : Type*} (f : α → β) (x y : α) : Prop := f x = f y
```

For `f n = n % 3`, the numbers 1 and 4 are related, and the class of 1 is
`{1, 4, 7, …}`. It is the **fibre** `f ⁻¹' {1}`.

A **partition** of `α` is a family of disjoint, nonempty sets, called blocks, that
cover `α`. Each pair of points in a common block is related; this is how a partition
gives an equivalence relation.

## Your tasks

Define `MyReflexive`, `MySymmetric` and `MyTransitive`, and fill in the fields of
`MyEquivalence`, which packs the three properties together. Then define `EquivClass R x`,
and `SameBlock P x y` for a partition `P : Set (Set α)`.
-/
namespace T3

-- worked example (done)
def SameFiber {α β : Type*} (f : α → β) (x y : α) : Prop := f x = f y

-- every element is related to itself
def MyReflexive {α : Type*} (R : α → α → Prop) : Prop := sorry

-- if x is related to y, then y is related to x
def MySymmetric {α : Type*} (R : α → α → Prop) : Prop := sorry

-- if x is related to y and y to z, then x is related to z
def MyTransitive {α : Type*} (R : α → α → Prop) : Prop := sorry

-- the three properties, one field for each
structure MyEquivalence {α : Type*} (R : α → α → Prop) where
  reflexive : sorry
  symmetric : sorry
  transitive : sorry

-- the elements related to x
def EquivClass {α : Type*} (R : α → α → Prop) (x : α) : Set α := sorry

-- x and y lie in a common block of the partition P
def SameBlock {α : Type*} (P : Set (Set α)) (x y : α) : Prop := sorry

end T3
