/-
# Audit: faithful to the paper?

*Noor is formalizing the first chapter of an analysis textbook with the Prover's help. For
each theorem the Prover offers three versions, all of which compile. Noor wants one per
theorem, and evidence against the others.*

## Reading a candidate against the paper

A paper leaves things unsaid: `[a, b]` comes with `a ≤ b`, "a subsequence" means the indices
increase, `1 + 2 + ⋯ + n` starts at 1. A formalization has to say all of it. For each
candidate, ask what it says on the cases the paper never thinks about: an empty interval, a
constant index map, the term `k = 0`. Then check it against the auditor's checklist of
{{level:audit-vacuous}}.

New notation for this level:

* `u ∘ φ` is the sequence `n ↦ u (φ n)`. `Monotone φ` says `m ≤ n → φ m ≤ φ n`;
  `StrictMono φ` says `m < n → φ m < φ n`.
* `Tendsto v atTop (𝓝 a)` says the sequence `v` converges to `a` ({{level:filters}}).
* `Set.Icc a b` is `{x | a ≤ x ∧ x ≤ b}`, and `Set.Ioo a b` the open interval.
* `Finset.Icc 1 n` is `{1, …, n}`; `Finset.range n` is `{0, …, n - 1}` ({{level:finset}}).

## Bolzano–Weierstrass

*Every bounded sequence of real numbers has a convergent subsequence.*

```lean
-- (0)
∀ u : ℕ → ℝ, (∃ M, ∀ n, |u n| ≤ M) →
  ∃ φ : ℕ → ℕ, Monotone φ ∧ ∃ a, Tendsto (u ∘ φ) atTop (𝓝 a)
-- (1)
∀ u : ℕ → ℝ, (∀ n, ∃ M, |u n| ≤ M) →
  ∃ φ : ℕ → ℕ, StrictMono φ ∧ ∃ a, Tendsto (u ∘ φ) atTop (𝓝 a)
-- (2)
∀ u : ℕ → ℝ, (∃ M, ∀ n, |u n| ≤ M) →
  ∃ φ : ℕ → ℕ, StrictMono φ ∧ ∃ a, Tendsto (u ∘ φ) atTop (𝓝 a)
```

## The extreme value theorem

*A function continuous on a closed interval `[a, b]` attains a maximum there.*

```lean
-- (0)
∀ (f : ℝ → ℝ) (a b : ℝ), ContinuousOn f (Set.Icc a b) →
  ∃ c ∈ Set.Icc a b, ∀ x ∈ Set.Icc a b, f x ≤ f c
-- (1)
∀ (f : ℝ → ℝ) (a b : ℝ), a ≤ b → ContinuousOn f (Set.Icc a b) →
  ∃ c ∈ Set.Icc a b, ∀ x ∈ Set.Icc a b, f x ≤ f c
-- (2)
∀ (f : ℝ → ℝ) (a b : ℝ), a ≤ b → ContinuousOn f (Set.Icc a b) →
  ∀ x ∈ Set.Icc a b, ∃ c ∈ Set.Icc a b, f x ≤ f c
```

## A telescoping sum

*For every natural number `n`,
`1/(1·2) + 1/(2·3) + ⋯ + 1/(n(n+1)) = n/(n+1)`.*

```lean
-- (0)
∀ n : ℕ, ∑ k ∈ Finset.Icc 1 n, (1 : ℝ) / (k * (k + 1)) = n / (n + 1)
-- (1)
∀ n : ℕ, ∑ k ∈ Finset.range n, (1 : ℝ) / (k * (k + 1)) = n / (n + 1)
-- (2)
∀ n : ℕ, ∑ k ∈ Finset.Icc 1 n, 1 / (k * (k + 1)) = n / (n + 1)
```

## Your task

1. For each theorem, choose the faithful candidate (the questions below the lesson).
2. Evidence against the wrong ones:
   * `phi`: an index map that one wrong Bolzano–Weierstrass candidate accepts, and along
     which *every* sequence converges.
   * `ab`: a pair `(a, b)` on which one wrong extreme-value candidate fails for every
     function. `ab.1` and `ab.2` are its two entries.
   * `nOff`: a number `n` at which one of the sum candidates is false.
3. `geom`: state this one yourself, as `statement geom … : …`.
   *For every real `x ≠ 1` and every natural number `n`,
   `1 + x + x² + ⋯ + xⁿ = (x^(n+1) − 1)/(x − 1)`.*
   Write the sum with `Finset.range`, the variables in the paper's order (`x`, then `n`),
   and the hypothesis after them. The referee compares the shape of your statement with
   its own, so it needs one order of binders.

:::more Subsequences in Mathlib
Mathlib never defines "subsequence" on its own. A subsequence of `u` is `u ∘ φ` with
`StrictMono φ`. Its Bolzano–Weierstrass is stated in any proper metric space:

```lean
tendsto_subseq_of_bounded : Bornology.IsBounded s → (∀ n, x n ∈ s) →
  ∃ a ∈ closure s, ∃ φ, StrictMono φ ∧ Tendsto (x ∘ φ) atTop (𝓝 a)
```

`Monotone φ` allows a constant `φ`, and `u ∘ (fun _ => 0)` is the constant sequence
`u 0`, which converges. That's why the strict version is needed.
:::

:::more Mathlib's extreme value theorem
Mathlib states it for any compact set, with the hypothesis that the paper leaves unsaid
written out:

```lean
IsCompact.exists_isMaxOn : IsCompact s → s.Nonempty → ContinuousOn f s →
  ∃ x ∈ s, IsMaxOn f s x
```

`s.Nonempty` plays the role of `a ≤ b`: `Set.Icc a b` is nonempty exactly when `a ≤ b`
(`Set.nonempty_Icc`). For `[a, b]` you get compactness from `isCompact_Icc`.
:::

:::more The auditor's checklist, once more
* Can the hypotheses hold? Is a domain empty?
* What did Lean read: which types, which casts, which binders?
* Which quantifier comes first?
* Junk values: `/ 0`, `deriv`, `√` of a negative number, ℕ subtraction and division.
* Ranges: where does the `Finset` start and stop?
* Does an index map, a witness or a bound make the conclusion trivial?
* Is it proved: `#print axioms`.
:::
-/
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Topology.Order.Compact

namespace L43

def phi : ℕ → ℕ := sorry

def ab : ℝ × ℝ := sorry

def nOff : ℕ := sorry

statement geom : sorry

def q1 : Fin 3 := sorry
def q2 : Fin 3 := sorry
def q3 : Fin 3 := sorry

end L43
