/-
# Types versus sets

*Sam's notes on Schröder–Bernstein have a line `(f : s → ℝ)` with `s : Set ℝ`, and the team
argues about what `s` means there. Noor: "a set is not a type, so Lean must be doing
something". This level is about that something.*

A set `s : Set ℝ` is a property of reals. A type is what goes after a colon. When you
write a set where a type is expected, as in `f : s → ℝ`, Lean turns `s` into the type
`↥s` (often shown `↑s`): the **subtype** of elements of `s`.

## Subtypes

```lean
{x : ℝ // 0 < x}     -- a type: reals packed with a proof that they are positive
{x : ℝ | 0 < x}      -- a set: the property "is positive"
```

`↥s` is the subtype `{x // x ∈ s}`. An element of a subtype is a pair `⟨x, hx⟩`: a value
`x` and a proof `hx` of the property. Lean gets them back as `y.val` (also written `↑y`
or `(y : ℝ)`, a cast) and `y.property`. Two elements are equal when their values are.

So in `f : s → ℝ`, the function only accepts elements of the subtype, and inside a
statement you see casts: `f x = f y → (x : ℝ) = y`.

## Types of this kind you will meet

* `Fin n`: the numbers `0, 1, …, n - 1`, each with a proof that it is `< n`. Numerals and
  arithmetic in `Fin n` wrap around modulo `n`. For `i : Fin n`, `(i : ℕ)` is its value.
* `ℝ≥0` (`NNReal`; the notation needs `open NNReal`): the subtype `{r : ℝ // 0 ≤ r}`.
  It has no negative numbers, so subtraction stops at `0`, as on ℕ.
* `ℕ+` (`PNat`): the positive natural numbers.

## Injective on a set, twice

Mathlib's `Set.InjOn f s` says `f` is injective on `s`: `∀ x ∈ s, ∀ y ∈ s, f x = f y → x = y`.
The same property can be said with a subtype: the restriction of `f` to `s`, a function
that only accepts elements of `s`, is `Function.Injective`. Mathlib proves the two agree
(`Set.injOn_iff_injective`).

## Your task

1. `InjOnSub f s`: `f` is injective on `s`, written with `Function.Injective` and a function
   whose domain is the subtype `s`. The referee tries it on finite sets of naturals.
2. The positive reals twice: `PosSet`, as a set, and `PosType`, as a subtype.
3. Answer the four questions.

:::more How a set becomes a type
Lean has a class `CoeSort` for "things that can stand where a type is expected". Mathlib's
instance for `Set α` sends `s` to `Set.Elem s`, which is defined as `{x // x ∈ s}`. Lean
inserts it by itself, in binders such as `(x : s)` and in arrows such as `s → ℝ`. That is
why `↑s` appears in goals and in `#check` output, where you wrote `s`.
:::

:::more Type or set?
For a property of reals you can write a set, and use the `…On` versions of definitions
(`Set.InjOn`, `ContinuousOn`, `MonotoneOn`), or a subtype, and use the plain ones on it.
Mathlib mostly prefers sets: every set lives in the same type `ℝ`, so `s ∩ t` and `s ⊆ t`
make sense, while two subtypes are two unrelated types. Subtypes appear when a structure
needs a type, as in `ℝ≥0`, `ℕ+` and `Fin n`. The restriction of `f` to `s` is called
`Set.domRestrict s f` in the pinned Mathlib (older code writes `s.restrict f`, now
deprecated).
:::

:::more Building an element of a subtype
`⟨2, h⟩ : {x : ℝ // 0 < x}` needs a proof `h : 0 < 2`. In your own files that is a short
tactic such as `by norm_num`. This is why subtypes cost more to use than sets: every value
carries a proof, and every function into a subtype must produce one.
:::
-/
namespace L19

-- `f` is injective on `s`, with `Function.Injective` and a function on the subtype `s`
def InjOnSub (f : ℕ → ℕ) (s : Set ℕ) : Prop := sorry

-- the positive reals, as a set
def PosSet : Set ℝ := sorry

-- the positive reals, as a subtype
abbrev PosType : Type := sorry

def q1 : Fin 4 := sorry
def q2 : Bool := sorry
def q3 : Fin 4 := sorry
def q4 : Fin 4 := sorry

end L19
