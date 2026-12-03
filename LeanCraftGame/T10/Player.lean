/-
# Subspace topology

A subset `A` of a space `X` inherits a topology: the open sets of `A` are the
**traces** `A ∩ U` of the open sets `U` of `X`. So a set `s ⊆ A` is open
*in the subspace `A`* when `s = A ∩ U` for some open `U` of `X`.

Being open in `A` is not the same as being open in `X`. Take the particular-point
topology on `Fin 3` at `0` (open sets: `∅` and every set containing `0`) and
`A = {0, 1}`. The set `{0}` is open in `X`, hence open in `A`. The set `{1}` is
open in neither: every open set that contains `1` also contains `0`.

Mathlib treats `A` as a type of its own, `↥A`, whose points are the points of
`A`. The subspace topology on it is the *induced* topology: the one whose open
sets are the preimages `Subtype.val ⁻¹' U`, where `Subtype.val : ↥A → X` forgets
that a point lies in `A`. In Mathlib, `TopologicalSpace.induced f τ` is the
topology on `β` whose open sets are the sets `f ⁻¹' U`, for `f : β → α`:

```lean
def pullbackTopology {α β : Type*} (f : β → α) (τ : TopologicalSpace α) :
    TopologicalSpace β := TopologicalSpace.induced f τ
```

## Your tasks

1. Define `SubspaceOpen τ A s`: the set `s` is open in the subspace `A`.
2. Define `subspaceTopology τ A`, the topology of `↥A`, using `induced`.
3. In `threePoints` find a subset `subsetA` and a set `openInA ⊆ subsetA` that
   is open in the subspace `subsetA` but not open in `threePoints`.
-/
namespace T10

open LeanCraftGame.Topology

-- the topology induced by f (already done)
def pullbackTopology {α β : Type*} (f : β → α) (τ : TopologicalSpace α) :
    TopologicalSpace β := TopologicalSpace.induced f τ

-- the particular-point topology on three points: ∅ and the sets containing 0 are open (already done)
def threePoints : MyTopology (Fin 3) := particularPoint 0

-- s is the trace A ∩ U of an open set U
def SubspaceOpen {α : Type*} (τ : MyTopology α) (A s : Set α) : Prop := sorry

-- the subspace topology on ↥A: induced by the inclusion Subtype.val
def subspaceTopology {α : Type*} (τ : TopologicalSpace α) (A : Set α) :
    TopologicalSpace A := sorry

-- a subset A of Fin 3 ...
def subsetA : Set (Fin 3) := sorry

-- ... and a subset of it that is open in the subspace but not in threePoints
def openInA : Set (Fin 3) := sorry

end T10
