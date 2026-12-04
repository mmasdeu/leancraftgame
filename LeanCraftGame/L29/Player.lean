/-
# Mathlib's names, for any type

Mathlib already defines thousands of notions, and states them **once**, for
every type where they make sense. Real definitions reuse them:

* `Even n`, `Nat.Prime p`, `Function.Injective f`, `Monotone u`;
* `a ∣ b`: `a` divides `b`, so `3 ∣ 12` is true. The bar is **not** the
  keyboard `|`: type `\|` or `\mid`.

Names live in *namespaces*, and **dot notation** saves typing: for `p : ℕ`,
`p.Prime` means `Nat.Prime p`. Beware of near-misses: `Prime p` (without
`Nat.`) is a more general notion, and `Even n` is `∃ r, n = r + r`, not
`n % 2 = 0`.

```lean
def EvenBelow {α : Type*} [Preorder α] (u : ℕ → α) (B : α) : Prop :=
  ∀ n, Even n → u n ≤ B
```

* `{α : Type*}` says "for any type `α`". The braces make it **implicit**: Lean
  works `α` out from `u` and `B`.
* `[Preorder α]` is an **instance argument**: `α` must come with a `≤` that
  behaves like an order. Lean finds it for ℕ, ℤ, ℚ, ℝ. Forget it and Lean says
  *failed to synthesize LE α*.
* `[LinearOrder α]` also says that any two elements compare, which `if a ≤ b
  then … else …` needs (otherwise: *failed to synthesize Decidable*). Ask for
  as little as you need.

## Your task

`EvenBelow` is done. Define `TwinPrime` and `CommonDivisor` with Mathlib's
notions, then make `Between` and `largest` work for every ordered type, not
only ℕ (the tests use ℕ, ℤ and ℚ).
-/
namespace L29

-- every term of u at an even index is at most B (already done)
def EvenBelow {α : Type*} [Preorder α] (u : ℕ → α) (B : α) : Prop :=
  ∀ n, Even n → u n ≤ B

-- p and p + 2 are both prime          (TwinPrime 5 is true: 5 and 7)
def TwinPrime (p : ℕ) : Prop := sorry

-- d divides both a and b              (CommonDivisor 3 6 9 is true)
def CommonDivisor (d a b : ℕ) : Prop := sorry

-- a ≤ x ≤ b, in any ordered type     (Between 2 5 3 is true)
def Between (a b x : ℕ) : Prop := a ≤ x ∧ x ≤ b

-- the larger of a and b, in any linearly ordered type
def largest (a b : ℕ) : ℕ := if a ≤ b then b else a

end L29
