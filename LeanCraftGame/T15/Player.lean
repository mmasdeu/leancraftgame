/-
# Neighbourhoods and convergence

A **neighbourhood** of `x` is a set `s` that contains an open set around `x`: there is an
open `U` with `x ∈ U ⊆ s`. The set `s` itself need not be open. A sequence `u : ℕ → α`
**converges** to `x` when it is *eventually* in every neighbourhood of `x`.

**Worked example.** A sequence is *eventually in* a set `s` when `∃ N, ∀ n ≥ N, u n ∈ s`.
The sequence `u n = n` is eventually in `{m | 10 ≤ m}` (take `N = 10`). The sequence
`u n = n % 3` is eventually in `{0, 1, 2}` (take `N = 0`), but not eventually in `{0}`.

Mathlib collects all the neighbourhoods of `x` into one object, the *filter* `nhds x`
(written `𝓝 x`), and says that `u` converges to `x` with
`Filter.Tendsto u Filter.atTop (nhds x)`. Limits need not be unique in a general
space; in a Hausdorff space they are.

## Your tasks

1. Define `IsNeighbourhood` and `MyConverges`.
2. Define Mathlib's version, `MathlibConverges`, and `NeighbourhoodFilter`.
3. In Sierpiński space (`Bool`, where `{true}` is open and `{false}` is not), give a
   sequence `dualLimitSequence` that converges to both `true` and `false`.
-/
namespace T15

open LeanCraftGame.Topology

-- `s` contains an open set around `x`
def IsNeighbourhood {α : Type*} (τ : MyTopology α) (x : α) (s : Set α) : Prop := sorry

-- `u` is eventually in every neighbourhood of `x`
def MyConverges {α : Type*} (τ : MyTopology α) (u : ℕ → α) (x : α) : Prop := sorry

-- Mathlib's version: `u` tends to `x` along `atTop`, in the filter `nhds x`
def MathlibConverges {α : Type*} [TopologicalSpace α] (u : ℕ → α) (x : α) : Prop := sorry

-- the filter of all neighbourhoods of `x`
def NeighbourhoodFilter {α : Type*} [TopologicalSpace α] (x : α) : Filter α := sorry

-- a sequence in Sierpiński space converging to both `true` and `false`
def dualLimitSequence : ℕ → Bool := sorry

end T15
