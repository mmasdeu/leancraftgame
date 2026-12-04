/-
# Your first structure

In the Structure Syntax world a structure bundled *data*. Mathematicians use
structures for more: they bundle data with the **facts** that must hold about
it. A group is some data (an operation, an identity, inverses) together with
laws. The declaration is the one you know; what is new is the kind of field.

## Fields that are statements

The type of a field can be a *statement*. Such a field is an **axiom**: whoever
builds the structure must supply a reason why the statement is true.

```lean
structure Even' where
  val : Nat
  even : val % 2 = 0
```

`Even'.mk 4 _` can be built, but nobody can build `Even'.mk 3 _`.

## A structure on any type

A structure may depend on a type `α`, written in parentheses. Its data may then
be a *relation*, a function `α → α → Prop`, and its axioms are statements about
that relation, often with `∀` (`\forall`), `→` (`\to`) and `¬` (`\neg`):

```lean
structure Equivalence' (α : Type) where
  rel   : α → α → Prop
  refl  : ∀ a, rel a a
```

The referee tests a structure with *models*: data that **should** be accepted
(✓ if all axioms are true) and data that should be rejected (✓ if some axiom
fails).

## Your task

* `Interval`: two numbers `lo` and `hi`, in this order, and an axiom saying
  `lo ≤ hi`.
* `StrictOrder' α`: a relation `lt` on `α` (like `<`) with two axioms, in this
  order: **irreflexive**, no element is below itself; **transitive**, if `a` is
  below `b` and `b` below `c`, then `a` is below `c`.

Mind the difference with a *reflexive* relation such as `≤`.
-/
namespace L49

-- two numbers `lo` and `hi`, in this order, with an axiom `lo ≤ hi`
structure Interval where
  lo : Nat
  hi : Nat
  -- your axiom here

-- a relation `lt` with the axioms `irrefl` and `trans`
structure StrictOrder' (α : Type) where
  lt : α → α → Prop
  irrefl : sorry
  trans : sorry

end L49
