/-
# Families of sets

A **family** of sets is a set whose members are themselves sets, so it has type
`C : Set (Set α)`. Then `s ∈ C` says that `s` is a member, and `D ⊆ C` says that `D` is
a subfamily: every member of `D` is a member of `C`.

* `⋃₀ D` is the union of all members of `D`, and `⋂₀ D` is their intersection
  (type `\bigcup` or `\bigcap`, and then `\_0`).
* The empty family is allowed: its union is `∅` (nothing belongs to a member) and its
  intersection is `Set.univ`, the set of all points (no member leaves anything out).

```lean
-- every subset of a member is again a member
def ClosedUnderSubsets {α : Type*} (C : Set (Set α)) : Prop :=
  ∀ s ∈ C, ∀ t, t ⊆ s → t ∈ C
```

A family is *closed* under an operation when applying it to members gives a member again.
A family can be closed under one operation and not under another.

## Your tasks

Define `ClosedUnderUnions C` (the union of every subfamily of `C` is in `C`),
`ClosedUnderIntersections C` (the same for intersections of subfamilies) and
`ClosedUnderBinaryIntersections C` (`s ∩ t ∈ C` for any two members `s` and `t`).

Then give two families on `Fin 3 = {0, 1, 2}`. A family of finite sets is written as a list,
such as `[∅, {0}, Finset.univ]`, where `Finset.univ` is `{0, 1, 2}`. Both families must
contain `∅` and `Finset.univ`:

* `interOnly` is closed under binary intersections, but not under unions;
* `unionOnly` is closed under unions, but not under binary intersections.
-/
namespace T2

-- every subfamily D ⊆ C has its union in C
def ClosedUnderUnions {α : Type*} (C : Set (Set α)) : Prop := sorry

-- every subfamily D ⊆ C has its intersection in C
def ClosedUnderIntersections {α : Type*} (C : Set (Set α)) : Prop := sorry

-- any two members of C have their intersection in C
def ClosedUnderBinaryIntersections {α : Type*} (C : Set (Set α)) : Prop := sorry

-- contains ∅ and Finset.univ; closed under ∩ of two members, not under unions
def interOnly : List (Finset (Fin 3)) := sorry

-- contains ∅ and Finset.univ; closed under unions, not under ∩ of two members
def unionOnly : List (Finset (Fin 3)) := sorry

end T2
