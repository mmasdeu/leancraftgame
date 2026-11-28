/-
# ∀ and →

*A new project: bounds, monotone functions and, at the end, convergent sequences. Noor
starts with definitions that say "for every". Your `FnUb` comes back in later levels.*

```lean
def FnPos (f : ℝ → ℝ) : Prop :=
  ∀ x, 0 < f x
```

`FnPos f` says "for every `x`, `f x` is positive". A `def` whose type is `Prop` defines a
statement, which can be true or false. `FnPos (fun x ↦ x ^ 2 + 1)` is true,
`FnPos (fun x ↦ x)` is false.

Between two statements, `→` means **implies**: `P → Q` is "if `P` then `Q`". It is
false only when `P` holds and `Q` doesn't.

## ∀ with a hypothesis

"For every `x > 0`, …" puts a hypothesis inside the quantifier. Lean writes it
`∀ x, 0 < x → …`, or `∀ x > 0, …` for short:

```lean
def PosOnPos (f : ℝ → ℝ) : Prop := ∀ x > 0, 0 < f x
```

Drop the hypothesis and you get `FnPos f`, a much stronger claim.

A **set** of reals has type `Set ℝ`. For `s : Set ℝ`, `x ∈ s` (type `\in`) is the
statement "`x` belongs to `s`", and `∀ x ∈ s, …` works like `∀ x > 0, …`. The set
`{x | 0 ≤ x}` is `[0, ∞)`, the reals `x` with `0 ≤ x`, and `∅` is the empty set. Sets get
their own world later ({{level:sets}}).

## Implicit variables

Curly brackets make a variable implicit: from `h : ∀ {x : ℝ}, 0 < x → 0 < f x` and
`hx : 0 < 2`, Lean builds `h hx : 0 < f 2`. It reads `x` off `hx`. With `∀ x` you'd
write `h 2 hx`. Mathlib's definitions often use `⦃x⦄` (type `\[[` and `\]]`), which is
implicit too.

## A preview of ∃

`∃ p, P p` says "there is a `p` with `P p`". The next level is about it. Here you need
it once.

## Your task

Write the four definitions as a paper would mean them.

* `FnUb f a`: `a` is an upper bound of `f`.
* `MonotoneOn' f s`: `f` is non-decreasing on the set `s`.
* `Lipschitz f K`: `f` is Lipschitz with constant `K`.
* `Periodic f`: `f` is periodic.

Then answer the question below the lesson.

:::more Binder notation
`∀ x > 0, P x` is notation for `∀ x, x > 0 → P x`, and `∀ x ∈ s, P x` for
`∀ x, x ∈ s → P x`. The same works with `≥`, `<`, `≤`, `≠` and `∉`. Lean prints the
short form back when it can, so `#check` shows what you wrote.
:::

:::more Mathlib's versions
Mathlib has `Monotone f`, `MonotoneOn f s`, `StrictMono f` and `Antitone f`. Its Lipschitz
condition is `LipschitzWith K f`, with `K : ℝ≥0` (a nonnegative real) and distances in
place of `|x - y|`. `Function.Periodic f c` says `∀ x, f (x + c) = f x` and has no
`c ≠ 0`: Mathlib keeps such a hypothesis out of the definition and puts it into the
theorems that need it (for example `0 < c` in `Function.Periodic.exists_mem_Ico₀`).
:::
-/
namespace L10

def FnUb (f : ℝ → ℝ) (a : ℝ) : Prop := sorry

def MonotoneOn' (f : ℝ → ℝ) (s : Set ℝ) : Prop := sorry

def Lipschitz (f : ℝ → ℝ) (K : ℝ) : Prop := sorry

def Periodic (f : ℝ → ℝ) : Prop := sorry

def q1 : Fin 4 := sorry

end L10
