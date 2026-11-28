/-
# Rings, ideals, polynomials

*From groups to rings. Sam's notes call `Ideal.span {4, 6}` "the integers divisible by 4
and by 6", and claim that degrees always add under multiplication. Noor circles both in
red, then asks you to state the root bound for polynomials the way Mathlib does.*

## Rings and ideals

* `[CommRing R]`: `R` is a commutative ring, such as ℤ, ℚ, ℝ, `ZMod n` or a polynomial
  ring. `[IsDomain R]` adds "no zero divisors, and `0 ≠ 1`": `[CommRing R] [IsDomain R]`
  is how Mathlib says "integral domain".
* `I : Ideal R`: an ideal of `R`, a subset closed under `+` and under multiplication by
  any element of `R`. `Ideal.span s` is the ideal **generated** by the set `s`, the
  smallest ideal that contains it. So `Ideal.span {a, b}` is the set of all `r * a + s * b`.
  In ℤ, `x ∈ Ideal.span {a} ↔ a ∣ x`, with the `∣` of {{level:divisibility}}.
* `ZMod n`: the integers modulo `n`, a commutative ring. A numeral in `ZMod 7` is a
  residue mod 7.

## Polynomials

`Polynomial R` is written `R[X]` after `open Polynomial`. `X` is the variable and `C a`
the constant `a`. Numerals work directly: `X ^ 2 - 3 * X + 7`.

* `p.eval a` evaluates `p` at `a`.
* `p.natDegree : ℕ` is the degree. It is a natural number, so the zero polynomial has
  one too. `p.degree` is a second version, in a type with one more element, `⊥`, below `0`.
* `p.roots : Multiset R` is the multiset of the roots of `p` in `R`, each repeated as
  often as its multiplicity. It needs `[CommRing R] [IsDomain R]`. For the zero
  polynomial, every element is a root, and Mathlib sets `roots 0 = 0`, the empty multiset.
* `Multiset.card m` (or `m.card`) is the number of elements of `m`, repetitions included.

Mathlib states its theorems in the generality where they are true. A hypothesis that a
junk value makes unnecessary is left out.

:::more Degree junk
`degree : R[X] → WithBot ℕ`. The extra value `⊥` is the degree of exactly one
polynomial. It makes `degree (p * q) = degree p + degree q` true over a domain with no
hypothesis (`Polynomial.degree_mul`), because `⊥ + n = ⊥`. `natDegree` sends `⊥` to `0`, and its product rule,
`Polynomial.natDegree_mul`, has hypotheses: `#check @Polynomial.natDegree_mul` shows them.
When you read a statement about `natDegree`, ask what it says about the zero polynomial.
:::

:::more `ZMod` and `Fact`
`ZMod p` is a field only when Lean can find `Fact p.Prime` by instance search (the
instance lives in `Mathlib.Algebra.Field.ZMod`). In a statement, write `[Fact p.Prime]`
as an instance binder; in a file about a fixed prime, `instance : Fact (Nat.Prime 7) := ⟨by norm_num⟩` does it once.
Without it, `(3 : ZMod 7)⁻¹` still typechecks, through a separate `Inv` instance, but the
field lemmas don't apply.
:::

:::more Roots in an extension
`p.roots` only sees roots in `R` itself: over ℚ, `X ^ 2 - 2` has no roots. For roots in a
bigger ring, Mathlib has `p.rootSet S`, a `Set S` for an `R`-algebra `S`, and `p.aroots S`,
a multiset. `Multiset.count a p.roots` is the multiplicity of `a`
(`Polynomial.count_roots`).
:::

## Your task

1. `I`: the ideal of the integers divisible by both 4 and 6, as `Ideal.span {…}`.
2. `p` and `q`: two polynomials over ℤ for which Sam's claim
   `(p * q).natDegree = p.natDegree + q.natDegree` fails.
3. `roots_le`: state *a polynomial has at most as many roots, counted with multiplicity,
   as its degree*, in Mathlib's generality: over any integral domain, and with no
   hypothesis that a junk value makes unnecessary. Put the ring and its instances first:
   the referee compares binders of types in order.
4. Answer the questions below the lesson.
-/
import Mathlib.RingTheory.Ideal.Span
import Mathlib.Algebra.Polynomial.Roots
import Mathlib.Data.ZMod.Basic

namespace L34

open Polynomial

-- the integers divisible by both 4 and 6
def I : Ideal ℤ := sorry

-- (p * q).natDegree ≠ p.natDegree + q.natDegree
def p : ℤ[X] := sorry
def q : ℤ[X] := sorry

statement roots_le : sorry

def q1 : Fin 4 := sorry
def q2 : Fin 4 := sorry
def q3 : Fin 3 := sorry
def q4 : Fin 4 := sorry

end L34
