/-
# The definition of a topology

A topology on a type `α` says which sets are **open**. It is a structure: some data (the
predicate `IsOpen`) and some axioms about it, each a field whose type is a statement.

```lean
-- a family of sets that covers the whole space
structure MyCover (α : Type*) where
  Members : Set (Set α)
  covers : ∀ x : α, ∃ U ∈ Members, x ∈ U
```

The axioms of a topology are:

* the whole space `Set.univ` is open;
* the union of **any** family of open sets is open, however large;
* the intersection of **two** open sets is open.

There is no axiom saying that `∅` is open: it follows from the second one, because `∅` is
the union of the empty family `⋃₀ ∅`. Binary intersections give all finite intersections, but
not arbitrary ones: in `ℝ` the open intervals `(-1/n, 1/n)` have intersection `{0}`, which
is not open.

## Your task

Complete the three axiom fields. They must work for every type `α` and every family.
-/
namespace T4

structure MyTopology (α : Type*) where
  IsOpen : Set α → Prop
  -- the whole space is open
  isOpen_univ : sorry
  -- the union of any family of open sets is open
  isOpen_sUnion : sorry
  -- the intersection of two open sets is open
  isOpen_inter : sorry

end T4
