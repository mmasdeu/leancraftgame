/-
# Groups in Mathlib

*A new project: the library moves from home-made classes to Mathlib's groups. Noor's first
job is to state Cauchy's theorem the way Mathlib would, and to learn where Mathlib's
conventions differ from the textbook's.*

## The vocabulary

* `[Group G]`: `G` is a group, written with `*`, `1` and `x⁻¹`. `[AddGroup A]` is the
  additive version, with `+`, `0` and `-x`.
* `H : Subgroup G`: a subgroup, a carrier set with its axioms, as in
  {{level:subobjects}}. Used as a type, `↥H` (often printed `H`), it holds the elements of
  `G` that lie in `H`.
* `orderOf x`: the least `n > 0` with `x ^ n = 1`, and `0` if there is none.
* `Nat.card α`: the number of elements of the type `α`, and `0` if `α` is infinite.
* `Equiv.Perm α`: the permutations of `α`, a group under composition. `Equiv.swap a b`
  exchanges `a` and `b` and fixes the rest. For example `Equiv.swap 0 1` swaps 0 and 1 in
  `Fin 3 = {0, 1, 2}` and fixes 2: its order is 2. `Equiv.Perm (Fin 3)` is S₃, the
  symmetries of a triangle. In a product `σ * τ`, one of the two acts first. Lean decides
  which by `(σ * τ) x = σ (τ x)`.

## Finiteness is an instance

A textbook says "let `G` be a finite group". Lean has two ways to say it, each paired with
its own counting function:

* `[Finite G]`: a class whose only content is the fact that `G` is finite. It goes with
  `Nat.card G`.
* `[Fintype G]`: a class that carries an explicit list of the elements. It goes with
  `Fintype.card G`, which does not even typecheck without it.

`Nat.card` typechecks for every type, finite or not, so Lean will not remind you to say
that `G` is finite. Here is how Mathlib states Lagrange's theorem (`Subgroup.card_subgroup_dvd_card`):

```lean
theorem Subgroup.card_subgroup_dvd_card {α : Type*} [Group α] (s : Subgroup α) :
    Nat.card s ∣ Nat.card α
```

Note the instance binder `[Group α]`, and the coercion in `Nat.card s` (the size of `↥s`).

:::more `Nat.card` against `Fintype.card`
Older Mathlib code uses `Fintype.card` everywhere. Newer code prefers `Nat.card` with
`[Finite G]`, because `Finite` is a plain proposition, so no two instances can disagree.
`Nat.card_eq_fintype_card` converts between them when both make sense. Cauchy's theorem
exists in both forms, `exists_prime_orderOf_dvd_card` (with `Fintype.card`) and
`exists_prime_orderOf_dvd_card'` (with `Nat.card`).
:::

:::more `Fact p.Prime`
Mathlib's Cauchy takes `[hp : Fact p.Prime]` rather than `(hp : p.Prime)`. `Fact P` is a
class wrapping a proposition, so that the primality of `p` can be found by instance search
(it is what makes `ZMod p` a field). When you *state* a theorem, an ordinary hypothesis
`(hp : p.Prime)` says the same and is easier to use.
:::

:::more Additive and multiplicative names
Most group lemmas have an additive twin: `orderOf`/`addOrderOf`, `x ^ n`/`n • x`,
`Subgroup`/`AddSubgroup`, `mul_comm`/`add_comm`. Mathlib writes the multiplicative one
and generates the other with the `@[to_additive]` attribute. `ZMod n` is a ring, so as a
group it is additive: the order of `4` in `ZMod 12` is `addOrderOf (4 : ZMod 12)`, and
`orderOf` there is about multiplication.
:::

## Your task

1. `cauchy`: state Cauchy's theorem. *If `G` is a finite group and a prime `p` divides
   the order of `G`, then `G` has an element of order `p`.* Count with `Nat.card`. Put the
   type and its instances first: the referee compares binders of types in order (the
   hypotheses may come in any order).
2. `σ`: a permutation of `{0, 1, 2}` of order 3.
3. Answer the questions below the lesson.
-/
import Mathlib.GroupTheory.Perm.Cycle.Type
import Mathlib.Data.ZMod.Basic

namespace L33

statement cauchy : sorry

-- a permutation of {0, 1, 2} of order 3
def σ : Equiv.Perm (Fin 3) := sorry

def q1 : Fin 4 := sorry
def q2 : Fin 3 := sorry
def q3 : Bool := sorry
def q4 : Bool := sorry

end L33
