/-
# Bounded, monotone, injective

Four classic properties of a function, each with a plausible-looking wrong
version. `u : ℕ → ℤ` is a sequence of integers; `f : ℕ → ℕ` a function.

* `Bounded u`: the terms stay in a band, **on both sides**. Use the absolute
  value `|x|` (type `|`, then `x`, then `|`), and take `M` to be a natural
  number: Lean inserts the cast for you.
* `NonDecreasing u`: the sequence never goes down, **between any two
  positions**: if `m ≤ n` then `u m ≤ u n`.
* `Injective f`: different inputs give different outputs. Said without
  negations: whenever `f a = f b`, then `a = b`.
* `Surjective f`: every number `y` is hit: there is some `x` with `f x = y`.

Mind the order of quantifiers (`∃ M, ∀ n, …` says that one `M` works for every
`n`) and the direction of each arrow (`f a = f b → a = b` is not the same as
`a = b → f a = f b`, which is true for every function).

```lean
def Constant (u : ℕ → ℤ) : Prop := ∀ m n, u m = u n
```

The referee will try your definitions on functions such as `fun n => -(n : ℤ)`
(0, -1, -2, …), `fun n => n - 1` and `fun n => 2 * n`. Press **Run tests** to
see the report.

Hint: decide *by hand* what each property should say about each of these
before you press the button.
-/
import Mathlib.Tactic

namespace L24

-- all terms are equal (already done)
def Constant (u : ℕ → ℤ) : Prop := ∀ m n, u m = u n

-- the terms stay between -M and M for one fixed M
def Bounded (u : ℕ → ℤ) : Prop :=
  sorry

-- if m ≤ n then u m ≤ u n
def NonDecreasing (u : ℕ → ℤ) : Prop :=
  sorry

-- different inputs have different outputs
def Injective (f : ℕ → ℕ) : Prop :=
  sorry

-- every y is the output of some x
def Surjective (f : ℕ → ℕ) : Prop :=
  sorry

end L24
