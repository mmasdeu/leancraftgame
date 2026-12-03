# Topology world: curriculum and exercise contract

This is the content contract for T1–T15. It follows the attached implementation plan and
records the precise success conditions used by the implementation. Early levels use a small
pedagogical layer; Mathlib's topology API is introduced explicitly after the underlying ideas.
None of these exercises treats an inconclusive automated check as a refutation.

## Standard exercise metadata

`level.json` may contain an `exercises` list. Each item has:

```json
{
  "title": "Define disjointness",
  "type": "construct",
  "objective": "Express that two sets have no common element.",
  "success": ["disjoint sets have empty intersection"]
}
```

`type` is one of `construct`, `repair`, `classify`, `refute`, `referee`, or `connect`.
`success` names referee checks in `Tests.lean`; those checks are the unambiguous machine
condition. Hints match test names. Each level also keeps the normal `checks` type/signature
gates, `public`/`predict` visibility rules, and `hints` feedback. A level combines several
definitions or witness values in one `Player.lean`; there is no separate UI format per type.

Two outcomes are deliberately distinct: ❌ means Lean proved an axiom false or proved an
anti-theorem true, while ❓ means the checker did not settle it. Finite exhaustive checks are
kept in specialised finite tests; general claims use Lean theorems.

## Dependency order

Sets and families (T1–T2) precede relations (T3) and the topology structure (T4). Standard
examples (T5) feed every later level. Closure and bases (T6–T7) precede continuity (T8), and
continuity precedes homeomorphisms, subspaces and products (T9–T11). Those constructions feed
compactness, connectedness and separation (T12–T14). Neighbourhoods, filters and convergence
(T15) come last; mathematical filters are not used earlier.

## T1 — Sets and operations

**Objective:** use membership, set operations and inverse images without confusing element
and subset statements.

1. **Construct — disjointness:** define `MyDisjoint s t`; success checks `s` against `sᶜ`, `∅` against
   every set, `{0, 1}` and `{2, 3}` (disjoint) and `{0, 1}` and `{1}` (not disjoint).
2. **Construct — cover:** define `IsCover s C`, every point of `s` lies in some member of `C`; success
   checks `{0, 1}` by `{{0}, {1}}`, the failing `{0, 1, 2}` by `{{0, 1}, {1}}`, members sticking out
   of `s`, and the empty set covered by any family.
3. **Connect — inverse images:** define `PreimagesPreserveOperations f` (unions and intersections);
   success proves both equalities for all sets and checks `n / 2` on `ℕ`.
4. **Refute — direct images:** supply `counterexampleMap : Bool → Bool` and sets `counterexampleS`,
   `counterexampleT` with `f '' (s ∩ t) ≠ f '' s ∩ f '' t`; success checks the inequality.

## T2 — Families of sets

**Objective:** distinguish indexed/arbitrary unions from finite intersections and subcovers.

1. **Construct — unions:** define `ClosedUnderUnions C` over every subfamily `D ⊆ C`; success checks
   `⋃₀ D ∈ C`, that the empty family is not closed (`∅` is missing) and that `{∅, univ}` is closed.
2. **Construct — arbitrary intersections:** define `ClosedUnderIntersections C`; success checks
   `⋂₀ D ∈ C`, the empty family not closed (`univ` is missing) and `{univ}` closed.
3. **Construct — binary intersections:** define `ClosedUnderBinaryIntersections C` (pairs only); success
   checks the pair statement, the empty family closed and `{∅, univ}` closed.
4. **Refute — unions versus intersections:** give `interOnly` and `unionOnly` as
   `List (Finset (Fin 3))`, both containing `∅` and `Finset.univ`; the shared finite checker
   (`badIntersection`, `badUnion`) verifies that `interOnly` is closed under intersections but not
   unions, and `unionOnly` the other way round.

## T3 — Relations and partitions

**Objective:** connect equivalence axioms, classes, partitions and fibres.

1. **Construct — relation axioms:** define `MyReflexive`, `MySymmetric`, `MyTransitive`; success tests
   each on a relation having it and one lacking it (`≤`, `≠`, and "at most 1 apart" on `Fin 4`,
   which is not transitive).
2. **Construct — equivalence relation:** fill the three fields of `MyEquivalence`; success accepts
   equality and having the same remainder mod 3 (`#expect_model`).
