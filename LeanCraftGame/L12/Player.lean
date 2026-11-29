/-
# ¬ and the order of quantifiers

*When the Prover refutes a statement, it prints the negation with `¬` pushed all the way
in. Noor wants everyone to read those outputs at sight. Sam, meanwhile, claims that a
travelling bump settles uniformly.*

## Pushing ¬ inwards

`¬ P` means "`P` fails". To read a negated statement, push `¬` inwards. Each quantifier
it passes flips:

* `¬ ∀ x, P x` is `∃ x, ¬ P x`: a counterexample exists;
* `¬ ∃ x, P x` is `∀ x, ¬ P x`;
* `¬ (P → Q)` is `P ∧ ¬ Q`: the hypothesis holds and the conclusion fails;
* `¬ (P ∧ Q)` is `P → ¬ Q`;
* for real numbers, `¬ (a ≤ b)` is `b < a`, and `¬ (a < b)` is `b ≤ a`.

The short forms flip too: `¬ ∀ x > 0, P x` is `∃ x > 0, ¬ P x`, since the hypothesis
`x > 0` turns into a condition on the witness. Example: "`f` is not bounded above" is
`¬ ∃ a, ∀ x, f x ≤ a`, which becomes `∀ a, ∃ x, a < f x`.

Mathlib's `push_neg` does these steps, and the Prover prints its results that way.

## The order of quantifiers

In `∀ x, ∃ y, …` the `y` may depend on `x`. In `∃ y, ∀ x, …` one `y` must work for
every `x`. Over the reals, `∀ x, ∃ y, x < y` is true (take `y = x + 1`), while
`∃ y, ∀ x, x < y` is false. Two quantifiers of the same kind commute: `∀ x, ∀ y` and
`∀ y, ∀ x` say the same.

Continuity of `f : ℝ → ℝ` at every point reads

```lean
∀ x, ∀ ε > 0, ∃ δ > 0, ∀ y, |x - y| < δ → |f x - f y| < ε
```

Here `δ` may depend on both `x` and `ε`. Where the `∃ δ` sits decides what is claimed.

## Sequences of functions

`F : ℕ → ℕ → ℕ` is a sequence of functions on `ℕ`: `F n` is the `n`-th function and
`F n k` its value at `k`. Sam's travelling bump is

```lean
def bump : ℕ → ℕ → ℕ := fun n k ↦ if k = n then 1 else 0
```

The bump sits at `k = n` and moves right as `n` grows. Say that `F n` **settles** on
`g : ℕ → ℕ` when the values stop changing: from some index on, `F n k = g k`. Settling can
happen **pointwise**: for each `k`, the numbers `F n k` are equal to `g k` from some `n`
on. Or **uniformly**: from some `n` on, `F n k = g k` for every `k`. It is the
difference between continuity and uniform continuity, with the `ε` taken out.

## Your task

1. Write `SettlesPointwise F g` and `SettlesUniformly F g`.
2. Answer the six questions below the lesson. `f : ℝ → ℝ` and `u : ℕ → ℝ` are fixed.

:::more push_neg and linear orders
`push_neg` uses `not_le : ¬ a ≤ b ↔ b < a`, which needs `[LinearOrder α]`: any two
elements are comparable. In a partial order it stops at `¬ a ≤ b`. It writes
`¬ (P ∧ Q)` as `P → ¬ Q`, and `¬ (a = b)` as `a ≠ b`. Mathlib's logic is classical:
`¬ ¬ P` is `P`, and proofs by contradiction (`by_contra`) are everywhere.
:::

:::more Uniform continuity in Mathlib
Mathlib's name is `UniformContinuous f`, defined for any uniform space. The lemma
`Metric.uniformContinuous_iff` turns it into `∀ ε > 0, ∃ δ > 0, ∀ ⦃a b⦄, dist a b < δ →
dist (f a) (f b) < ε`, and `Metric.continuous_iff` does the same for `Continuous f`.
On `ℝ`, `dist x y = |x - y|` (`Real.dist_eq`). Uniform convergence of functions is
`TendstoUniformly F g atTop`, unfolded by `Metric.tendstoUniformly_iff`.
:::
-/
namespace L12

def SettlesPointwise (F : ℕ → ℕ → ℕ) (g : ℕ → ℕ) : Prop := sorry

def SettlesUniformly (F : ℕ → ℕ → ℕ) (g : ℕ → ℕ) : Prop := sorry

def q1 : Fin 4 := sorry
def q2 : Fin 4 := sorry
def q3 : Fin 4 := sorry
def q4 : Fin 4 := sorry
def q5 : Fin 4 := sorry
def q6 : Bool := sorry

end L12
