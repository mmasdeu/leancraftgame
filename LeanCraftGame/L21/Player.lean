/-
# Casts in statements: irrational roots

*Three parts of the library need "`√2` is irrational", each in its own language: on ℝ, on
ℚ and on ℕ. Noor also wants the version for any prime `p`, and one more inequality that
mixes ℕ and ℝ. Each statement must have exactly the hypotheses that make it true.*

The classical proof: if `√2 = m / n` in lowest terms, then `m² = 2 n²`, which is
impossible. So the fact has a version on ℕ with no `√` at all. "Lowest terms" is the
`Nat.Coprime` of {{level:divisibility}}.

## Mathlib's `Irrational`

```lean
def Irrational (x : ℝ) : Prop := x ∉ Set.range ((↑) : ℚ → ℝ)
```

`(↑) : ℚ → ℝ` is the cast from rationals to reals, written as a function with no name.
Its range (see {{level:images}}) is the reals that are rational. `√2` is `Real.sqrt 2`
(type `\sqrt`, then `2`).

## Casts in statements

`q : ℚ` and `√2 : ℝ` have different types, so Lean reads `q = √2` as `(q : ℝ) = √2`,
shown `↑q = √2`. There is no cast the other way. When the types aren't obvious, write the
cast yourself. "No rational squares to 2" can be said on ℚ or on ℝ:

```lean
¬ ∃ q : ℚ, q ^ 2 = 2
¬ ∃ q : ℚ, (q : ℝ) ^ 2 = 2
```

The cast goes on the variables, before any operation that differs between the two types
(see {{level:numbers-casts}}): `((n / 2 : ℕ) : ℝ)` divides in ℕ first, and `(n : ℝ) / 2`
divides in ℝ.

## Hypotheses that matter

Without `Nat.Coprime m n`, the ℕ version is false: `m = n = 0` gives `0 = 0`. For a prime
`p` in place of `2`, ask for `n ≠ 0` instead of coprimality.

## Your task

1. `irr_sqrt2`: `√2` is irrational, with `Irrational`.
2. `no_rat_sqrt`: no rational number, cast to ℝ, equals `√2`.
3. `sqrt2_nat`: for all natural numbers `m` and `n`, if they are coprime then
   `m ^ 2 ≠ 2 * n ^ 2`.
4. `prime_sqrt`: the version for a prime `p`, with whatever hypotheses it needs. The
   referee compares statements binder by binder, so declare the three variables first
   (`m n p : ℕ`, in brackets of your choice). The hypotheses may then come in any order.
5. `ratio_lt`: for every natural number `n`, `n / (n + 1) < 1`, the fraction you would
   write on paper.

:::more The cast function
`(↑)` is notation for `fun x => ↑x`, where `↑x` is the cast that Lean would insert by
itself. For `ℚ → ℝ` it is `Rat.cast`, and `Irrational x` unfolds to
`x ∉ Set.range Rat.cast`. `#print Irrational` shows this in your own Lean. Mathlib's
version of task 1 is `irrational_sqrt_two`, and of task 4 (in its `√` form)
`Nat.Prime.irrational_sqrt : p.Prime → Irrational √↑p`.
:::

:::more Moving casts
Lemmas such as `Nat.cast_pow : ((m ^ n : ℕ) : R) = (m : R) ^ n` and `Nat.cast_mul` move a
cast past an operation. Subtraction and division need hypotheses (`Nat.cast_sub` wants
`m ≤ n`), because they differ between ℕ and ℝ. In your own proofs, the tactics `push_cast`
(casts towards the leaves) and `norm_cast` (casts out of the way) do this for you.
:::

:::more Rationals in normal form
A rational `q` is stored in lowest terms: `q.num : ℤ` and `q.den : ℕ`, with `q.den ≠ 0` and
`Nat.Coprime q.num.natAbs q.den`. So "write `q = m / n` in lowest terms" is free in Lean,
and the ℕ version of task 3 is close to what a Lean proof of task 1 uses.
:::
-/
namespace L21

statement irr_sqrt2 : sorry

statement no_rat_sqrt : sorry

statement sqrt2_nat : sorry

statement prime_sqrt : sorry

statement ratio_lt : sorry

end L21
