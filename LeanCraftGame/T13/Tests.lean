/- Hidden test battery for T13 Connectedness. -/
import LeanCraftGame.Referee
import LeanCraftGame.Topology.Maps
import LeanCraftGame.T13.Player

open LeanCraftGame.Topology

#no_sorry T13.MyConnected
#no_sorry T13.HasNontrivialClopen
#level_start "Connectedness"

#expect_true "connectedness rules out separations" unfolding T13.MyConnected :
  ∀ {α : Type*} (τ : MyTopology α), T13.MyConnected τ →
    ∀ U V : Set α, τ.IsOpen U → τ.IsOpen V → U ∪ V = Set.univ → U ∩ V = ∅ → U = ∅ ∨ V = ∅

#expect_true "MyConnected (indiscrete Bool) is true" unfolding T13.MyConnected indiscrete :
  T13.MyConnected (indiscrete Bool)
#expect_true "MyConnected (discrete Unit) is true (one point)" unfolding T13.MyConnected discrete :
  T13.MyConnected (discrete Unit)

#expect_false "HasNontrivialClopen sierpinski is false" unfolding T13.HasNontrivialClopen sierpinski particularPoint :
  T13.HasNontrivialClopen sierpinski
#expect_false "HasNontrivialClopen (indiscrete Bool) is false" unfolding T13.HasNontrivialClopen indiscrete :
  T13.HasNontrivialClopen (indiscrete Bool)
#expect_false "HasNontrivialClopen (discrete Unit) is false" unfolding T13.HasNontrivialClopen discrete :
  T13.HasNontrivialClopen (discrete Unit)
#expect_true "a nontrivial clopen set is open and has an open complement" unfolding T13.HasNontrivialClopen :
  ∀ {α : Type*} (τ : MyTopology α), T13.HasNontrivialClopen τ →
    ∃ U : Set α, τ.IsOpen U ∧ τ.IsOpen Uᶜ ∧ U ≠ ∅ ∧ U ≠ Set.univ
#expect_true "an open set with open complement, other than ∅ and univ, gives a nontrivial clopen set" unfolding T13.HasNontrivialClopen :
  ∀ {α : Type*} (τ : MyTopology α) (U : Set α), τ.IsOpen U → τ.IsOpen Uᶜ → U ≠ ∅ → U ≠ Set.univ →
    T13.HasNontrivialClopen τ

#level_report
