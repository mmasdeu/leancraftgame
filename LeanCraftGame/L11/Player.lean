/-
# ∃, ∃! and connectives

*Sam wrote "`f` takes both signs" with a single `∃`, and no function satisfies it.
Meanwhile the Prover sent five statements with an `∃` in them, each with the sentence it
was asked to formalize. Noor wants to know which ones say what they claim.*

`∃ x, P x` says "there is an `x` with `P x`". For example, "`f` has an upper bound",
with `FnUb` from {{level:forall}}:

```lean
def FnUb (f : ℝ → ℝ) (a : ℝ) : Prop := ∀ x, f x ≤ a
def FnHasUb (f : ℝ → ℝ) : Prop := ∃ a, FnUb f a
```

To prove an `∃` statement you give a **witness**: for `FnHasUb (fun x ↦ min x 3)`, the
witness `3` works, since `min x 3` (the smaller of `x` and `3`) is at most `3`.

## Connectives

* `P ∧ Q` (type `\and`): both hold.
* `P ∨ Q` (type `\or`): at least one holds.
* `¬ P` (type `\not`): `P` fails. `x ≠ y` (type `\ne`) is `¬ (x = y)`.
* `P ↔ Q` (type `\iff`): `P` if and only if `Q`.

From tightest to loosest: `¬`, then `∧`, then `∨`, then `→` and `↔`. So `¬ P ∧ Q` is
`(¬ P) ∧ Q`, and `P ∨ Q → R` is `(P ∨ Q) → R`. `→` groups to the right:
`P → Q → R` is `P → (Q → R)`.

## The scope of ∃

`∃` (like `∀`) reaches as far right as it can. In `∃ x, P x ∧ Q x` both `P` and `Q` are
about the same `x`. "Some natural number is even and some is odd" needs two of them:
`(∃ n, Even n) ∧ (∃ n, Odd n)`. Parentheses end the scope.

`∃ x > 0, P x` is short for `∃ x, x > 0 ∧ P x`, and `∃ x ∈ s, P x` for
`∃ x, x ∈ s ∧ P x`. With `∀` the same short forms use `→` (as in {{level:forall}}).

## Exactly one

`∃! x, P x` (type `\exists!`) says there is exactly one `x` with `P x`. It means
`∃ x, P x ∧ ∀ y, P y → y = x`: a witness, and every other candidate equals it. You may
write either form.

## Your task

1. `TakesBothSigns f`: `f` takes a positive value and a negative value.
2. `HasZeroIn f a b`: `f` has a zero in the closed interval `[a, b]`.
3. `HasUniqueZero f`: `f` has exactly one zero.
4. Answer the five questions below the lesson: is the Prover's statement a faithful
   formalization of its sentence? `f : ℝ → ℝ` is fixed. `|t|` is the absolute value.

:::more Bounded ∃ and its friends
`∃ x ∈ s, P x` unfolds to `∃ x, x ∈ s ∧ P x`, and Mathlib's lemmas about it are the
ones about `∃` and `∧` (`exists_prop`, `and_assoc`). `∃ x y, P x y` is
`∃ x, ∃ y, P x y`, with no claim that `x ≠ y`. For "at most one", Mathlib has
`Set.Subsingleton s`: any two members of `s` are equal. `∃! x, P x` is `ExistsUnique P`.
:::

:::more Prop against data
`∃ x, P x` is a `Prop`: a proof of it does not let a definition compute with the witness.
`Classical.choose h` picks one anyway, without computing it, and
`Classical.choose_spec h` says it satisfies `P`. The same split shows up in `Nonempty α`
(a `Prop`: `α` has an element) against `Inhabited α` (data: a chosen element).
:::
-/
namespace L11

def TakesBothSigns (f : ℝ → ℝ) : Prop := sorry

def HasZeroIn (f : ℝ → ℝ) (a b : ℝ) : Prop := sorry

def HasUniqueZero (f : ℝ → ℝ) : Prop := sorry

def q1 : Bool := sorry
def q2 : Bool := sorry
def q3 : Bool := sorry
def q4 : Bool := sorry
def q5 : Bool := sorry

end L11
