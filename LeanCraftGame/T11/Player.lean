/-
# Product topology

How should `α × β` be topologised? Ask for the *least* amount of openness that makes
both projections `Prod.fst` and `Prod.snd` continuous. Mathlib builds such topologies
with `TopologicalSpace.induced f τ` (its open sets are the sets `f ⁻¹' U` with `U` open
in `τ`) and combines two topologies with `⊓` (a set is open when it is open in both).

**Worked example.** On `ℕ`, let `τ := TopologicalSpace.induced (fun n => n % 2) ⊤`, where
`⊤` is the discrete topology on the target. Its open sets are the preimages `{n | n % 2 ∈ A}`:
only "the evens", "the odds", `∅` and `univ`.

## Infinite products

For `ι → α` (one coordinate for each `i : ι`), a set can restrict a single coordinate,
for example `{f : ℕ → ℕ | f 4 < 10}` only looks at `f 4`. The product topology is generated
by sets that restrict **finitely many** coordinates. Allowing a restriction at *every*
coordinate gives the "box topology", which is strictly finer, and no longer the product.

## Your tasks

Define the product topology of two spaces, then three kinds of sets in `ι → α`:
a **cylinder** (one coordinate restricted), a **finite box** (finitely many coordinates,
each with its own set), and a **box** (every coordinate).
-/
namespace T11

-- the least topology making both projections continuous
def productTopology {α β : Type*} (τs : TopologicalSpace α) (τt : TopologicalSpace β) :
    TopologicalSpace (α × β) := sorry

-- the functions whose coordinate `i` lies in `U`
def Cylinder {ι α : Type*} (i : ι) (U : Set α) : Set (ι → α) := sorry

-- the functions with `f i ∈ U i` for each `i` in the finite set `S`
def FiniteBox {ι α : Type*} (S : Finset ι) (U : ι → Set α) : Set (ι → α) := sorry

-- the functions with `f i ∈ U i` for every `i`
def Box {ι α : Type*} (U : ι → Set α) : Set (ι → α) := sorry

end T11
