/-
# Numbers, types and casts

*Noor's list of the AI's past mistakes has one heading in red: "numbers". A count in ℕ
that went negative, a mean that rounded, a square root that came out as 1. Each time the
formula looked right and the types were wrong.*

## Every number has a type

`2` alone has no type yet. Lean gives it the type its surroundings ask for: in `x / 2` with
`x : ℝ` it is a real. When nothing decides, it is a natural number. You can fix the type by
an **ascription** `(e : T)`, as in `(2 : ℝ)`.

The same symbols mean different operations in each type:

* `ℕ` (natural numbers) has no negatives, so subtraction stops at zero: `a - b = 0`
  whenever `a ≤ b`. Division rounds down: `7 / 2 = 3`.
* `ℤ` (integers, `\Z`) has negatives. Its `/` and `%` (remainder) are *Euclidean*: for
  `b ≠ 0`, `a = b * (a / b) + a % b` with `0 ≤ a % b < |b|`.
* `ℚ` and `ℝ` (`\Q`, `\R`) divide exactly: `(7 : ℚ) / 2` is `7/2`.
* `Fin n` is `{0, 1, …, n - 1}` with arithmetic modulo `n`.
* In `x ^ e`, the exponent is a separate number. When nothing gives it a type, it is a
  natural number, like any other numeral.

## Casts

A natural number `n` is not a real number: it is a different object of a different type.
Lean converts it with a **cast**, printed `↑n` and written `(n : ℝ)`. Lean inserts casts
on its own when types meet, but only upwards (`ℕ → ℤ → ℚ → ℝ`), never down.

Where the `↑` lands is the whole question:

* An ascription around an arithmetic expression, `(a + b * c : ℝ)`, goes down to the
  **leaves**: each variable or numeral of another type gets its own `↑`, and the
  operations are done in ℝ.
* An ascription to ℕ inside, `((a / b : ℕ) : ℝ)`, or an explicit `↑(a / b)`, does the
  operation in ℕ first and casts the result.

`#check` shows the `↑`s Lean chose, so it's the way to find out which reading you got.

## Your task

Answer the questions. Then write:

* `mean s n`: the average of `n` numbers whose sum is `s`, as an exact real number;
* `halfDown n`: ⌊n/2⌋, the number of complete pairs among `n` objects, as a real number;
* `badN`: a natural number at which the expression you did *not* choose in question 7
  differs from `(n : ℝ) - 1`.

:::more How numerals get their type
A numeral `2` is `OfNat.ofNat 2`: each type with numerals has an `OfNat` instance. When
elaboration ends and the type of a numeral is still unknown, Lean uses a *default
instance*, and the default for numerals is `ℕ`. That is why `#eval 7 / 2` prints `3`. Writing
`set_option pp.numericTypes true` makes `#check` print every numeral with its type, as
`(2 : ℕ)`.
:::

:::more Where Lean puts `↑`
`+`, `-`, `*`, `/` and `^` are elaborated together as one tree. Lean collects the leaves,
finds the largest type among them and the expected type (here ℕ < ℤ < ℚ < ℝ), and inserts
a cast at each leaf of a smaller type. So `(n - 1 : ℝ)` is `↑n - 1`, while
`((n - 1 : ℕ) : ℝ)` is `↑(n - 1)`. A function application is a leaf: in `(f n : ℝ)` with
`f : ℕ → ℕ`, the result `f n` is cast, and `f` still works in ℕ inside.
:::

:::more Cast lemmas and tactics
In your own Lean, `push_cast` moves casts towards the leaves, `norm_cast` moves them out,
and `exact_mod_cast` closes a goal that matches a hypothesis up to casts. The lemmas show
where moving a cast needs a hypothesis:

```lean
Nat.cast_sub  : m ≤ n → ((n - m : ℕ) : R) = n - m
Nat.cast_pred : 0 < n → ((n - 1 : ℕ) : R) = n - 1
Nat.cast_div  : n ∣ m → (n : K) ≠ 0 → ((m / n : ℕ) : K) = m / n
Nat.cast_le   : (m : α) ≤ n ↔ m ≤ n
```
:::
-/
import Mathlib.Algebra.Order.Floor.Semifield

namespace L3

-- `(-7 : ℤ) / 2`
def q1 : Fin 4 := sorry
-- `(-7 : ℤ) % 2`
def q2 : Fin 4 := sorry
-- `(2 : ℕ) - 5`
def q3 : Fin 4 := sorry
-- `(3 : Fin 4) + 1`
def q4 : Fin 4 := sorry
-- `(4 : ℝ) ^ (1 / 2)`
def q5 : Fin 4 := sorry
-- `((7 : ℕ) / 2 : ℝ)`
def q6 : Fin 4 := sorry
-- which expression equals `(n : ℝ) - 1` for every `n : ℕ`?
def q7 : Fin 4 := sorry

-- the average of n numbers whose sum is s, as an exact real number
def mean (s n : ℕ) : ℝ := sorry

-- ⌊n/2⌋, the number of complete pairs among n objects, as a real number
def halfDown (n : ℕ) : ℝ := sorry

-- an n where the expression you did not choose in question 7 differs from (n : ℝ) - 1
def badN : ℕ := sorry

end L3
