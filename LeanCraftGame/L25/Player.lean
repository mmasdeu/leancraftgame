/-
# Big operators and casts

*In {{level:recursion}} you wrote sums by recursion. Noor wants them written the Mathlib
way, and Sam has already pushed a harmonic number that computes `1` far too often.*

Mathlib writes finite sums and products with **big operators**:

```lean
∑ i ∈ Finset.range 5, i ^ 2                    -- 0 + 1 + 4 + 9 + 16 = 30
∏ i ∈ Finset.Icc 1 4, i                        -- 1 · 2 · 3 · 4 = 24
∑ p ∈ (Finset.range 10).filter Nat.Prime, p    -- 2 + 3 + 5 + 7 = 17
```

`∑ i ∈ s, f i` is the sum of `f i` over the `i` in the finset `s` (type `\sum`,
`\prod`). The index `i` is bound, so `∑ j ∈ s, f j` is the same sum. An empty sum is `0`,
an empty product is `1`.

## Where the sum lives

A sum has the type of its terms, and the terms get their type the way every expression
does ({{level:numbers-casts}}): from the types in sight, and failing that, ℕ. So in ℕ,
`∑ i ∈ Finset.Icc 1 3, 1 / i` is `1 + 0 + 0 = 1`, since `1 / 2 = 0` in ℕ. Sam's version:

```lean
def samH (n : ℕ) : ℚ := ((∑ i ∈ Finset.Icc 1 n, 1 / i : ℕ) : ℚ)
```

The ascription `(… : ℕ)` makes Lean compute the whole sum in ℕ. Only then does `↑` turn the
result into a rational. Moving one ascription changes the meaning:

```lean
∑ i ∈ Finset.Icc 1 n, (1 / i : ℚ)      -- each term is 1 / ↑i, in ℚ
```

Here `(1 / i : ℚ)` asks for a rational, so Lean computes `1 / ↑i` with `↑i : ℚ`.

## Counting

To count things, build their finset and take `card`. `s ×ˢ t` (type `\times\^s`) is the
finset of pairs `(i, j)` with `i ∈ s` and `j ∈ t`, and `p.1`, `p.2` are the coordinates of
a pair `p`. `Finset.powersetCard k s` is the finset of the subsets of `s` with `k` elements.

## Your task

1. `H n = 1 + 1/2 + ⋯ + 1/n`, a rational number.
2. `pairsLt n`: the number of pairs `(i, j)` of natural numbers with `i < j < n`.
3. `gauss_formula`: for every natural number `n`, `0 + 1 + ⋯ + n = n (n + 1) / 2`, in ℕ (the
   division is exact).
4. `odd_sum`: for every natural number `n`, the sum of `2i − 1` over `0 ≤ i < n` is
   `n² − 2n`. The first term is `−1`, so state it in ℤ, and make sure it is true.
5. Answer the question.

:::more Sum syntax
`∑ x ∈ s, f x` is notation for `Finset.sum s f`, and `∏` for `Finset.prod`. Older code
writes `∑ x in s, f x` and starts with `open BigOperators`; the pinned Mathlib reads the
`∈` form. `Finset.sum_range_succ` peels off the last term of `∑ i ∈ Finset.range (n + 1)`,
the usual first step of an induction. Mathlib's own harmonic numbers are `harmonic : ℕ → ℚ`,
defined with `Finset.range n` and `(↑(i + 1))⁻¹`, which avoids the `1 / 0` term.
:::

:::more Casts through sums
`Nat.cast_sum` says `↑(∑ x ∈ s, f x) = ∑ x ∈ s, ↑(f x)`: a cast of a sum of naturals is
the sum of the casts. That is why Sam's `samH` is wrong only because of the division: with
`+` alone the cast could go in or out. The tactic `push_cast` moves casts inwards with lemmas
of this kind, and `norm_cast` moves them back out.
:::

:::more Sums over a whole type
`∑ i : Fin n, f i` sums over every element of the type `Fin n`. It is
`∑ i ∈ Finset.univ, f i`, and `Finset.univ` exists only for a type with an instance
`[Fintype α]`, which {{level:pigeonhole}} explains.
:::
-/
import Mathlib.Tactic

namespace L25

-- Sam's harmonic number (given, don't edit)
def samH (n : ℕ) : ℚ := ((∑ i ∈ Finset.Icc 1 n, 1 / i : ℕ) : ℚ)

-- H n = 1 + 1/2 + ⋯ + 1/n
def H (n : ℕ) : ℚ := sorry

-- the number of pairs (i, j) with i < j < n
def pairsLt (n : ℕ) : ℕ := sorry

-- for every n : ℕ, 0 + 1 + ⋯ + n = n (n + 1) / 2, in ℕ
statement gauss_formula : sorry

-- for every n : ℕ, the sum of 2i − 1 over 0 ≤ i < n is n² − 2n, in ℤ
statement odd_sum : sorry

-- Question 1
def q1 : Fin 4 := sorry

end L25
