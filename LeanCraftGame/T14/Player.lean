/-
# Separation axioms

How well can the open sets tell two different points apart? Three standard answers,
from weakest to strongest, for all points `x ≠ y`:

* **T0**: some open set contains one of the two points but not the other;
* **T1**: some open set contains `x` but not `y` (and, since `x` and `y` are arbitrary,
  also one containing `y` but not `x`);
* **Hausdorff**: there are *disjoint* open sets `U ∋ x` and `V ∋ y`.

Hausdorff implies T1, and T1 implies T0.

**Worked example.** On `Fin 3`, let the open sets be `∅`, `{0}`, `{0, 1}` and `univ`.
The points are told apart by `{0}` (`0` against `1` or `2`) and by `{0, 1}` (`1` against `2`),
so the space is T0. It is not T1: every open set containing `1` also contains `0`.

## Your tasks

Define `MyT0`, `MyT1` and `MyHausdorff` for a `MyTopology`. Write `U ∩ V = ∅` for
"disjoint".
-/
namespace T14

open LeanCraftGame.Topology

-- two different points are told apart by an open set containing one of them but not the other
def MyT0 {α : Type*} (τ : MyTopology α) : Prop := sorry

-- for two different points `x`, `y`, an open set contains `x` but not `y`
def MyT1 {α : Type*} (τ : MyTopology α) : Prop := sorry

-- two different points have disjoint open sets around them
def MyHausdorff {α : Type*} (τ : MyTopology α) : Prop := sorry

end T14
