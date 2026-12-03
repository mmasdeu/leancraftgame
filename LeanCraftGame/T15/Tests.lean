/- Hidden test battery for T15 Neighbourhoods, filters and convergence. -/
import LeanCraftGame.Referee
import LeanCraftGame.Topology.Maps
import LeanCraftGame.T15.Player

open LeanCraftGame.Topology

#no_sorry T15.IsNeighbourhood
#no_sorry T15.MyConverges
#no_sorry T15.MathlibConverges
#no_sorry T15.NeighbourhoodFilter
#no_sorry T15.dualLimitSequence
#level_start "Neighbourhoods and convergence"

#expect_true "a neighbourhood contains an open neighbourhood" unfolding T15.IsNeighbourhood :
  ∀ {α : Type*} (τ : MyTopology α) (x : α) (s : Set α),
    T15.IsNeighbourhood τ x s → ∃ U, τ.IsOpen U ∧ x ∈ U ∧ U ⊆ s

#expect_false "IsNeighbourhood (indiscrete ℕ) 3 {3, 4} is false (it contains 3, but no open set around 3)" unfolding T15.IsNeighbourhood indiscrete :
  T15.IsNeighbourhood (indiscrete Nat) 3 {3, 4}
#expect_false "IsNeighbourhood sierpinski false {false} is false" unfolding T15.IsNeighbourhood sierpinski particularPoint :
  T15.IsNeighbourhood sierpinski false {false}
#expect_true "IsNeighbourhood (indiscrete ℕ) 3 univ is true" unfolding T15.IsNeighbourhood indiscrete :
  T15.IsNeighbourhood (indiscrete Nat) 3 Set.univ

#expect_true "convergence is eventual membership in every neighbourhood" unfolding T15.MyConverges :
  ∀ {α : Type*} (τ : MyTopology α) (u : ℕ → α) (x : α),
    T15.MyConverges τ u x → ∀ s, T15.IsNeighbourhood τ x s → ∃ N, ∀ n ≥ N, u n ∈ s

#expect_true "MyConverges (discrete ℕ) (fun n => if n < 5 then 0 else 7) 7 is true (only the tail matters)" unfolding T15.MyConverges T15.IsNeighbourhood discrete :
  T15.MyConverges (discrete Nat) (fun n => if n < 5 then 0 else 7) 7
#expect_true "MyConverges (indiscrete ℕ) (fun n => n % 2) 5 is true (every neighbourhood is univ)" unfolding T15.MyConverges T15.IsNeighbourhood indiscrete :
  T15.MyConverges (indiscrete Nat) (fun n => n % 2) 5
#expect_true "MyConverges sierpinski (fun _ => true) false is true (the only open set around false is univ)" unfolding T15.MyConverges T15.IsNeighbourhood sierpinski particularPoint :
  T15.MyConverges sierpinski (fun _ => true) false

#expect_true "Mathlib convergence is Tendsto atTop nhds" unfolding T15.MathlibConverges :
  ∀ {α : Type*} [TopologicalSpace α] (u : ℕ → α) (x : α),
    T15.MathlibConverges u x ↔ Filter.Tendsto u Filter.atTop (nhds x)

#expect_true "neighbourhood filter is nhds" unfolding T15.NeighbourhoodFilter :
  ∀ {α : Type*} [TopologicalSpace α] (x : α), T15.NeighbourhoodFilter x = nhds x

#expect_true "dualLimitSequence is eventually true (it must converge to true)" unfolding T15.dualLimitSequence :
  ∃ N : Nat, ∀ n ≥ N, T15.dualLimitSequence n = true

#level_report
