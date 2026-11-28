/-
# Finset against Set

*A new project: counting. Noor wants sets Lean can compute with: the divisors of 12, the
primes up to 11. The set of all primes from {{level:sets}} is infinite, and Lean can't list
it, so counting needs another kind of set.*

* `Set α` is a property. `{n | Nat.Prime n}` may be infinite, and Lean can't compute with it.
* `Finset α` is a *finite* set Lean can compute with. It can list the elements, count them
  (`s.card`) and decide whether `3 ∈ s`.

## Building finsets

```lean
Finset.range 5                       -- {0, 1, 2, 3, 4}: 5 is not in it
Finset.Icc 1 5                       -- {1, 2, 3, 4, 5}: both ends included
Finset.Ico 1 5                       -- {1, 2, 3, 4}
(Finset.range 10).filter (fun n => n % 3 = 0)        -- {0, 3, 6, 9}
(Finset.range 4).image (fun n => 2 * n)              -- {0, 2, 4, 6}
({1, 2, 3} : Finset ℕ).card                          -- 3
```

* `s.filter p` keeps the elements of `s` that satisfy `p`.
* `s.image f` applies `f` to each element of `s`. A finset has no repeats, so equal values
  count once, as in `f '' s` ({{level:images}}).

Read the ends of a range carefully: they're the usual source of off-by-one errors.

## Decidability

To run `filter p`, Lean must be able to *compute* whether `p n` holds, for each `n`. A
proposition with such an algorithm is **decidable**, and `filter` asks for an instance
`DecidablePred p` ("p is decidable at every point"), which Lean looks for by itself. It
finds one for `n % 3 = 0`, for `d ∣ n` and for `Nat.Prime n`, and for `∧`, `∨`, `¬` and
bounded quantifiers like `∀ k < n` built from them. When it finds none, the error is
`failed to synthesize DecidablePred …`.

The same algorithm lets the tactic `decide` settle a statement about explicit finsets,
such as `(Finset.range 10).card = 10`, by computing both sides.

## Your task

1. `divs n`: the divisors of `n`, as a `Finset ℕ`.
2. `five_primes`: there are exactly five primes `p ≤ 11`. State it as a `Finset`
   statement that `decide` could check.
3. Answer the questions.

:::more Why Mathlib has `Finset`
A `Finset α` is a finite set that carries its elements, so `card`, `filter`, `∑` and `∏`
can compute. A `Set α` is only a property, so `Set.ncard` is defined by choice and can't be
evaluated. The price of computing is decidability: `filter p` needs `[DecidablePred p]`,
`s.image f` needs `[DecidableEq β]` to remove repeats, and most `Finset` lemmas carry these
instance arguments in their signatures.
:::

:::more Going between `Finset` and `Set`
A finset `s` becomes a set with the coercion `(s : Set α)`, written `↑s`. A set `t` that
Lean knows to be finite becomes a finset with `t.toFinset`, which needs an instance
`Fintype t`. `Set.ncard t` counts any set, with the junk value `0` for an infinite one, and
`Nat.card α` does the same for a type. `Set.ncard_eq_toFinset_card'` says `ncard` agrees
with the finset's `card`.
:::

:::more What a `Finset` is underneath
A `Multiset α` is a list up to reordering: Mathlib builds it as a quotient of `List α`. A
`Finset α` is a multiset together with a proof `nodup` that no element repeats. That is why
`({1, 1, 2} : Finset ℕ).card` is `2`: inserting `1` a second time changes nothing.
:::
-/
import Mathlib.Tactic

namespace L24

-- the divisors of n     (divs 12 = {1, 2, 3, 4, 6, 12})
def divs (n : ℕ) : Finset ℕ := sorry

-- there are exactly five primes p ≤ 11
statement five_primes : sorry

-- Question 1
def q1 : Bool := sorry
-- Question 2
def q2 : Fin 4 := sorry
-- Question 3
def q3 : Fin 4 := sorry

end L24
