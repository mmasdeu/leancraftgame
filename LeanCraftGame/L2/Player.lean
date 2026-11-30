/-
# Definitions and parsing

*Sam has typed eight formulas from the AM-GM notes into Lean, one `def` each, with the
formula from the notes in a comment. Everything compiles. Noor: "Compiling only means Lean
found *a* reading. Check that it's the one in the comment."*

## Functions

A definition with arguments is a function:

```lean
def cube (x : ℝ) : ℝ := x ^ 3
```

`x ^ n` is the `n`-th power of `x`. You can write the same function with `fun` (also `λ`)
and the arrow `↦` (type `\mapsto`, or write `=>`):

```lean
def cube' : ℝ → ℝ := fun x ↦ x ^ 3
```

`ℝ → ℝ` is the type of functions from reals to reals. A function of two reals has type
`ℝ → ℝ → ℝ`: it takes one real and returns a function waiting for the second. `fun x ↦`
reaches as far right as it can: `fun x ↦ x + 1` is `fun x ↦ (x + 1)`.

## Applying a function

You apply a function **without brackets**: `cube 2`, `max a b`. Brackets only group:
`cube (cube 2)` works, while `cube cube 2` is an error (it applies `cube` to the function
`cube`). Application binds tighter than every operator: in `cube a * b` the function gets
`a` alone.

## Precedence

Lean puts in the brackets you didn't write by these rules, tightest first:

1. function application, `f x`;
2. `^` (power);
3. `-x` (negation);
4. `*` and `/`;
5. `+` and `-`;
6. `=`, `≤`, `<`, then `∧`, `∨`, `→` (next world).

## Associativity

When the same level repeats, `+`, `-`, `*` and `/` group to the **left**:
`a + b + c` is `(a + b) + c`. `^` groups to the **right**: `a ^ b ^ c` is `a ^ (b ^ c)`.

`ℤ` (type `\Z`) is the integers.

## Your task

For each of Sam's definitions, answer the question next to it: does Lean read it as the
formula in the comment, for every input? Answer `true` or `false`. Then repair each
definition that doesn't, so that it computes the formula in the comment. Leave the names and
types alone. The hidden tests evaluate all eight definitions.

:::more Currying
`ℝ → ℝ → ℝ` means `ℝ → (ℝ → ℝ)`: the arrow groups to the right. So `am 2` is a function
`ℝ → ℝ`, and `am 2 4` is `(am 2) 4`. This is why application needs no brackets and no
commas: a function of several arguments takes them one at a time. Mathlib uses this all the
time, for example `(· + 1)` or `am 2` passed as a function.
:::

:::more Seeing the brackets Lean inserted
Ask Lean to print every bracket:

```lean
set_option pp.parens true in
#check fun (x : ℤ) => -x ^ 2 + 2 ^ 3 ^ 2
```

`set_option pp.numericTypes true` also shows the type of each numeral, as `(2 : ℝ)`. In an
editor, hovering over a symbol shows the term it belongs to.
:::

:::more `fun` with pattern matching
`fun` can split into cases, like a definition by cases on paper:

```lean
def f : ℕ → ℕ := fun
  | 0 => 1
  | n + 1 => 2 * f n
```

This is the same as `def f : ℕ → ℕ` followed by the two `|` lines, and close to
`fun n ↦ match n with | 0 => 1 | k + 1 => 2 * f k`.
:::
-/
namespace L2

-- (-x)²
def negSq (x : ℤ) : ℤ := -x ^ 2
def q1 : Bool := sorry

-- (f(x))²
def sqOf (f : ℝ → ℝ) (x : ℝ) : ℝ := f x ^ 2
def q2 : Bool := sorry

-- a divided by the product b·c
def ratio (a b c : ℝ) : ℝ := a / b * c
def q3 : Bool := sorry

-- 2 to the power 3², a tower of exponents
def tower : ℕ := 2 ^ 3 ^ 2
def q4 : Bool := sorry

-- a - (b + c)
def diff3 (a b c : ℤ) : ℤ := a - b - c
def q5 : Bool := sorry

-- the function x ↦ 2(x + 1): add one, then double
def addThenDouble : ℕ → ℕ := fun x ↦ x + 1 * 2
def q6 : Bool := sorry

-- f(n + 1)
def fSucc (f : ℕ → ℕ) (n : ℕ) : ℕ := f n + 1
def q7 : Bool := sorry

-- (a + b)/2, the arithmetic mean
def am (a b : ℝ) : ℝ := a + b / 2
def q8 : Bool := sorry

end L2
