/-
# If … then, and bounded quantifiers

Mathematicians write "for all n ≥ N" and "there is an n > 0". Lean (with
Mathlib) has the same shorthand, and it hides a connective:

* `∀ n ≥ N, P n` means `∀ n, n ≥ N → P n`;
* `∃ n > 0, P n` means `∃ n, n > 0 ∧ P n`.

`p → q` reads "**if** `p` **then** `q`" (type `\to`, or write `->`). It is true
whenever `p` is false: an implication with a false premise says nothing.

So: under `∀` the bound becomes an **implication**, under `∃` a
**conjunction**. Swap them and the statement changes completely:

* `∀ n, n ≥ 3 ∧ P n` says that *every* `n`, even `0`, is at least 3: false.
* `∃ n, n > 0 → f n = 0` is true for *every* `f`: take `n = 0`, then `0 > 0`
  is false and the implication holds trivially.

The same shorthand works with `≤`, `<`, `≠` and `∈`. A `Finset ℕ` is a finite
set of numbers such as `{1, 3, 5}`; `x ∈ s` says that `x` belongs to `s`.
`∀ x ∈ s, P x` is true for the empty set.

```lean
def AllBig (s : Finset ℕ) : Prop := ∀ x ∈ s, 10 ≤ x
```

## Your task

`AllBig` is done. Define `HasPositiveRoot f`, `EventuallyConstant u`,
`PositiveBelow u k` and `HasEvenMember s`.
-/
namespace L20

-- every member of s is at least 10 (already done)
def AllBig (s : Finset ℕ) : Prop := ∀ x ∈ s, 10 ≤ x

-- f is zero at some n other than 0
def HasPositiveRoot (f : ℕ → ℕ) : Prop := sorry

-- from some index on, u stays at one fixed value
def EventuallyConstant (u : ℕ → ℕ) : Prop := sorry

-- every term of u with index below k is positive
def PositiveBelow (u : ℕ → ℕ) (k : ℕ) : Prop := sorry

-- some member of s is even
def HasEvenMember (s : Finset ℕ) : Prop := sorry

end L20
