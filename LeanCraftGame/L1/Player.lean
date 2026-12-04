/-
# Definitions and functions

Welcome! In this game you write **definitions** in Lean, a language for
mathematics. You never write proofs: a hidden *referee* tests your definitions
and reports what it finds.

## A definition gives a name to a value

```lean
def year : Nat := 2025
```

* `def` says "I am defining something", `year` is the name you choose.
* After the colon `:` comes the **type**. `Nat` means *natural numbers*:
  0, 1, 2, 3, … (`String` is text in double quotes, like `"hello"`.)
* After `:=` comes the value.

A definition can use the names defined before it.

## A function has an input

```lean
def double (n : Nat) : Nat := 2 * n
```

`(n : Nat)` is the **input**; the type after the colon is the type of the
output. Use a function by writing its name, a space, then the input:
`double 5` is `10`. No brackets, no commas; brackets only group things:
`double (2 + 3)` is `10`, but `double 2 + 3` is `7`.

## Arithmetic

`+` add, `-` subtract, `*` multiply, `/` divide, `%` remainder.
On natural numbers, division drops the remainder (`7 / 2` is `3`, and
`7 % 2` is `1`), and subtraction stops at zero (`3 - 5` is `0`, not `-2`).

## How to play

Replace every `sorry` with a value; the tests only run once no `sorry` is
left. A line starting with `--` is a comment. Spelling counts: `Nat` is a
type, `nat` is nothing at all.

Press **Run tests** (or `Ctrl`+`Enter`). Each test appears in the report as
✓ (as expected), ✗ (the referee proved the opposite: it shows the input that
broke your definition) or ? (it could not decide). Most tests are hidden (▢)
and show up when they fail, so ask yourself which inputs could break your
definition. A run stops at the first ✗; the ▶ next to a test runs only that
one. After a failed run, a failing test offers a **Hint**, and each further
failed run unlocks the next step. The level is cleared when every test passes
on the same code.

If Lean cannot read your code, the editor marks the line and the message
appears under it: click it to jump there, and read the *first* error first.
-/
namespace L1

-- The answer to life, the universe and everything.
def answer : Nat := sorry

-- The name of this programming language, as text.
def language : String := sorry

-- half the input, rounded down   (half 8 is 4, half 7 is 3)
def half (n : Nat) : Nat := sorry

-- the last digit of the input, in base ten   (lastDigit 427 is 7)
def lastDigit (n : Nat) : Nat := sorry

-- how far the input is below the answer, or 0 if it is not below   (untilAnswer 40 is 2, untilAnswer 50 is 0)
-- Use `answer` in the definition.
def untilAnswer (n : Nat) : Nat := sorry

end L1
