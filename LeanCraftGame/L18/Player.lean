/-
# Injective, surjective, inverses

*Schröder–Bernstein starts from two injections. Sam's first draft of injectivity compiles,
and every function satisfies it:*

```lean
def SamInj (f : α → β) : Prop := ∀ a₁ a₂, a₁ = a₂ → f a₁ = f a₂
```

Mathlib's definition goes the other way:

```lean
def Function.Injective (f : α → β) : Prop := ∀ ⦃a₁ a₂⦄, f a₁ = f a₂ → a₁ = a₂
```

Same output means same input: the hypothesis is about outputs, the conclusion about inputs.
The brackets `⦃ ⦄` make `a₁ a₂` *strict implicit*: they are filled in from the hypothesis
`f a₁ = f a₂` once it is given. For your own definitions, `∀ a₁ a₂, …` works just as well.

`Function.Surjective f` says every `b : β` is an output: `∀ b, ∃ a, f a = b`. The order of
the quantifiers matters (see {{level:negation}}): `∃ a, ∀ b, f a = b` says one input hits
everything. `Function.Bijective f` is `Function.Injective f ∧ Function.Surjective f`.

## Variants

* `Set.InjOn f s`: `∀ x ∈ s, ∀ y ∈ s, f x = f y → x = y`, injectivity on the points of
  `s` only. Here `∀ x ∈ s, …` is short for `∀ x, x ∈ s → …`.
* `Function.LeftInverse g f`: `∀ x, g (f x) = x`, so `g` undoes `f`.
* `Function.invFun f`: *an* inverse.

```lean
Function.invFun [Nonempty α] (f : α → β) : β → α
```

For `y` in the range of `f`, `invFun f y` is some `x` with `f x = y`. If there are several,
Lean picks one (by the axiom of choice) without saying which. `[Nonempty α]` is an
assumption in square brackets, "`α` has at least one element", which Lean finds by itself.

Remember that on ℕ, subtraction stops at zero (see {{level:numbers-casts}}).

## Your task

1. Write your own `Inj` and `Surj` for `ℕ → ℕ`, without Mathlib's names. The referee tries
   them on `n + 1`, `n - 1`, `2 n` and others.
2. `pred'`: a left inverse of `fun n => n + 1`.
3. `schroeder_bernstein`: if there are injections `α → β` and `β → α`, there is a bijection
   `α → β`. For any two types `α` and `β`.
4. `sq_injOn`: squaring, `fun x : ℝ => x ^ 2`, is injective on `[0, ∞)`.

The referee compares your statements with the intended ones by shape, and it does not unfold
Mathlib's names: say "bijection" with `Function.Bijective`, and write squaring as `x ^ 2`.
5. Answer the three questions.

:::more Applying an injectivity hypothesis
With `hf : Function.Injective f` and `h : f a = f b`, the term `hf h` is a proof of `a = b`:
Lean reads `a` and `b` off the type of `h`. That is what the strict implicit brackets are
for. With ordinary implicit brackets `{a₁ a₂}`, Lean would try to fill `a₁ a₂` as soon as
`hf` appears alone, before seeing `h`, which breaks terms like `hf.comp hg`.
:::

:::more Bijections, equivalences, embeddings
`Function.Bijective f` is a property of a function. Mathlib often prefers *data*:
`α ≃ β` (`Equiv`) is a function together with its inverse and the two proofs that they
undo each other, and `α ↪ β` (`Function.Embedding`) is a function with a proof that it is
injective. Mathlib's Schröder–Bernstein comes in both styles:
`Function.Embedding.schroeder_bernstein` concludes `∃ h, Function.Bijective h`, and
`Function.Embedding.antisymm` concludes `Nonempty (α ≃ β)`.
:::

:::more Why `invFun` needs `Nonempty`
`Function.invFun f y` must return an element of `α` even when `y` is not in the range of
`f`, so `α` cannot be empty. The definition uses `Classical.choose`, so it is
`noncomputable`: `#eval` cannot run it. `Function.leftInverse_invFun` says that it is a
left inverse when `f` is injective.
:::
-/
namespace L18

def Inj (f : ℕ → ℕ) : Prop := sorry

def Surj (f : ℕ → ℕ) : Prop := sorry

-- a left inverse of `fun n => n + 1`
def pred' : ℕ → ℕ := sorry

statement schroeder_bernstein : sorry

statement sq_injOn : sorry

def q1 : Fin 3 := sorry
def q2 : Bool := sorry
def q3 : Fin 4 := sorry

end L18
