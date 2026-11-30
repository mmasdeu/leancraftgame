/- Hidden test battery: Topological spaces. -/
import LeanCraftGame.Referee
import LeanCraftGame.Lib.Topology
import LeanCraftGame.L39.Player

open L39 Top

namespace L39Ref
/-- Sam's continuity, with images. -/
def SamCont {m n : Nat} (T : Family m) (S : Family n) (f : Fin m → Fin n) : Prop :=
  ∀ U ∈ T, Ref.img f U ∈ S
instance {m n : Nat} (T : Family m) (S : Family n) (f : Fin m → Fin n) :
    Decidable (SamCont T S f) := by unfold SamCont; infer_instance
/-- The constant sequence at `p` converges to `x`. -/
def ConstConverges {n : Nat} (T : Family n) (p x : Fin n) : Prop := ∀ U ∈ T, x ∈ U → p ∈ U
instance {n : Nat} (T : Family n) (p x : Fin n) : Decidable (ConstConverges T p x) := by
  unfold ConstConverges; infer_instance
end L39Ref

#no_sorry mySierpinski
#no_sorry IsCont
#no_sorry IsT2
#no_sorry L39.p
#no_sorry L39.x
#no_sorry L39.y
#no_sorry f₂
#no_sorry q1
#level_start "Topological spaces"

-- the axioms: the standard examples are accepted, impostors are not
#expect_model "Sierpiński space satisfies your axioms" :
  FinTopology.mk (n := 2) sierpinski
#expect_model "The particular-point topology at 0 on 3 points satisfies your axioms" :
  FinTopology.mk (n := 3) (particularPoint 3 0)
#expect_model "The discrete topology on 3 points satisfies your axioms" :
  FinTopology.mk (n := 3) (discrete 3)
#expect_not_model "{∅, {0}} on 2 points is ruled out" :
  FinTopology.mk (n := 2) {∅, {0}}
#expect_not_model "{∅, {0, 1}, {1, 2}, {0, 1, 2}} is ruled out" :
  FinTopology.mk (n := 3) {∅, {0, 1}, {1, 2}, Finset.univ}
#expect_not_model "{∅, {0}, {1}, {0, 1, 2}} is ruled out" :
  FinTopology.mk (n := 3) {∅, {0}, {1}, Finset.univ}

#expect_true "Your Sierpiński space is the referee's" unfolding mySierpinski :
  mySierpinski = sierpinski

-- continuity
#expect_true "The identity of Sierpiński space is continuous" unfolding IsCont Ref.pre :
  IsCont sierpinski sierpinski id
#expect_false "The identity from Sierpiński space to the discrete space on {0, 1} is continuous" unfolding IsCont Ref.pre :
  IsCont sierpinski (discrete 2) id
#expect_true "The identity from the discrete space on {0, 1} to Sierpiński space is continuous" unfolding IsCont Ref.pre :
  IsCont (discrete 2) sierpinski id
#expect_false "Swapping the two points of Sierpiński space is continuous" unfolding IsCont Ref.pre :
  IsCont sierpinski sierpinski ![1, 0]

-- Hausdorff
#expect_false "Sierpiński space is T2" unfolding IsT2 : IsT2 sierpinski
#expect_false "The indiscrete space on 2 points is T2" unfolding IsT2 : IsT2 (indiscrete 2)
#expect_true "The discrete space on 3 points is T2" unfolding IsT2 : IsT2 (discrete 3)
#expect_true "The one-point space is T2 (no two points to separate)" unfolding IsT2 :
  IsT2 (indiscrete 1)
#expect_false "{∅, {0}, {1, 2}, {0, 1, 2}} is T2" unfolding IsT2 :
  IsT2 ({∅, {0}, {1, 2}, Finset.univ} : Family 3)

-- two limits
#expect_true "x and y are different" unfolding L39.x L39.y : L39.x ≠ L39.y
#expect_true "The constant sequence p converges to x" unfolding L39.p L39.x :
  L39Ref.ConstConverges sierpinski L39.p L39.x
#expect_true "The constant sequence p converges to y" unfolding L39.p L39.y :
  L39Ref.ConstConverges sierpinski L39.p L39.y

-- Sam's continuity
#expect_true "Sam's definition accepts f₂" unfolding f₂ :
  L39Ref.SamCont sierpinski (discrete 2) f₂
#expect_false "f₂ is continuous from Sierpiński space to discrete 2" unfolding f₂ :
  Ref.IsContinuous sierpinski (discrete 2) f₂

#expect_choice "Question 1: Sam's `Tendsto f (𝓝 (f x)) (𝓝 x)` on constant functions" : q1 = false

#level_report
