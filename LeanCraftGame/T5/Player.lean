/-
# Standard examples of topologies

Four ready-made recipes build the spaces that will come back again and again in this
world. Each takes a type, or a point, and gives a `MyTopology`:

* `discrete α`: every set is open;
* `indiscrete α`: only `∅` and `Set.univ` are open;
* `particularPoint p`: a set is open when it is `∅` or contains the point `p`;
* `cofinite α`: a set is open when it is `∅` or its complement is finite.

For `τ : MyTopology α`, the statement `τ.IsOpen s` says that `s` is open.

```lean
-- every subset of {0, 1, 2} is open, for instance {1}
def discreteOnFin3 : MyTopology (Fin 3) := discrete (Fin 3)
```

The **Sierpiński space** has just two points, `true` and `false`. The set `{true}` is open,
but `{false}` is not.

## Your tasks

Build five spaces, choosing the recipe and its argument yourself:

* `discreteOnNat`: on `ℕ`, every set is open;
* `indiscreteOnNat`: on `ℕ`, only `∅` and `ℕ` are open;
* `sierpinskiSpace`: on `Bool`, with `{true}` open and `{false}` not open;
* `particularPointAtZero`: on `ℕ`, the open sets are `∅` and the sets containing `0`;
* `cofiniteOnNat`: on `ℕ`, the open sets are `∅` and the sets with a finite complement.
-/
namespace T5

open LeanCraftGame.Topology

def discreteOnNat : MyTopology Nat := sorry

def indiscreteOnNat : MyTopology Nat := sorry

def sierpinskiSpace : MyTopology Bool := sorry

def particularPointAtZero : MyTopology Nat := sorry

def cofiniteOnNat : MyTopology Nat := sorry

end T5
