/-
# Compactness

An **open cover** of a space is a family `C : Set (Set α)` of open sets whose union is
everything: `⋃₀ C = Set.univ` (`⋃₀ C` is the union of all the members of `C`).
A **finite subcover** is a *finite* subfamily that still covers: a `F : Finset (Set α)`
with `↑F ⊆ C` and `⋃₀ ↑F = Set.univ` (the arrow `↑F` turns the finite set `F` into an
ordinary `Set (Set α)`).

**Worked example.** In the discrete space `Bool`, the family `{{true}, {false}, univ}` is an
open cover. The finite set `{univ}` is a finite subcover, and so is `{{true}, {false}}`.
(Taking the whole cover again would not help in general: it need not be finite.)

A space is **compact** when *every* open cover has a finite subcover. Finite spaces are
compact, and so are infinite cofinite spaces; the infinite discrete space `ℕ` is not.
To see that, you will give an open cover of `ℕ` that no finite subfamily can cover.

## Your tasks

1. Define `MyCompact`: every open cover has a finite subcover.
2. Define `singletonCover`, the cover of the discrete space `ℕ` by its one-point sets `{n}`.
-/
namespace T12

open LeanCraftGame.Topology

-- every open cover has a finite subcover
def MyCompact {α : Type*} (τ : MyTopology α) : Prop := sorry

-- the one-point sets `{n}`, for all `n : ℕ`
def singletonCover : Set (Set ℕ) := sorry

end T12
