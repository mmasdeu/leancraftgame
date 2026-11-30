/-
# The right generality

*Noor reads your AM-GM statements: "Why only `ℝ`? Half of these hold in every ring, or
every ordered type." Mathlib states a theorem once, for every type where it makes sense,
and no fewer.*

## A type and a class

```lean
statement inf_le_sup' {α : Type*} [Lattice α] (a b : α) : a ⊓ b ≤ a ⊔ b
```

* `{α : Type*}`: `α` is any type, implicit (Lean reads it off `a` and `b`).
* `[Lattice α]`: an instance argument, the assumption "`α` is a lattice": it has `≤`,
  a greatest lower bound `a ⊓ b` (`\inf`) and a least upper bound `a ⊔ b` (`\sup`).

The statement then holds for sets (`⊓` is `∩`, `⊔` is `∪`) and for every linear order
(`⊓` is `min`, `⊔` is `max`).

## The classes of this level

Each class gives operations and the laws they satisfy.

* `Monoid M`: `*` and `1`, with `*` associative. Example: square matrices.
* `Group G`: a monoid where every `x` has an inverse `x⁻¹` (`\inv`). Example: the
  permutations of `{0, 1, 2}`, `Equiv.Perm (Fin 3)`, under composition.
* `CommGroup G`: a group with `a * b = b * a`.
* `CommSemiring R`: `+`, `*`, `0`, `1`, both operations commutative, no subtraction.
* `CommRing R`: a commutative semiring with `-`. Examples: ℤ, ℚ, ℝ.
* `Field K`: a commutative ring with `/`. Examples: ℚ, ℝ, ℂ.
* `LinearOrder α`: `≤`, where any two elements compare; gives `min` and `max`.
* `Lattice α`: as above.

They are linked by `extends`. Mathlib declares, for instance,
`class Field (K : Type*) extends CommRing K, …` and
`class CommRing (R : Type*) extends Ring R, CommMonoid R`, so every field is a
commutative ring, and so on down. Lean follows these links when it searches for an
instance.

## Choosing the class

Take the weakest class that makes the statement true.

* Too weak, and the statement may not compile: with `[Monoid M]` there is no `⁻¹`, and
  Lean says `failed to synthesize Inv M`. Or it compiles and is false.
* Too strong, and nothing complains. The statement is still true, but it no longer applies
  where it should: `inf_le_sup'` with `[LinearOrder α]` says nothing about sets.

The referee uses your statements the way a Mathlib user would: `foo 3 2` at ℕ, `foo σ τ`
for two permutations. So follow Mathlib's convention: the type implicit, the class an
instance argument, the elements explicit.

## Your task

1. `add_sq'`: `(a + b) ^ 2 = a ^ 2 + 2 * a * b + b ^ 2`.
2. `mul_inv_rev'`: `(a * b)⁻¹ = b⁻¹ * a⁻¹`.
3. `max_cases'`: `max a b = a ∨ max a b = b`.
4. `add_div'`: `(a + b) / c = a / c + b / c`.

For each, choose the type and the weakest class of the list above under which it holds.
Then answer the questions below the lesson.

:::more The hierarchy, roughly
Algebra: `Semiring → Ring → CommRing → Field`, with `CommSemiring` between `Semiring` and
`CommRing`, and `Monoid → Group → CommGroup`; each arrow adds operations or laws. Order is
a separate branch: `Preorder → PartialOrder → Lattice → LinearOrder` (roughly: Mathlib puts
`DistribLattice` in between). The two branches meet in mixins such as `IsOrderedRing`,
which say that `+` and `*` respect `≤`. ℂ is a field with no `LinearOrder` that fits its
arithmetic.
:::

:::more `extends` and instances you never declared
`class Field (K : Type*) extends CommRing K, DivisionRing K` creates functions such as
`Field.toCommRing`, which Lean uses as instances. From the one declaration `Field ℝ`, the
search reaches `CommRing ℝ`, `Ring ℝ`, `AddCommGroup ℝ`, `Monoid ℝ` and many more. To test
whether Lean finds a class, write `#synth CommRing ℤ` in the editor: it prints the
instance, or fails.
:::

:::more Odd classes in order lemmas
Order lemmas carry small classes such as `PosMulMono α` (multiplying by a nonnegative
element is monotone), `IsOrderedRing α` and `ZeroLEOneClass α`. They split "ordered field"
into the pieces each lemma needs, so that a lemma also applies to types with fewer laws.
For ℝ, ℚ and ℤ Lean finds all of them; for your own type, `#synth` tells you.
:::
-/
namespace L8

statement add_sq' : sorry

statement mul_inv_rev' : sorry

statement max_cases' : sorry

statement add_div' : sorry

def q1 : Bool := sorry
def q2 : Bool := sorry
def q3 : Bool := sorry

end L8
