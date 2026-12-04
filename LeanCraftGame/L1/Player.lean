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
left. A line starting with `--` is a comment. Press **Run tests** (or
`Ctrl`+`Enter`): ✓ is a passed test, ✗ a failed one, and a **Hint** appears
under a failed test after a failed run.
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
