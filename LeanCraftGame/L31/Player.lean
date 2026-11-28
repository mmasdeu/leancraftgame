/-
# Bundled morphisms

*What matters about a structure is the maps that respect it. Sam's first homomorphism
checked products and forgot the unit. Noor wants the library's maps written the way
Mathlib writes them.*

`[Monoid M]` says `M` has `*` and `1` with the monoid laws; `[AddMonoid M]` says the same
for `+` and `0`. Mathlib defines a monoid homomorphism as a **bundled** structure: a
function together with the facts that it respects the operations.

```lean
structure MonoidHom₁ (M N : Type) [Monoid M] [Monoid N] where
  toFun : M → N
  map_one : toFun 1 = 1
  map_mul : ∀ a b, toFun (a * b) = toFun a * toFun b
```

Mathlib writes the type of such maps `M →* N`, and `M →+ N` for additive monoids
(`0` and `+`), `R →+* S` for rings. A bundled map is a structure, yet you apply it like a
function: `f x`.

## Bundled and unbundled

Sometimes you have a plain function `f : M → N` and want to say it is a homomorphism. That
is a predicate, an "unbundled" definition, and it must ask for exactly what the bundled
structure asks for. Neither condition implies the other.

## One lemma for every kind of map

Each kind of bundled map has its own type, but Mathlib states the basic facts once:

```lean
map_mul {M N F : Type*} [Mul M] [Mul N] [FunLike F M N] [MulHomClass F M N]
    (f : F) (x y : M) : f (x * y) = f x * f y
```

`F` is any type of maps from `M` to `N`, and `MulHomClass F M N` is a class saying that
each map in `F` respects `*`. `map_one`, `map_add` and `map_zero` work the same way.

Maps compose: for `f : M →* N` and `g : N →* P`, `g.comp f : M →* P` is "first `f`, then
`g`", the bundled `g ∘ f`.

## Your task

1. `IsMonoidHom f`: the plain function `f` is a monoid homomorphism.
2. `comp_mul`: for monoid homomorphisms `f : M →* N` and `g : N →* P`, the composite
   `g.comp f` respects multiplication. Use bundled maps, and only the assumptions needed.
3. Answer the questions.

:::more The coercion `⇑f`
A bundled map `f : M →* N` is not a function, so `f x` makes Lean insert a coercion: the
term is `DFunLike.coe f x`, displayed `⇑f x` or just `f x`. The coercion comes from an
instance `FunLike (M →* N) M N`. `FunLike F α β` says that the elements of `F` can be used
as functions `α → β`, injectively. `DFunLike` is the version for dependent functions.
:::

:::more Morphism classes
`MonoidHomClass F M N` says that every `f : F` respects `1` and `*`. Mathlib declares
instances for `M →* N`, for multiplicative equivalences `M ≃* N`, and for every other
kind of map that respects `1` and `*`. That is why one lemma `map_mul` serves them all, and why a statement
about "any monoid hom" sometimes takes `[MonoidHomClass F M N] (f : F)` instead of
`f : M →* N`.
:::

:::more Why bundle
Unbundled predicates (`IsMonoidHom f`) were Mathlib's first design. With bundled maps,
composition, identity and inverses are maps of the same kind, `simp` can use `map_mul`
without hunting for a hypothesis, and the set of homomorphisms `M →* N` is itself a type,
which is a monoid when `N` is commutative.
:::
-/
import Mathlib.Tactic

namespace L31

-- f preserves 1 and multiplication
def IsMonoidHom {M N : Type} [Monoid M] [Monoid N] (f : M → N) : Prop := sorry

-- g.comp f respects multiplication, for bundled f : M →* N and g : N →* P
statement comp_mul : sorry

-- Question 1
def q1 : Bool := sorry
-- Question 2
def q2 : Fin 4 := sorry

end L31
