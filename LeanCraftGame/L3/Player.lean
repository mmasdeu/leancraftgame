/-
# Making choices

## Several inputs

Put several inputs in parentheses. Inputs of the same type can share one pair:

```lean
def add3 (a b c : Nat) : Nat := a + b + c
```

You call it by listing the inputs in order: `add3 1 2 3` is `6`.

## `if … then … else …`

```lean
def biggest (a b : Nat) : Nat :=
  if a ≤ b then b else a
```

If the condition holds, the result is the `then` part; otherwise it is the
`else` part. Both parts are required and must have the same type.

## Conditions

`a = b` equal · `a ≠ b` different · `a < b` less · `a ≤ b` less or equal ·
`a > b` greater · `a ≥ b` greater or equal.

`≤`, `≥` and `≠` are not on your keyboard. In the editor, type `\le`,
`\ge`, `\ne` and then a space. You can also write `<=` and `>=`.
Typing `∀` and friends: click **Symbols** at the top right of the page. It lists every symbol with the keys to type it, and has typing practice.

Note that `=` is not an instruction to store a value, as in many programming
languages: it is a statement, "is equal to".

## Your task

`biggest` is already written, so you can read it. Define the other three
functions in the same style. `clamp` needs an `if` inside an `else`: write
`if … then … else if … then … else …`.
-/
namespace L3

-- the larger of two numbers (already done)
def biggest (a b : Nat) : Nat :=
  if a ≤ b then b else a

-- force x into the interval from lo to hi: too small becomes lo, too large becomes hi
--                                      (clamp 3 8 1 is 3, clamp 3 8 5 is 5, clamp 3 8 20 is 8)
def clamp (lo hi x : Nat) : Nat := sorry

-- the absolute value of the difference, |a - b|      (absDiff 10 4 is 6, absDiff 4 10 is 6)
def absDiff (a b : Nat) : Nat := sorry

-- one step of the Collatz sequence: halve an even number, otherwise take 3n + 1
--                                      (collatz 6 is 3, collatz 7 is 22)
def collatz (n : Nat) : Nat := sorry

end L3
