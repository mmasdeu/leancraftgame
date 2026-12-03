/-
# Connectedness

A **separation** of a space is a pair of open sets `U`, `V` that cover the space
(`U ∪ V = Set.univ`), are disjoint (`U ∩ V = ∅`), and are both nonempty. A space is
**connected** when it has no separation: whenever open sets `U`, `V` cover the space and
are disjoint, one of them is empty. (The empty space has no separation either.)

**Worked example.** On `Fin 3`, let the open sets be `∅`, `{0}`, `{1, 2}` and `univ`.
Then `U = {0}` and `V = {1, 2}` form a separation, so this space is not connected.
Notice that `{0}` is open *and* its complement `{1, 2}` is open: such a set is called
**clopen**. A clopen set other than `∅` and `univ` is **nontrivial**, and a space has
one exactly when it is not connected.

## Your tasks

1. Define `MyConnected`: any two disjoint open sets that cover the space include an empty one.
2. Define `HasNontrivialClopen`: some open set has an open complement and is neither `∅`
   nor `univ`.
-/
namespace T13

open LeanCraftGame.Topology

-- no separation: disjoint open sets that cover the space include an empty one
def MyConnected {α : Type*} (τ : MyTopology α) : Prop := sorry

-- some open set with open complement is neither `∅` nor `univ`
def HasNontrivialClopen {α : Type*} (τ : MyTopology α) : Prop := sorry

end T13
