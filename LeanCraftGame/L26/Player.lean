/-
# Fintype, DecidableEq and pigeonhole

*Noor wants the pigeonhole principle in the library, for any two finite types. Sam's helper
`numValues` doesn't even compile: Lean says it fails to synthesize something.*

## Finite types

Some types are finite: `Bool`, `Fin n` (the numbers `0, …, n - 1`), and products and
function types built from finite types. An instance `[Fintype α]` says that `α` is finite
and lists its elements. It gives `Finset.univ : Finset α`, all the elements, and
`Fintype.card α`, their number:

```lean
Fintype.card (Fin 3)          -- 3
Fintype.card (Fin 3 × Bool)   -- 6
Fintype.card (Fin 3 → Bool)   -- 8: two choices for each of three inputs
```

`ℕ` and `ℝ` have no `Fintype` instance, so `Fintype.card ℕ` is an error.

## Instance arguments in combinatorics

A statement or a definition about "any finite type" asks for the instance in square
brackets, `{α : Type} [Fintype α]`, as `[Monoid M]` asks for a monoid. Lean then finds the
instance at each use. Without it, `Finset.univ : Finset α` has nothing to list, and Lean
says:

```text
failed to synthesize instance of type class
  Fintype α
```

This means the *assumption* is missing, not that you mistyped something. The other common
one is `[DecidableEq β]`: an algorithm deciding `x = y` in `β`. `s.image f` needs it for the
type of the values, to drop repeats ({{level:finset}}). Ask for what the code uses and no
more: each extra assumption shuts out types that lack it.

## Your task

1. Repair `numValues f`, the number of different values of `f`, by adding the instance
   arguments it needs. Only those: it must work for any finite `α` and any `β` with decidable
   equality, `ℕ` included.
2. `Collides f`: two different inputs have the same value.
3. `pigeonhole`: for any finite types `α` and `β`, if `α` has more elements than `β`, then
   for every `f : α → β` there are two different inputs with the same value. Count with
   `Fintype.card`, and write the conclusion out (not with `Collides`).
4. Answer the question.

:::more Finiteness classes
`Fintype α` is *data*: a finset of all the elements, which lets Lean compute `card`.
`Finite α` is a *proposition*: some bijection with a `Fin n` exists. `Nat.card α` counts any
type, with the junk value `0` for an infinite one, and needs neither class.
`Nat.card_eq_fintype_card` says the two counts agree. Recent Mathlib prefers `Finite` and
`Nat.card` in statements, and keeps `Fintype` where something is computed.
:::

:::more `DecidableEq` and `classical`
Mathlib signatures carry `[DecidableEq α]` because `Finset` operations compute. In a proof,
`classical` makes every proposition decidable, by choice. Statements avoid that: if a
lemma chose its own instance while the user's code had another one, the two `Finset.image`
terms would not match syntactically, and rewriting would fail. So the instance is an
argument, and the caller supplies it.
:::

:::more Mathlib's pigeonhole
`Fintype.exists_ne_map_eq_of_card_lt` is the statement of this level. Its relatives:
`Fintype.card_le_of_injective` (the contrapositive), `Finset.exists_ne_map_eq_of_card_lt_of_maps_to`
(for finsets and a map between them), and `Finite.exists_ne_map_eq_of_infinite` (from an
infinite type to a finite one).
:::
-/
import Mathlib.Tactic

namespace L26

-- the number of values of f   (doesn't compile yet: add the instance arguments it needs)
def numValues {α β : Type} (f : α → β) : ℕ := (Finset.univ.image f).card

-- two different inputs with the same value
def Collides {α β : Type} (f : α → β) : Prop := sorry

-- pigeonhole, for any finite types α and β
statement pigeonhole : sorry

-- Question 1
def q1 : Fin 4 := sorry

end L26
