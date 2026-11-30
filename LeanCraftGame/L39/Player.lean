/-
# Topological spaces

*Some spaces Noor needs have no sensible distance. Mathlib's most general notion of space
keeps only the open sets. That's hard to test on `ℝ`, so the Annex builds a gallery of
tiny spaces where the referee can check every open set. Sam has already written part of
the library from memory.*

## Open sets

A **topology** on a type `X` says which subsets are *open*:

```lean
class TopologicalSpace (X : Type u) where
  IsOpen : Set X → Prop
  isOpen_univ : IsOpen Set.univ
  isOpen_inter : ∀ s t, IsOpen s → IsOpen t → IsOpen (s ∩ t)
  isOpen_sUnion : ∀ S : Set (Set X), (∀ t ∈ S, IsOpen t) → IsOpen (⋃₀ S)
```

The whole space is open, the intersection of *two* open sets is open, and the union of
*any* family of open sets is open (`∅` is the empty union).

## Finite spaces

This level works on `Fin n = {0, 1, …, n-1}`. A subset is a `Finset (Fin n)`, and a family
of subsets is a `Family n`, short for `Finset (Finset (Fin n))`. Every union is finite
here, so the axioms only need `∅`, `Finset.univ`, and unions and intersections of *two*
open sets. Write a family like a set: `({∅, {1}, Finset.univ} : Family 2)`.
`∀ U ∈ T, P U` means "every `U` in `T` has `P U`".

The gallery (`open Top` lets you drop the prefix) has `discrete n` (every set open) and
`indiscrete n` (only `∅` and `Finset.univ`). **Sierpiński space** has two points `0` and
`1`, and the open sets `∅`, `{1}` and `{0, 1}`.

## Continuity, limits, separation

* A map `f` between two spaces is **continuous** when the preimage of every open set is
  open. `Top.Ref.pre f V` is the preimage `f ⁻¹' V` of {{level:images}} as a `Finset`, and
  `Top.Ref.img f U` the image `f '' U`.
* A sequence `s` **converges** to `a` when every open set containing `a` contains `s n` for
  all large `n`.
* A space is **Hausdorff**, or T2, when any two different points `x` and `y` lie in
  disjoint open sets `U ∋ x` and `V ∋ y`. The uniqueness of limits you met for real
  sequences in {{level:convergence}} uses exactly this property.

:::more Continuity in Mathlib
`Continuous f` is a structure with one field, `isOpen_preimage`, and `continuous_def`
unfolds it: `Continuous f ↔ ∀ s, IsOpen s → IsOpen (f ⁻¹' s)`. The topologies are
instance arguments, so `Continuous f` alone does not show which topology is meant: on
`ℝ`, it is the one from the metric. To compare two topologies on one type, Mathlib orders
them (`t₁ ≤ t₂` means `t₁` is finer) and writes `Continuous[t₁, t₂] f`.
:::

:::more Separation axioms are classes
`T0Space X`, `T1Space X` and `T2Space X` are classes in `Prop`, written as instance
binders: `[T2Space X]`. Each implies the one before. `t2Space_iff` unfolds T2 with
`Pairwise` and `Disjoint`. Lemmas that need Hausdorff carry the binder, for example
`tendsto_nhds_unique` and `IsCompact.isClosed`.
:::

:::more Compactness
Mathlib defines `IsCompact s` with filters: every nontrivial filter that contains `s` has a
cluster point in `s`. `isCompact_iff_finite_subcover` gives the definition you know, with
open covers indexed by any type and a `Finset` of indices. `CompactSpace X` is the class
for "the whole space is compact".
:::

## Your task

1. Give `FinTopology` its axioms, one field per axiom, after `opens`.
2. `mySierpinski`: the open sets of Sierpiński space.
3. `IsCont T S f`: `f` is continuous from `Fin m` with topology `T` to `Fin n` with
   topology `S`.
4. `IsT2 T`: the topology `T` on `Fin n` is Hausdorff.
5. In Sierpiński space, limits are not unique. The constant sequence at `p` converges to
   `x` when every open set containing `x` contains `p`. Give `p` and two different
   points `x` and `y` such that the constant sequence `p` converges to both.
6. Sam's continuity uses images: `∀ U ∈ T, img f U ∈ S`. Give a map `f₂` from Sierpiński
   space to `discrete 2` that Sam's definition accepts, but that is not continuous.
7. Answer the question below the lesson.
-/
import LeanCraftGame.Lib.Topology

namespace L39

open Top

structure FinTopology (n : Nat) where
  opens : Family n
  -- your axioms here, for example `empty_mem : ∅ ∈ opens`

-- the open sets of Sierpiński space
def mySierpinski : Family 2 := sorry

-- the preimage under f of every S-open set is T-open
def IsCont {m n : Nat} (T : Family m) (S : Family n) (f : Fin m → Fin n) : Prop := sorry

-- any two different points have disjoint open neighbourhoods
def IsT2 {n : Nat} (T : Family n) : Prop := sorry

-- the constant sequence at p converges to x and to y
def p : Fin 2 := sorry
def x : Fin 2 := sorry
def y : Fin 2 := sorry

-- Sam accepts it, but it is not continuous from sierpinski to discrete 2
def f₂ : Fin 2 → Fin 2 := sorry

def q1 : Bool := sorry

end L39
