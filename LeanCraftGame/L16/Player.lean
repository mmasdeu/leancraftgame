/-
# Sets as predicates

*A new project: Noor wants the library to state the Schröder–Bernstein theorem, which is
about sets and the functions between them. First the sets. Sam has already pushed one.*

In Mathlib a set of elements of `α` has type `Set α`, and it is just a property: `x ∈ s` is
a proposition, true or false. `FnUb f a` from {{level:forall}} is such a property of `a`,
and `{a | FnUb f a}` is the set of upper bounds of `f`.

## Building sets

```lean
def evens' : Set ℕ := {n | Even n}     -- "the n such that n is even"
example : 4 ∈ evens' := …              -- membership is a Prop
```

* `{x | P x}`: the set of `x` with property `P`.
* `{a, b}`: the set whose elements are `a` and `b`; `{a}` has the one element `a`. Lean
  may need the type: `({2, 3} : Set ℕ)`.
* `x ∈ s` (`\in`), `x ∉ s` (`\notin`).
* `s ⊆ t` (`\sub`) means `∀ x, x ∈ s → x ∈ t`.
* `s ∩ t` (`\cap`), `s ∪ t` (`\cup`), `s \ t` (the elements of `s` not in `t`), `sᶜ`
  (`\compl`, the complement).
* `∅` (`\empty`) and `Set.univ`: nothing, and everything.
* Intervals: `Set.Icc a b` is `{x | a ≤ x ∧ x ≤ b}`, and `Set.Ici a` is `{x | a ≤ x}`.

Mathlib's properties of numbers: `Even n`, `Nat.Prime n` (also written `n.Prime`), and
`k ∣ n`, "`k` divides `n`", which means `∃ c, n = k * c`. Type `∣` as `\|`. It is not the
bar `|`. For a set `s`, `s.Finite` and `s.Infinite` say whether it has finitely many
elements.

## Indexed unions and intersections

A **family** of sets is a function `A : ι → Set α`: one set `A i` for each index `i`.

```lean
⋃ i, A i                        -- \bigcup: x ∈ A i for SOME i
⋂ i, A i                        -- \bigcap: x ∈ A i for EVERY i
⋃ k ∈ ({2, 3} : Set ℕ), A k     -- the index runs over a set: A 2 ∪ A 3
```

So `⋃` is an `∃` and `⋂` is a `∀`. For example `⋃ i : ℕ, Set.Icc 0 i` is all of ℕ,
since `n ∈ Set.Icc 0 n`.

Two tools for the last task. `Bool` is the type with exactly two values, `true` and
`false`. And `if c then S else T` is `S` when `c` holds and `T` otherwise, so
`fun i j => if i = j then S else T` is a family with two indices.

## Sam's set

```lean
def multiplesOf (k : ℕ) : Set ℕ := {n | k % n = 0}    -- "the multiples of k"
```

`k % n` is the remainder of `k` divided by `n`. It compiles. Is it what the comment says?

## Your task

1. `evens` and `primes`. Then `oddPrimes`, built from those two with set operations.
2. Refute Sam's `multiplesOf`: a `k₁` and a multiple `n₁` of `k₁` that is not in
   `multiplesOf k₁`. Then write `multiples k` correctly.
3. `fourOrSix`: the multiples of 4 or of 6, as an indexed union over `k ∈ {4, 6}`.
4. Sam also claims that for any family `A i j` with two indices,
   `⋃ i, ⋂ j, A i j = ⋂ j, ⋃ i, A i j`. Give `A : Bool → Bool → Set ℕ` and a point `x₂`
   that is on the right but not on the left.
5. Answer the two questions.

:::more `Set α` is `α → Prop`
Underneath, `Set α` is the type of functions `α → Prop`, and `{x | P x}` is `P` itself. So
`a ∈ {x | P x}` and `P a` are the same proposition, and Lean accepts one for the other. The
rewriting lemma is `Set.mem_ofPred_eq` (older code calls it `Set.mem_setOf_eq`, now a
deprecated alias). Every set operation unfolds to logic in the same way: `x ∈ s ∩ t` is
`x ∈ s ∧ x ∈ t`, and `x ∈ sᶜ` is `¬ x ∈ s`.
:::

:::more More set-builder notation
`{x ∈ s | P x}` is the elements of `s` with property `P`: the same set as `s ∩ {x | P x}`.
A pattern can bind several variables: `{(a, b) | a + b = 3}` is a set of pairs, and
underneath it takes a pair apart with `match`. A set of sets has its own union:
`⋃₀ S` is the union of all members of `S : Set (Set α)`.
:::

:::more Counting the elements of a set
`Set.Finite s` and `Set.Infinite s` are propositions. `Set.ncard s : ℕ` counts the elements,
with a junk value: an infinite set has `ncard` equal to `0`, so `ncard s = 0` does not mean
`s = ∅` (the lemma `Set.ncard_eq_zero` needs `s.Finite`). `Set.encard s` counts in
`ℕ∞`, where an infinite set gets `⊤`. Counting proper starts with `Finset` in
{{level:finset}}.
:::
-/
namespace L16

-- the even natural numbers
def evens : Set ℕ := sorry

-- the prime numbers
def primes : Set ℕ := sorry

-- the primes that are not even, from `primes` and `evens` with set operations
def oddPrimes : Set ℕ := sorry

-- Sam's code (given, don't edit; the referee uses its own copy)
def multiplesOf (k : ℕ) : Set ℕ := {n | k % n = 0}

-- a multiple n₁ of k₁ that is not in `multiplesOf k₁`
def k₁ : ℕ := sorry
def n₁ : ℕ := sorry

-- the multiples of k, correctly
def multiples (k : ℕ) : Set ℕ := sorry

-- the multiples of 4 or of 6, as a union `⋃ k ∈ …, multiples k`
def fourOrSix : Set ℕ := sorry

-- a family where `⋃ i, ⋂ j, A i j` and `⋂ j, ⋃ i, A i j` differ, and a point x₂ between them
def A : Bool → Bool → Set ℕ := sorry
def x₂ : ℕ := sorry

def q1 : Bool := sorry
def q2 : Fin 4 := sorry

end L16
