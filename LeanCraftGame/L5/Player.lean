/-
# Reading Mathlib signatures

*Much of the AM-GM project is already in Mathlib, and Noor wants nothing stated twice. So
you read first: what does a Mathlib theorem promise, and what must you give it?*

## What `#check @` prints

```lean
#check @add_pow_two
-- @add_pow_two : ∀ {α : Type u_1} [inst : CommSemiring α] (a b : α),
--   (a + b) ^ 2 = a ^ 2 + 2 * a * b + b ^ 2
```

The `@` asks for every argument, hidden ones included. Read it left to right:

* `{α : Type u_1}`: an **implicit** argument. Lean works it out from the others. Read
  `Type u_1` as "some type" (`u_1` is a universe level, which you can ignore).
* `[inst : CommSemiring α]`: an **instance** argument. Lean finds it in its library: it
  must know that `α` has `+` and `*` with the usual laws, commutative, without
  subtraction (a *commutative semiring*: ℕ, ℤ, ℝ are ones). If Lean finds no instance,
  the theorem does not apply to that type ("failed to synthesize").
* `(a b : α)`: **explicit** arguments. You write them: `add_pow_two x y`.
* After the last comma, the conclusion.

Hypotheses are explicit too, and `#check` often prints them as arrows without names:
`P → Q` means "give a proof of `P`, get `Q`". The documentation shows the same theorem
with names, `(h : P) : Q`.

## Using a theorem

You write the explicit arguments in order, and nothing else. A proof of a numeric fact can
be written in place: `(by norm_num)` proves `(0 : ℝ) ≤ 2` (`norm_num` is a tactic that
checks arithmetic). Implicit arguments are fixed by what you pass: from `hx : x ≤ 1`,
Lean learns which `x`. Two ways to give an implicit argument yourself:
`add_pow_two (α := ℝ)` names it, and `@add_pow_two ℝ _ 2 3` writes all of them, with `_`
for what Lean should find.

A fourth bracket, `⦃x⦄`, is **strict implicit**: Lean fills it in only once a later
explicit argument is given. `s ⊆ t` unfolds to `∀ ⦃a⦄, a ∈ s → a ∈ t`, so with
`h : s ⊆ t` and `hx : 2 ∈ s`, `h hx` proves `2 ∈ t`, while `h` alone stays a proof of
`s ⊆ t`.

Some instance arguments are not about the type at all but about one object. `[Fact p.Prime]`
asks Lean to find a proof that the number `p` is prime. Such an argument is a hypothesis
in disguise.

## Your task

Answer the questions below the lesson. They are about these signatures, as `#check @`
prints them in the pinned Mathlib. `⊥` is read "bottom"; you don't need to know what
`Tendsto` or `𝓝` mean.

```lean
@mul_le_mul : ∀ {α : Type u_1} [inst : Mul α] [inst_1 : Zero α] [inst_2 : Preorder α]
  {a b c d : α} [PosMulMono α] [MulPosMono α],
  a ≤ b → c ≤ d → 0 ≤ c → 0 ≤ b → a * c ≤ b * d

@pow_le_pow_left₀ : ∀ {M₀ : Type u_1} [inst : MonoidWithZero M₀] [inst_1 : Preorder M₀]
  {a b : M₀} [PosMulMono M₀] [MulPosMono M₀],
  0 ≤ a → a ≤ b → ∀ (n : ℕ), a ^ n ≤ b ^ n

@le_div_iff₀ : ∀ {G₀ : Type u_1} [inst : GroupWithZero G₀] [inst_1 : PartialOrder G₀]
  [MulPosReflectLT G₀] {a b c : G₀}, 0 < c → (a ≤ b / c ↔ a * c ≤ b)

@tendsto_nhds_unique : ∀ {X : Type u_1} {Y : Type u_2} [inst : TopologicalSpace X]
  [T2Space X] {f : Y → X} {l : Filter Y} {a b : X} [l.NeBot],
  Tendsto f l (𝓝 a) → Tendsto f l (𝓝 b) → a = b

@Finset.card_image_of_injective : ∀ {α : Type u_1} {β : Type u_2} {f : α → β}
  [inst : DecidableEq β] (s : Finset α),
  Function.Injective f → (Finset.image f s).card = s.card
```

`Function.Injective f` unfolds to `∀ ⦃a₁ a₂ : α⦄, f a₁ = f a₂ → a₁ = a₂`.

:::more `@foo` and named arguments
`@foo` turns every argument into an explicit one, in order, so `@add_pow_two ℝ _ 2 3` is
`add_pow_two (2 : ℝ) 3`. A named argument `foo (n := 5)` fills the argument called `n`,
whatever its bracket, and leaves the others as they were. Both are handy when Lean cannot
guess an implicit argument, for instance `pow_le_pow_left₀ (M₀ := ℝ)`.
:::

:::more Strict implicit arguments
With `{a₁ a₂}` instead of `⦃a₁ a₂⦄`, writing `hf` for `hf : Function.Injective f` would
at once insert two unknowns `?a₁ ?a₂`, and `hf` would stop being a proof of
`Function.Injective f`. The strict brackets wait for the next explicit argument, so `hf`
can be passed around whole, and `hf h` still works.
:::

:::more How Lean finds instances
An instance argument starts a search through every declared instance. `extends` in a class
declaration adds an instance (a `Field` gives a `CommRing`, which gives a `Ring`, …), so the
search walks up and down Mathlib's hierarchy. To watch it, write
`set_option trace.Meta.synthInstance true in` before a `#check`. A failed search ends with
"failed to synthesize", and the message names the class that is missing.
:::
-/
namespace L5

def q1 : Fin 4 := sorry
def q2 : Fin 3 := sorry
def q3 : Bool := sorry
def q4 : Fin 4 := sorry
def q5 : Fin 4 := sorry
def q6 : Fin 3 := sorry
def q7 : Fin 3 := sorry

end L5