3. **Construct — equivalence class:** define `EquivClass R x`, the elements related to `x`, in the right
   direction; success checks membership in general and on `≤` and congruence mod 3.
4. **Connect — partition to relation:** define `SameBlock P x y`, some block contains both; success
   checks `{{0, 1}, {2}}` on `Fin 3` (0 and 1 related, 1 and 2 not, 2 with itself).

The worked example `SameFiber` (fibres of `f`) is given in the level text and is not tested.

## T4 — The definition of a topology

**Objective:** construct and audit `MyTopology` before using Mathlib's `TopologicalSpace`.

1. **Construct — topology structure:** complete the three axiom fields of `MyTopology`: `univ` open,
   arbitrary unions, binary intersections; there is no axiom for `∅`. Success accepts the discrete
   topology on `ℕ`, `{∅, univ}` and `{∅, {true}, univ}` on `Bool` (`#expect_model`).
2. **Referee — reject non-topologies:** `{{true}, {false}}`, the family with only `∅`, and the empty
   family of opens must be rejected (`#expect_not_model`); each fails a different axiom.

## T5 — Standard examples of topologies

**Objective:** construct reusable discrete, indiscrete, Sierpiński, particular-point and
cofinite topologies from the shared `LeanCraftGame.Topology` recipes.

1. **Construct — discrete and indiscrete:** `discreteOnNat` and `indiscreteOnNat`; success checks every
   set open, `∅` and `univ` open in the indiscrete one, and `{0}` not open there.
2. **Construct — Sierpiński:** `sierpinskiSpace` on `Bool`; success checks `{true}` open and `{false}`
   not open.
3. **Construct — particular point:** `particularPointAtZero`; success checks `{0, 1}` open and `{1}` not.
4. **Construct — cofinite:** `cofiniteOnNat`; success checks `{n | n ≠ 0}` and `∅` open (discrete
   would also pass these positive tests).

## T6 — Closed sets and closure

**Objective:** relate complementary open/closed descriptions, interior, closure and density.

1. **Construct — closed:** define closed as open complement; success checks `{false}` closed and
   `{true}` not closed in Sierpiński, `{true}` not closed in the indiscrete topology, `∅` closed everywhere.
2. **Construct — interior:** union of all open subsets; concrete interiors in Sierpiński and indiscrete `Bool`.
3. **Construct — closure:** intersection of all closed supersets; concrete closures in Sierpiński,
   indiscrete and discrete `Bool`.
4. **Construct — dense and clopen:** `{true}` dense in Sierpiński and indiscrete, `{false}` and `{true}`
   not dense in Sierpiński / discrete; open-and-closed sets in Sierpiński, discrete and indiscrete `Bool`.

## T7 — Bases and generated topologies

**Objective:** separate the two basis axioms from the topology they generate.

1. **Construct — covering:** `∀ x, ∃ U ∈ B, x ∈ U`; checked on the four-point family `cells` and a family missing a point.
2. **Construct — intersection refinement:** checked on `cells` (overlap `{1,2}` is not a member), on
   `{{0,1},{1,2}}` (not a basis) and on `{{true},{false}}` (disjoint members, vacuous).
3. **Construct — generated opens:** every point of `s` has a member inside `s`; checked on `{1,2}`, `∅`, `univ`, `{0}`, `{0,1}`.
4. **Refute — naive basis test:** two members of `cells` whose intersection is not a member.

## T8 — Continuous maps

**Objective:** define continuity through inverse images and distinguish it from openness.

1. **Construct — continuity:** preimages of target-open sets; checked on identities between discrete,
   indiscrete and Sierpiński `Bool`, the swap and constants.
2. **Construct — open maps:** images of source-open sets.
3. **Refute — continuous not open:** a map `discrete Bool → sierpinski` that is continuous and not open.
4. **Refute — open not continuous:** a map `sierpinski → discrete Bool` that is open and not continuous.

## T9 — Homeomorphisms

**Objective:** understand a bijection with continuous inverse as topological equivalence.

1. **Construct — homeomorphism:** complete the four fields (two inverse laws, two continuity fields);
   models and mutants test each field (`#expect_model` / `#expect_not_model`).
2. **Refute — a continuous bijection is not a homeomorphism:** two topologies on `Bool`, a continuous
   `badMap` and an inverse `badInv` that is not continuous.

## T10 — Subspace topology

**Objective:** construct the induced topology and understand relative openness.

