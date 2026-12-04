/-
# Filters, counting and closed forms

`Finset.filter p s` keeps the elements of `s` that satisfy the condition `p`,
written as a little function `fun i => …`. (This is *selecting* from a finite
set, not the `Filter` used for convergence in T15.) `s.card` counts the
elements, and a sum can run over a filtered set:

```lean
-- the sum of the odd numbers below n
def sumOdds (n : ℕ) : ℕ := ∑ i ∈ Finset.filter (fun i => i % 2 = 1) (Finset.range n), i
```

`(Finset.filter (fun i => i % 2 = 1) (Finset.range 7)).card` is `3`, for
1, 3, 5. `∏` (type `\prod`) multiplies instead of adding; the empty product is
`1`, as the empty sum is `0`.

## Closed forms

A **closed form** has no sum in it: `1 + 2 + … + n` is `n * (n + 1) / 2`. The
referee checks such a formula against the sum for small `n`. Division in `ℕ`
rounds down, so brackets matter: `n * (n + 1) / 2` is not
`n * ((n + 1) / 2)`. Try `n = 2`.

```lean
def triFormula (n : ℕ) : ℕ := n * (n + 1) / 2
```

Divide rational numbers in `ℚ`, and cast `(i : ℚ)` *before* dividing. Negative
terms need `ℤ`: mind how `-` and `^` combine.

## Your task

`sumOdds` and `triFormula` are done. Define the other four functions. Which
end points does your set have: does it contain `0`? Does it contain `n`?
-/
namespace L35

-- the sum of the odd numbers below n (already done)
def sumOdds (n : ℕ) : ℕ := ∑ i ∈ Finset.filter (fun i => i % 2 = 1) (Finset.range n), i

-- 1 + 2 + … + n, in closed form (already done)
def triFormula (n : ℕ) : ℕ := n * (n + 1) / 2

-- how many positive numbers divide n       (numDivisors 12 is 6: 1, 2, 3, 4, 6, 12)
def numDivisors (n : ℕ) : ℕ := sorry

-- the closed form of 1³ + 2³ + … + n³: the square of 1 + 2 + … + n
-- (cubeFormula 3 is 36). Use the closed form above, not a sum.
def cubeFormula (n : ℕ) : ℕ := sorry

-- the mean of the squares 0², 1², …, (n - 1)², as a rational   (meanSquare 4 is 7/2)
def meanSquare (n : ℕ) : ℚ := sorry

-- the alternating sum 0 - 1 + 2 - 3 + … ± (n - 1), as an integer: the term for i
-- is i when i is even and -i when i is odd   (altSum 4 is 0 - 1 + 2 - 3 = -2)
def altSum (n : ℕ) : ℤ := sorry

end L35
