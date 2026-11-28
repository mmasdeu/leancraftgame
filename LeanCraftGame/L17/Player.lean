/-
# Images and preimages

*Schröder–Bernstein moves sets back and forth along functions. Before that, Noor wants the
team fluent with the two moves, images and preimages. Sam has a lemma about them too.*

A function `f : α → β` moves sets both ways:

```lean
f '' s      -- the image of s : Set α, a Set β:      {y | ∃ x, x ∈ s ∧ f x = y}
f ⁻¹' t     -- the preimage of t : Set β, a Set α:   {x | f x ∈ t}
Set.range f -- the image of everything:               {y | ∃ x, f x = y}
```

Type `''` as two apostrophes and `⁻¹'` as `\inv'`. The preimage needs no inverse function:
it exists for every `f`. For a sequence `u : ℕ → ℝ` (as in {{level:convergence}}),
`Set.range u` is the set of its terms, so "`u` is bounded above by `a`" can be written
`Set.range u ⊆ Set.Iic a`, where `Set.Iic a` is `{x | x ≤ a}`.

## Example

Take `f n = 2 * n` on ℕ and `M = {m | m % 3 = 0}`, the multiples of 3:

* `f '' M` is the multiples of 6. So `3 ∉ f '' M`.
* `f ⁻¹' M` is the `n` with `2 n` a multiple of 3: the multiples of 3. So `3 ∈ f ⁻¹' M`.

## Statements about images

The image of a union is the union of the images:

```lean
statement image_union' {α β : Type*} (f : α → β) (s t : Set α) :
    f '' (s ∪ t) = f '' s ∪ f '' t
```

`Type*` means "a type, in any universe". `α` and `β` are implicit (in `{ }`): Lean finds them
from `f`. For intersections the same claim fails. `f '' (s ∩ t)` can be smaller than
`f '' s ∩ f '' t`, when a point of `s` and a different point of `t` have the same image.

Sam's lemma, for every `f : ℕ → ℕ` and `s : Set ℕ`:

```lean
f ⁻¹' (f '' s) = s
```

The inclusion `s ⊆ f ⁻¹' (f '' s)` always holds. The other one is the question.

## Your task

1. `squares`: the perfect squares, as the range of `n ↦ n ^ 2`.
2. `evensPre`: the even numbers, as the preimage of `{m | m % 4 = 0}` under `n ↦ 2 * n`.
3. `preimage_inter'`: the preimage of `u ∩ v` under `f : α → β` is the intersection of the
   preimages. The referee compares statements binder by binder, so declare the variables
   as `image_union'` does: the types, then `f`, then the two sets.
4. A counterexample to `f '' (s ∩ t) = f '' s ∩ f '' t` on ℕ: a function `f₀`, sets `s₀`,
   `t₀`, and a point `y₀` in `f₀ '' s₀` and in `f₀ '' t₀` but not in `f₀ '' (s₀ ∩ t₀)`.
5. A counterexample to Sam's lemma: `f₁`, `s₁` and a point `x₁` in `f₁ ⁻¹' (f₁ '' s₁)`
   but not in `s₁`.

:::more Images in Mathlib
`f '' s` is notation for `Set.image f s`, and `f ⁻¹' t` for `Set.preimage f t`. Finite sets
(`Finset`, from {{level:finset}} on) have their own `Finset.image f s`, with no `''`
notation. `Set.range f` equals `f '' Set.univ` (the lemma `Set.image_univ`), but it is its own
definition, so a proof sometimes has to rewrite one into the other.
:::

:::more The lemma names
Mathlib names these facts after their shape: `Set.image_union` (`f '' (s ∪ t) = …`),
`Set.preimage_inter` (`f ⁻¹' (u ∩ v) = …`), `Set.image_inter_subset` (only `⊆` for
the image of an intersection), and `Set.preimage_image_eq`, which proves Sam's lemma with
the extra hypothesis `Function.Injective f`. Write `#check @Set.preimage_image_eq` in your
own Lean to see its arguments.
:::
-/
namespace L17

def squares : Set ℕ := sorry

def evensPre : Set ℕ := sorry

statement preimage_inter' : sorry

-- the image of an intersection
def f₀ : ℕ → ℕ := sorry
def s₀ : Set ℕ := sorry
def t₀ : Set ℕ := sorry
def y₀ : ℕ := sorry

-- Sam's lemma `f ⁻¹' (f '' s) = s`
def f₁ : ℕ → ℕ := sorry
def s₁ : Set ℕ := sorry
def x₁ : ℕ := sorry

end L17
