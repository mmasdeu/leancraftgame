/-
# Junk values and missing hypotheses

*Sam wrote five helper statements for the AM-GM file on Friday, fast. Before they go to
the Prover, Noor wants each one judged: true or false, and the false ones repaired.*

## Every function is total

In Mathlib, `x / y`, `√x` and `Real.log x` are defined for every input. Where a textbook
says "undefined", Mathlib returns a **junk value**:

* `x / 0 = 0` and `0⁻¹ = 0` (`x⁻¹` is the inverse `1 / x`, typed `\inv`);
* `√x = 0` when `x < 0`;
* `Real.log 0 = 0`, and `Real.log (-x) = Real.log x`: the log of a negative number is the
  log of its absolute value;
* in `ℕ`, `a - b = 0` when `a ≤ b` (truncated subtraction).

So no error stops a statement at a bad input. A statement about `x / y` claims something
at `y = 0` too, and there it may be false. It may also be true *because* of the junk
value: `x / 0 = 0` makes `0 / 0 ≤ 1` true.

## Repairs

A false statement is repaired by a hypothesis that rules out the bad inputs. Take the
**weakest** one that works. If `y = 0` is the only bad case, write `(hy : y ≠ 0)` (`≠` is
"not equal", typed `\ne`), not `(hy : 0 < y)`: the stronger hypothesis makes the theorem
useless for negative `y`. Mathlib's own lemmas follow this rule.

## Your task

```lean
-- Sam's statements
statement s1 (a b : ℕ) : (a - b) ^ 2 = a ^ 2 - 2 * a * b + b ^ 2
statement s2 (x y : ℝ) : x / y * y = x
statement s3 (x : ℝ) : (x⁻¹)⁻¹ = x
statement s4 (x y : ℝ) : Real.log (x * y) = Real.log x + Real.log y
statement s5 (x y : ℝ) (hx : 0 ≤ x) : √(x * y) = √x * √y
```

**Part A.** Judge each statement. For a true one, answer `none`. For a false one, answer
`some` and a counterexample: values that satisfy the hypotheses and break the conclusion,
such as `some (3, 4)` for `a = 3`, `b = 4`. Use small numbers: the referee computes, it
doesn't search.

**Part B.** `s2` and `s4` are false. Repair each: write it in full, with Sam's variables
and the weakest hypotheses that make it true.

:::more Why functions are total
A Lean function must return a value for every input of its type, so division, roots and
logarithms need a value at their bad points. Mathlib picks the one that makes the most
lemmas true without side conditions: `x / 0 = 0`, `(0 : ℝ)⁻¹ = 0`, `√x = 0` for `x < 0`,
`Real.log 0 = 0`, `Real.log (-x) = Real.log x`, `0 ^ 0 = 1`, `sInf ∅ = 0` on ℝ, and the sum
`∑' n, f n` of a series that does not converge is `0`. Lemmas that need the honest value
carry the hypothesis: `div_mul_cancel₀` asks for `b ≠ 0`, `Real.sqrt_sq` for `0 ≤ a`.
:::

:::more Junk values in auditing
A statement that is true only because of a junk value is usually not the statement the
paper meant. `∀ x : ℝ, x / x ≤ 1` is a theorem, but it says nothing interesting at `0`.
When an AI's statement holds without the hypothesis the paper had, check whether a junk
value is doing the work.
:::
-/
namespace L9

-- Part A: `none` (true) or `some` counterexample (false)
def c1 : Option (ℕ × ℕ) := sorry
def c2 : Option (ℝ × ℝ) := sorry
def c3 : Option ℝ := sorry
def c4 : Option (ℝ × ℝ) := sorry
def c5 : Option (ℝ × ℝ) := sorry

-- Part B
statement s2_fixed : sorry

statement s4_fixed : sorry

end L9
