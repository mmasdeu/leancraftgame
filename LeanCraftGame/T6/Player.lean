/-
# Closed sets and closure

A topology only says which sets are open. Everything else is defined from that.

* A set is **closed** when its *complement* is open. "Closed" does **not**
  mean "not open": in Sierpiński space `{true}` is open, `{false}` is closed,
  and `∅` and `univ` are both.
* The **interior** of `s` is the biggest open set inside `s`: the union of all
  open sets contained in `s`.
* The **closure** of `s` is the smallest closed set around `s`: the intersection
  of all closed sets containing `s`.

You know `⋃₀ C`, the union of all sets in a family `C`. Its twin `⋂₀ C`
(type `\I0`) is the intersection of all of them. A family is often written in
set-builder style, like `{U | τ.IsOpen U ∧ x ∈ U}`: "all open sets around `x`".

```lean
-- the open sets around x
def OpenAround {α : Type*} (τ : MyTopology α) (x : α) : Set (Set α) :=
  {U | τ.IsOpen U ∧ x ∈ U}

-- the points that every open set around x contains
def Cell {α : Type*} (τ : MyTopology α) (x : α) : Set α := ⋂₀ OpenAround τ x
```

In Sierpiński space the open sets around `true` are `{true}` and `univ`, so
`Cell sierpinski true = {true}`; around `false` only `univ` is open, so
`Cell sierpinski false = univ`.

## Your tasks

Define `MyClosed`, `MyInterior`, `MyClosure`, `Dense` and `Clopen`. A set is
**dense** when its closure is the whole space; it is **clopen** when it is open
and closed at the same time.
-/
namespace T6

open LeanCraftGame.Topology

-- the open sets around x (already done)
def OpenAround {α : Type*} (τ : MyTopology α) (x : α) : Set (Set α) :=
  {U | τ.IsOpen U ∧ x ∈ U}

-- the points that every open set around x contains (already done)
def Cell {α : Type*} (τ : MyTopology α) (x : α) : Set α := ⋂₀ OpenAround τ x

-- the complement of s is open
def MyClosed {α : Type*} (τ : MyTopology α) (s : Set α) : Prop := sorry

-- the union of all open sets contained in s
def MyInterior {α : Type*} (τ : MyTopology α) (s : Set α) : Set α := sorry

-- the intersection of all closed sets that contain s (use MyClosed)
def MyClosure {α : Type*} (τ : MyTopology α) (s : Set α) : Set α := sorry

-- the closure of s is the whole space
def Dense {α : Type*} (τ : MyTopology α) (s : Set α) : Prop := sorry

-- open and closed at the same time
def Clopen {α : Type*} (τ : MyTopology α) (s : Set α) : Prop := sorry

end T6
