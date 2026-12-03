/-
# Bases and generated topologies

Writing down every open set of a topology is often too much work. A **basis**
is a small family `B : Set (Set α)` from which all open sets are built by
unions: the open intervals are a basis of the line. A family is a basis when
two conditions hold.

* **It covers**: every point lies in some member of `B`.
* **Intersections are refined**: if `x ∈ U ∩ V` for two members `U` and `V`,
  some member `W` has `x ∈ W` and `W ⊆ U ∩ V`.

Note that `U ∩ V` itself does **not** have to be a member of `B`; it only has to
be filled up, around each of its points, by smaller members. So a basis is not a
topology: it may lack `∅`, `univ` and all unions.

The topology it **generates** consists of the sets `s` such that every point of
`s` has a member of `B` around it that stays inside `s`. (`∅` qualifies: it has
no points to check.)

Here is a different bounded-quantifier definition in the same style: `B` is
**finer** than `C` when every member of `B` sits inside a member of `C`.

```lean
def FinerThan {α : Type*} (B C : Set (Set α)) : Prop := ∀ U ∈ B, ∃ V ∈ C, U ⊆ V
```

## Your tasks

Define `CoversBy`, `IntersectionRefines` and `GeneratedOpen`.

A colleague tests "`B` is a basis" with `NaiveBasis`: covers, and any two
members have their intersection in `B`. That is too strict. The family `cells`
on four points is a basis, yet `NaiveBasis cells` fails: give two members
`firstCell` and `secondCell` of `cells` whose intersection is not in `cells`.
-/
namespace T7

-- B is finer than C (already done)
def FinerThan {α : Type*} (B C : Set (Set α)) : Prop := ∀ U ∈ B, ∃ V ∈ C, U ⊆ V

-- every point lies in some member of B
def CoversBy {α : Type*} (B : Set (Set α)) : Prop := sorry

-- for members U, V of B and x ∈ U ∩ V there is a member W of B with x ∈ W and W ⊆ U ∩ V
def IntersectionRefines {α : Type*} (B : Set (Set α)) : Prop := sorry

-- every point of s lies in a member of B that is contained in s
def GeneratedOpen {α : Type*} (B : Set (Set α)) (s : Set α) : Prop := sorry

-- the colleague's code, to read
def NaiveBasis {α : Type*} (B : Set (Set α)) : Prop :=
  CoversBy B ∧ ∀ U ∈ B, ∀ V ∈ B, U ∩ V ∈ B

-- a basis on four points (the referee uses its own copy)
def cells : Set (Set (Fin 4)) := {{0, 1, 2}, {1, 2, 3}, {1}, {2}}

-- a member of cells ...
def firstCell : Set (Fin 4) := sorry

-- ... and another one, such that firstCell ∩ secondCell is not a member of cells
def secondCell : Set (Fin 4) := sorry

end T7
