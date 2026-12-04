/-
# Sets and families

Topology talks about sets of points of some type `α` (`{α : Type*}` means "let `α`
be any type"). Besides `∈`, `⊆` and `∅`, you will need:

* `s ∩ t` (`\cap`) holds the elements in both sets, `s ∪ t` (`\cup`) those in at least one.
* The **image** `f '' s` (two apostrophes) holds the values `f x` for `x ∈ s`; the
  **preimage** `f ⁻¹' t` (type `\-1` and then `'`) holds the `x` with `f x ∈ t`.
* A **family** of sets is a set whose members are sets: `C : Set (Set α)`. Then `s ∈ C`
  says `s` is a member, and `D ⊆ C` that `D` is a subfamily.
* `⋃₀ D` is the union of all members of `D`, and `⋂₀ D` their intersection (type
  `\bigcup` or `\bigcap`, and then `\_0`). The empty family is allowed: `⋃₀ ∅ = ∅`
  (no point lies in a member), but `⋂₀ ∅ = Set.univ` (no member leaves a point out).

```lean
-- every subset of a member is again a member
def ClosedUnderSubsets {α : Type*} (C : Set (Set α)) : Prop :=
  ∀ s ∈ C, ∀ t, t ⊆ s → t ∈ C
```

A family is *closed* under an operation when applying it to members gives a member
again; it can be closed under one operation and not under another.

## Your tasks

Define `IsCover s C` (every point of `s` lies in some member of `C`),
`ClosedUnderUnions C` (the union of every subfamily of `C` is in `C`) and
`ClosedUnderBinaryIntersections C` (`s ∩ t ∈ C` for any two members).

Then read a colleague's claim: that images preserve intersections. Show that it is
wrong for the disjoint sets `{true}` and `{false}`: give a map `counterexampleMap`.
-/
namespace T1

-- every point of s lies in some member of C
def IsCover {α : Type*} (s : Set α) (C : Set (Set α)) : Prop := sorry

-- every subfamily D ⊆ C has its union in C
def ClosedUnderUnions {α : Type*} (C : Set (Set α)) : Prop := sorry

-- any two members of C have their intersection in C
def ClosedUnderBinaryIntersections {α : Type*} (C : Set (Set α)) : Prop := sorry

-- the colleague's claim (it compiles; to be refuted)
def DirectImagesPreserveIntersections {α β : Type*} (f : α → β) : Prop :=
  ∀ s t : Set α, f '' (s ∩ t) = f '' s ∩ f '' t

-- a map for which the claim fails already for {true} and {false}
def counterexampleMap : Bool → Bool := sorry

end T1