1. **Construct — relative openness:** `SubspaceOpen τ A s` means `s = A ∩ U` for an open `U`; checked in
   the particular-point topology on `Fin 3`.
2. **Construct — induced topology:** `subspaceTopology` equals `TopologicalSpace.induced Subtype.val`
   (the inclusion must be continuous: a `check`).
3. **Refute — open in A, not in X:** a subset `subsetA` and `openInA ⊆ subsetA` open in the subspace
   but not in `threePoints`.

## T11 — Product topology

**Objective:** the product topology, and finite versus infinite restriction in arbitrary products.

1. **Construct — product topology:** `induced fst ⊓ induced snd`; checks: both projections and
   open rectangles are continuous/open.
2. **Construct — cylinder:** restrict one coordinate (`f i ∈ U`); concrete membership tests.
3. **Construct — finite box:** `∀ i ∈ S, f i ∈ U i` for `S : Finset ι`; coordinates outside `S`
   are free, `S = ∅` restricts nothing, each coordinate has its own set.
4. **Classify — box:** `∀ i, f i ∈ U i`; it lies in every finite box, but a function that is
   `true` only up to coordinate 100 is not in the box.

## T12 — Compactness

**Objective:** open covers and finite subcovers; an infinite discrete space is not compact.

1. **Construct — compactness:** every open cover has a finite subcover (`F : Finset (Set α)`,
   `↑F ⊆ C`, `⋃₀ ↑F = univ`); tests state both directions; checks pin the form.
2. **Refute — discrete ℕ:** `singletonCover` is the family of one-point sets `{n}`; membership
   tests, and a check proves `¬ MyCompact (discrete ℕ)` with it.

## T13 — Connectedness

**Objective:** separations, connectedness, nontrivial clopen sets.

1. **Construct — connectedness:** disjoint open sets covering the space include an empty one;
   one-point and indiscrete spaces are connected; checks: Sierpiński connected, discrete `Bool` not.
2. **Construct — nontrivial clopen set:** open, open complement, neither `∅` nor `univ`;
   false for Sierpiński, indiscrete `Bool`, one point.
3. **Connect — equivalence:** a check proves `¬ MyConnected τ ↔ HasNontrivialClopen τ`.

## T14 — Separation axioms

**Objective:** distinguish T0, T1 and Hausdorff with concrete examples.

1. **Construct — T0 and T1:** concrete tests: indiscrete `Fin 2` is not T0, Sierpiński is not T1,
   discrete `Fin 2` is T1.
2. **Construct — Hausdorff:** disjoint neighbourhoods; indiscrete `Fin 2` is not Hausdorff, a
   one-point space is (vacuously).
3. **Connect — strictness:** checks: Sierpiński is T0; the cofinite topology on `ℕ` is T1 but not
   Hausdorff.

## T15 — Neighbourhoods and convergence

**Objective:** neighbourhoods, convergence, `nhds`, non-unique limits.

1. **Construct — neighbourhood:** contains an open set around the point; indiscrete `{3, 4}` and
   Sierpiński `{false}` are not neighbourhoods; check: any `U` with `x ∈ U ⊆ s` works.
2. **Construct — convergence:** eventually in every neighbourhood; concrete convergence tests;
   check: discrete convergence is eventual equality.
3. **Connect — Mathlib:** `MathlibConverges` is `Tendsto u atTop (nhds x)`, `NeighbourhoodFilter x = nhds x`.
4. **Refute — non-unique limits:** `dualLimitSequence` converges to `true` and to `false` in
   Sierpiński space; check: limits are unique under a Hausdorff hypothesis.

## Shared examples and validation matrix

The shared modules provide finite discrete, indiscrete, Sierpiński (`Bool`), particular-point
and cofinite topologies, plus continuity/conversion lemmas. The reals use Mathlib's usual
topology. The referee tests each topology axiom independently: missing empty set/universal,
union failure, intersection failure, plus accepted standard examples. Properties receive a
positive, negative and nearby-property check: Sierpiński (T0 not T1, connected not indiscrete),
infinite cofinite (T1 not Hausdorff, compact not Hausdorff), and discrete-to-indiscrete identity
(continuous bijection not homeomorphism).

The first end-to-end vertical slice is fixed as T2 family construction, T4 topology structure,
T5 Sierpiński, T8 continuity and T9 continuous bijection. It must share the standard format,
include finite-model and genuine Lean checks, and include an explicit counterexample before
the remaining content is considered complete.
