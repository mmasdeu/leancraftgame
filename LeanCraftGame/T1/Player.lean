/-
# Sets and operations

Topology talks about sets of points, so first a few words about sets. The points
can have any type `α`; we write `{α : Type*}` for "let `α` be any type".

* `x ∈ s` says that `x` belongs to `s`. `s ∩ t` (`\cap`) holds the elements in
  both sets, `s ∪ t` (`\cup`) the elements in at least one, `∅` is the empty
  set, and `{0, 1}` is the set with these two elements.
* A function `f : α → β` moves sets in two directions. The **image** `f '' s`
  (two apostrophes) holds the values `f x` for `x ∈ s`. The **preimage**
  `f ⁻¹' t` (type `\-1` and then `'`) holds the `x` with `f x ∈ t`.

```lean
-- f never leaves s: every point of s is sent to a point of s
def IsInvariant {α : Type*} (f : α → α) (s : Set α) : Prop :=
  ∀ x ∈ s, f x ∈ s
```

Written with images, the same idea is `f '' s ⊆ s`.

## Your tasks

Define `MyDisjoint s t`, `IsCover s C` and `PreimagesPreserveOperations f`.
A family `C : Set (Set α)` is a set whose elements are themselves sets.

Then read a colleague's claim: that images also preserve intersections. Show that it
is wrong: give a map `counterexampleMap` and two sets `counterexampleS` and
`counterexampleT` for which it fails.
-/
namespace T1

-- s and t have no element in common
def MyDisjoint {α : Type*} (s t : Set α) : Prop := sorry

-- every point of s lies in some member of C
def IsCover {α : Type*} (s : Set α) (C : Set (Set α)) : Prop := sorry

-- the preimage of s ∪ t is the union of the preimages, and likewise for s ∩ t
def PreimagesPreserveOperations {α β : Type*} (f : α → β) : Prop := sorry

-- the colleague's claim (it compiles; to be refuted)
def DirectImagesPreserveIntersections {α β : Type*} (f : α → β) : Prop :=
  ∀ s t : Set α, f '' (s ∩ t) = f '' s ∩ f '' t

-- a map and two sets for which the claim fails
def counterexampleMap : Bool → Bool := sorry

def counterexampleS : Set Bool := sorry

def counterexampleT : Set Bool := sorry

end T1
