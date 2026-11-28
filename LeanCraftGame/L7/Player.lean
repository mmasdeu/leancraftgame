/-
# Stating theorems from a paper

*Noor's AM-GM draft is written for people. Four of its claims must go to the Prover, and the
Prover proves whatever you write. So the paper's unwritten conventions have to become Lean.*

## The `statement` command

A Mathlib theorem has a name, **binders** (variables and hypotheses, before the colon) and
a conclusion (after it). This game adds `statement`, a theorem without its proof:

```lean
statement add_pos' {a b : ℝ} (ha : 0 < a) (hb : 0 < b) : 0 < a + b
```

It says: for all reals `a` and `b`, if `0 < a` and `0 < b`, then `0 < a + b`.

* `(a b : ℝ)` or `{a b : ℝ}`: variables. Both mean "for all". With `{ }` a user lets Lean
  infer them.
* `(ha : 0 < a)`: a hypothesis. It means "*if* `0 < a`". The name `ha` is for proofs.
* A hypothesis before the colon and an `→` after it are the same thing:
  `statement add_pos' : ∀ a b : ℝ, 0 < a → 0 < b → 0 < a + b` says the same.

Mathlib writes separate hypotheses as separate binders, `(ha : 0 < a) (hb : 0 < b)`,
not as one `(h : 0 < a ∧ 0 < b)`. Write them that way here too.

## From the paper to Lean

A paper leaves things implicit, and you decide them:

* **Types.** `n` in `xⁿ` is a natural number (`n : ℕ`); `x` is real. With `n : ℕ` and
  `x : ℝ`, Lean reads `n * x` as `↑n * x`: it inserts the cast `↑` from ℕ to ℝ for you.
* **Hypotheses.** "For nonnegative reals" or "for `x ≥ -1`" become hypotheses. Leave one
  out and the statement may be false, and the Prover would then prove a negation instead.
* **Notation.** `√x` (type `\sqrt`) is `Real.sqrt x`. It applies to the next thing only,
  so `√a * b` is `(√a) * b`; write `√(a * b)` for the root of the product. `|x|` is the
  absolute value (type the bar key). `xⁿ` is `x ^ n`.
* **Connectives.** `P ∧ Q` (`\and`) is "both", `P ∨ Q` (`\or`) is "at least one", and
  `P ↔ Q` (`\iff`) is "`P` if and only if `Q`".

## How the referee reads your statement

It compares yours with the intended one: the same variables, in the order the claim
names them, then the hypotheses, in any order, then the conclusion. Harmless differences
are fine: variable names, `( )` or `{ }`, `b ≥ a` for `a ≤ b`, `b * a` for `a * b`. A
false statement gets a counterexample (❌). A true statement of another shape gets ❓,
because no proof can tell two true statements apart.

## Your task

State the four claims. The names are in the editor; the types and the hypotheses are
yours to choose.

1. `amgm`: for nonnegative reals `a` and `b`, `√(ab) ≤ (a + b) / 2`.
2. `bernoulli`: for every real `x ≥ -1` and every natural number `n`, `(1 + x)ⁿ ≥ 1 + nx`.
3. `abs_lt'`: for reals `x` and `y`, `|x| < y` exactly when `x` lies strictly between
   `-y` and `y`.
4. `abs_add_lt`: for reals `a` and `b` of strictly opposite signs, `|a + b| < |a| + |b|`.
   Say "strictly opposite signs" with a single hypothesis, an inequality.

:::more Hypotheses before or after the colon
`statement foo (h : P) : Q` and `statement foo : P → Q` are the same proposition, and so are
`(x : ℝ) : P x` and `: ∀ x : ℝ, P x`. Mathlib puts what it can before the colon, because
those binders are then named and can be given as named arguments, `foo (h := …)`.
:::

:::more How an autoformalization arrives
An AI that formalizes a paper gives you real Lean, not this game's `statement`:

```lean
theorem amgm (a b : ℝ) (ha : 0 ≤ a) (hb : 0 ≤ b) : √(a * b) ≤ (a + b) / 2 := by
  sorry
```

Read it exactly as a `statement`: the part before `:=` is the claim, and the proof (or
`sorry`) after it does not change what is claimed. Auditing is reading that part.
:::

:::more Why Mathlib prefers `≤` to `≥`
Mathlib states its lemmas with `≤` and `<`. `a ≥ b` is notation for `b ≤ a`, so the two
are the same proposition, but lemma names and search tools follow the `≤` form:
`one_add_mul_le_pow` has the conclusion `1 + n * a ≤ (1 + a) ^ n`.
:::
-/
namespace L7

statement amgm : sorry

statement bernoulli : sorry

statement abs_lt' : sorry

statement abs_add_lt : sorry

end L7
