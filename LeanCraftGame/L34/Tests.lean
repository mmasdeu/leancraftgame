/- Hidden test battery: Rings, ideals, polynomials. -/
import LeanCraftGame.Referee
import LeanCraftGame.L34.Player

open Polynomial

#no_sorry L34.I
#no_sorry L34.p
#no_sorry L34.q
#no_sorry L34.roots_le
#no_sorry L34.q1
#no_sorry L34.q2
#no_sorry L34.q3
#no_sorry L34.q4

-- The referee's normalisation would unfold `x ∈ Ideal.span s` into statements about sets:
-- membership in the player's ideal hides behind an irreducible name, and simp rewrites it
-- to divisibility (`Ideal.mem_span_singleton`).
attribute [simp] Ideal.mem_span_singleton L34.I
@[irreducible] def InI (x : ℤ) : Prop := x ∈ L34.I
@[simp] theorem InI_iff (x : ℤ) : InI x ↔ x ∈ L34.I := by unfold InI; rfl

#level_start "Rings, ideals, polynomials"

#expect_choice "Question 1: `Ideal.span {4, 6}` in ℤ" : L34.q1 = 0
#expect_choice "Question 2: `ZMod 0`" : L34.q2 = 0
#expect_choice "Question 3: roots with multiplicity" : L34.q3 = 2
#expect_choice "Question 4: the degree of the zero polynomial" : L34.q4 = 2

#expect_true "24 is in I" : InI 24
#expect_true "-36 is in I" : InI (-36)
#expect_false "6 is in I" : InI 6
#expect_false "4 is in I" : InI 4
#expect_false "In ZMod 8, the only solutions of x ^ 2 = 1 are 1 and 7" :
  ∀ x : ZMod 8, x ^ 2 = 1 → x = 1 ∨ x = 7
#expect_true "Sam's claim fails: (p * q).natDegree ≠ p.natDegree + q.natDegree" unfolding L34.p L34.q :
  (L34.p * L34.q).natDegree ≠ L34.p.natDegree + L34.q.natDegree
#expect_true "In Mathlib, natDegree (C 5) = natDegree 0" :
  (C 5 : ℤ[X]).natDegree = (0 : ℤ[X]).natDegree
#expect_equiv "roots_le: at most natDegree roots, over any integral domain" :
  L34.roots_le ↔ ∀ {R : Type} [CommRing R] [IsDomain R] (p : R[X]), p.roots.card ≤ p.natDegree
  using fun p => Polynomial.card_roots' p

#level_report
