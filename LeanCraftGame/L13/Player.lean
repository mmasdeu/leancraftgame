/-
# Sequences and convergence

*The project's main definition: convergence of a sequence. It uses every quantifier so
far, and Noor has seen it written wrong in every way. Sam keeps two test sequences pinned
above the desk.*

A sequence of reals is a function `s : ℕ → ℝ`, and `s n` is its `n`-th term. Here is a
cousin of convergence, "`s` tends to `+∞`":

```lean
def TendsToInfinity (s : ℕ → ℝ) : Prop :=
  ∀ M : ℝ, ∃ N : ℕ, ∀ n ≥ N, M < s n
```

For every height `M` there is an index `N` from which every term is above `M`. As in
{{level:forall}}, `∀ n ≥ N, …` is short for `∀ n, n ≥ N → …`, and `∀ ε > 0, …` works the
same way (`ε` is then a real number, since it is compared with distances between reals).
Indices are natural numbers: Lean infers `N : ℕ` from `n ≥ N` even if you leave the type
out.

Sam's two test sequences:

```lean
def late : ℕ → ℝ := fun n ↦ if n < 5 then 7 else 0      -- 7, 7, 7, 7, 7, 0, 0, …
def blink : ℕ → ℝ := fun n ↦ if n % 2 = 0 then 0 else 1  -- 0, 1, 0, 1, …
```

`if c then x else y` is `x` when `c` holds and `y` otherwise. `n % 2` is the remainder of
`n` divided by `2`.

## Theorems about your definition

You'll also state three theorems, without proving them. A statement can use your own
definitions:

```lean
statement tendsToInfinity_add (s : ℕ → ℝ) (c : ℝ) (h : TendsToInfinity s) :
    TendsToInfinity (fun n ↦ s n + c)
```

`fun _ ↦ a` is the constant sequence `a, a, a, …` (the `_` is an unused index).

## Your task

1. Define `ConvergesTo s a`: `s` converges to `a`, with the usual `ε`-`N` definition.
2. `convergesTo_const`: a constant sequence converges to its value.
3. `convergesTo_add`: if `s` converges to `a` and `t` to `b`, then the termwise sum of
   `s` and `t` converges to `a + b`.
4. `convergesTo_unique`: a sequence has at most one limit.

Introduce the sequences before the reals (`s t`, then `a b`). The referee compares
binders in the order they come, so `(a : ℝ) (s : ℕ → ℝ)` would not match.

:::more The Mathlib version
Mathlib states convergence with filters: `Filter.Tendsto s atTop (𝓝 a)`, "`s n` gets into
every neighbourhood of `a` as `n` goes to infinity". The lemma `Metric.tendsto_atTop`
turns it into `∀ ε > 0, ∃ N, ∀ n ≥ N, dist (s n) a < ε`, which is your definition, since
`dist x y = |x - y|` on `ℝ`. Uniqueness of limits is `tendsto_nhds_unique`. The world on
analysis and topology comes back to this ({{level:filters}}).
:::

:::more Functions add pointwise
For `s t : ℕ → ℝ`, Lean also accepts `s + t`. It means `fun n ↦ s n + t n`: functions
into `ℝ` inherit `+`, `*` and the rest pointwise (Mathlib's `Pi` instances, with
`Pi.add_apply : (s + t) n = s n + t n`). Both spellings are fine here.
:::
-/
namespace L13

def ConvergesTo (s : ℕ → ℝ) (a : ℝ) : Prop := sorry

statement convergesTo_const : sorry

statement convergesTo_add : sorry

statement convergesTo_unique : sorry

end L13
