/-
# Sub-objects

*Noor needs sub-objects next: the even numbers inside ℕ, the multiples of 12 inside ℤ. Sam
proposed "a subset closed under `+`", and the referee quickly found a subset that passes
and shouldn't. Sam's second claim, for the Prover tonight: "a set of integers that contains
0 and is closed under `+` is a subgroup".*

A submonoid is a structure that bundles a set with the facts that make it closed under the
operations:

```lean
structure Submonoid₁ (M : Type) [Monoid M] where
  carrier : Set M                -- the subset
  -- the product of two elements of the submonoid is in it
  mul_mem {a b} : a ∈ carrier → b ∈ carrier → a * b ∈ carrier
  -- the unit is in it
  one_mem : 1 ∈ carrier
```

* `carrier : Set M` holds data, the subset.
* `mul_mem` and `one_mem` hold propositions, the axioms. `mul_mem {a b} : …` has its own
  binders, and `{a b}` makes `a` and `b` implicit.

Leave out an axiom and junk gets in. The numbers `≥ 2` are closed under multiplication,
but they aren't a submonoid of `(ℕ, *, 1)`: `1` is missing. A subgroup has one more axiom:
the inverse of an element is in it.

## Mathlib's sub-objects

Mathlib's `Submonoid M`, `Subgroup G`, `AddSubgroup G`, `Ideal R` and `Submodule R M` are
built the same way, and share their notation:

* `x ∈ H` means `x ∈ H.carrier`.
* `H ≤ K` means that every element of `H` is in `K`.
* `H ⊔ K` (type `\sup`) is the *smallest* subgroup that contains both `H` and `K`.
* `↥H` (type `\u-`) is `H` used as a type, for instance to say that `H` is itself a group.

## Your task

1. Complete `AddSubmonoid₁`, the additive version: the carrier is closed under `+` and
   contains `0`. Keep `carrier` as the first field, and name the axioms as you like.
2. Refute Sam's claim: `junk`, a set of integers that contains `0` and is closed under `+`,
   but isn't closed under negation.
3. Answer the questions.

:::more `SetLike`
The notation comes from one class: `SetLike A M` says that each `H : A` has a carrier
`Set M`, and that different `H` have different carriers. From it Mathlib defines
`x ∈ H`, the coercion `(H : Set M)`, and the order `H ≤ K`, so every kind of sub-object
gets them at once. The lemma `SetLike.le_def` unfolds `H ≤ K` to
`∀ x, x ∈ H → x ∈ K`.
:::

:::more Sub-objects form a complete lattice
The subgroups of `G` are ordered by `≤`, and every family has a largest lower bound and a
smallest upper bound: `H ⊓ K`, `H ⊔ K`, `⊥` (just `1`) and `⊤` (all of `G`). The lower bound
`H ⊓ K` is the intersection, but `H ⊔ K` is the subgroup *generated* by `H ∪ K`:
`Subgroup.closure (H ∪ K)`. For commutative groups, `Subgroup.mem_sup` says
`x ∈ H ⊔ K ↔ ∃ y ∈ H, ∃ z ∈ K, y * z = x`.
:::

:::more `↥H` and `Nat.card H`
`↥H` is the subtype `{x : G // x ∈ H}` ({{level:subtypes}}): its elements are pairs of an
`x : G` and a proof that `x ∈ H`. Mathlib gives it the instance `Group ↥H`, so `H` is a group
in its own right, and `Nat.card H` is its order, the number of its elements.
:::
-/
import Mathlib.Tactic

namespace L32

structure AddSubmonoid₁ (M : Type) [AddMonoid M] where
  carrier : Set M
  -- add the axioms here

-- contains 0 and is closed under +, but isn't closed under negation
def junk : Set ℤ := sorry

-- Question 1
def q1 : Bool := sorry
-- Question 2
def q2 : Bool := sorry
-- Question 3
def q3 : Fin 4 := sorry

end L32
