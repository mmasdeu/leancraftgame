/-
# Filters

*New project at the Annex: the topology library. Noor wants the home-made limits of the
Logic world replaced by Mathlib's single notion of convergence.*

## Eventually, infinitely often

Here is the `ConvergesTo` you wrote in {{level:convergence}}:

```lean
def ConvergesTo (s : ℕ → ℝ) (a : ℝ) : Prop := ∀ ε > 0, ∃ N, ∀ n ≥ N, |s n - a| < ε
```

Its inner part, `∃ N, ∀ n ≥ N, P n`, says `P n` holds **eventually**. Swap the
quantifiers, `∀ N, ∃ n ≥ N, P n`, and `P n` holds infinitely often. Sam's `blink` of
{{level:convergence}}, `0, 1, 0, 1, …`, is `0` infinitely often, but not eventually. Mathlib says both
with filters.

## What a filter is

A **filter** `F : Filter X` is a collection of "large" subsets of `X`. It contains `univ`,
every superset of its members, and the intersection of any two members. Two you'll use:

* `atTop : Filter ℕ`: the sets that contain all `n` from some point on, `{n | N ≤ n}`;
* `𝓝 x` (type `\MCN`): the neighbourhoods of `x`, the sets that contain an open set
  around `x`.

The line `open Filter Topology` in the code lets you write `atTop`, `Tendsto` and `𝓝`
without the `Filter.` prefix.

## Filter notation

```lean
∀ᶠ n in atTop, P n      -- the set {n | P n} is in atTop: P n holds eventually
∃ᶠ n in atTop, P n      -- P n holds for arbitrarily large n: infinitely often
Tendsto f l₁ l₂         -- for every s ∈ l₂, the preimage f ⁻¹' s is in l₁
```

You can copy these symbols from the lesson. Or write `nhds x` for `𝓝 x`, and
`Filter.Eventually (fun n => P n) atTop` for `∀ᶠ n in atTop, P n` (`Filter.Frequently`
for `∃ᶠ`).

`Tendsto s atTop (𝓝 a)` is your `ConvergesTo s a` (Mathlib's `Metric.tendsto_atTop`
says so, with `dist (s n) a`, which is `|s n - a|` on `ℝ`). All the limits of analysis
are `Tendsto`:

```lean
Tendsto u atTop (𝓝 a)      -- the sequence u converges to a
Tendsto u atTop atTop      -- u tends to infinity
Tendsto f (𝓝 x) (𝓝 (f x))  -- f is continuous at x
```

## Limits of functions

The limit of `f` at `a` ignores the value `f a`: only the points near `a`, other than `a`,
count. Mathlib has a filter for that. `𝓝[s] a` (`nhdsWithin a s`) is the filter of
neighbourhoods of `a` intersected with `s`, and `𝓝[≠] a` is the case `s = {a}ᶜ`: the
points near `a`, with `a` removed. The one-sided versions are `𝓝[>] a` and `𝓝[<] a`.

## The trap: the filter `⊥`

Mathlib allows the filter `⊥`, which contains every set, even `∅`. So
`∀ᶠ x in ⊥, P x` holds for every `P`, even `False`. A statement about a filter that
doesn't rule out `⊥` can be true for a silly reason. The class `[l.NeBot]` ("`l` is not
`⊥`") is the hypothesis that rules it out. Mathlib provides it as an instance for
`atTop` and for `𝓝 x`, so you rarely write it, but you'll see it in signatures:

```lean
theorem tendsto_nhds_unique {X Y : Type*} [TopologicalSpace X] [T2Space X]
    {f : Y → X} {l : Filter Y} {a b : X} [l.NeBot] :
    Tendsto f l (𝓝 a) → Tendsto f l (𝓝 b) → a = b
```

:::more Unfolding the notation
`∀ᶠ x in l, P x` is `Filter.Eventually (fun x => P x) l`, which unfolds to
`{x | P x} ∈ l`. `∃ᶠ x in l, P x` is `Filter.Frequently`, defined as
`¬ ∀ᶠ x in l, ¬ P x`. `Tendsto f l₁ l₂` is `Filter.map f l₁ ≤ l₂`, where `map f l₁` is the
filter of sets whose preimage is in `l₁`. On filters, `≤` means "finer": `l ≤ l'` when
every member of `l'` is a member of `l`, so `⊥` is the filter with the most members.
:::

:::more More neighbourhood filters
`𝓝[s] x` is `𝓝 x ⊓ 𝓟 s`, where `𝓟 s` (`Filter.principal s`) is the filter of supersets of
`s`. `𝓝[≥] x`, `𝓝[>] x`, `𝓝[≤] x` and `𝓝[<] x` restrict to a half-line. On `ℝ`, `atTop`
holds the sets that contain some `[M, ∞)`, and `atBot` those that contain some
`(-∞, M]`. `Tendsto f atTop (𝓝 L)` is a limit at infinity.
:::

:::more `NeBot`
`Filter.NeBot l` is a class with one field, `ne' : l ≠ ⊥`. Instances exist for
`atTop` on a nonempty preorder with no maximum, for `𝓝 x`, and for `𝓝[≠] x` in a space
without isolated points such as `ℝ`. When a lemma of yours has `[l.NeBot]` and Lean
can't find the instance for your filter, that's a sign the statement may be vacuous or
false along it.
:::

## Your task

Write each definition with filter notation (no explicit `∃ N` or `∃ δ`), then answer the
questions below the lesson.
-/
import Mathlib.Topology.Instances.Real.Lemmas

namespace L37

open Filter Topology

-- u n is positive for every large enough n
def EventuallyPos (u : ℕ → ℝ) : Prop := sorry

-- u n = 0 for infinitely many n
def OftenZero (u : ℕ → ℝ) : Prop := sorry

-- u converges to a
def ConvTo (u : ℕ → ℝ) (a : ℝ) : Prop := sorry

-- u tends to infinity
def ToInfinity (u : ℕ → ℝ) : Prop := sorry

-- f is continuous at x
def ContAt (f : ℝ → ℝ) (x : ℝ) : Prop := sorry

-- f(x) tends to L as x tends to a (the limit of f at a is L)
def LimAt (f : ℝ → ℝ) (a L : ℝ) : Prop := sorry

def q1 : Fin 4 := sorry
def q2 : Fin 3 := sorry
def q3 : Bool := sorry
def q4 : Fin 3 := sorry
def q5 : Bool := sorry

end L37
