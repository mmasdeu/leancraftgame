/- Hidden test battery: Vector spaces and linear maps. -/
import LeanCraftGame.Referee
import LeanCraftGame.L35.Player

open L35

#no_sorry rot
#no_sorry u
#no_sorry w
#no_sorry a
#no_sorry b
#no_sorry ker_bot
#no_sorry q1
#no_sorry q2
#no_sorry q3
#level_start "Vector spaces and linear maps"

#expect_choice "Question 1: the sum of the two axes" : q1 = 1
#expect_choice "Question 2: is the line `y = 2x + 1` a subspace?" : q2 = false
#expect_choice "Question 3: does Mathlib's `LinearMap.ker_eq_bot` need a field?" : q3 = false

#expect_true "rot sends ![1, 0] to ![0, 1]" unfolding rot : rot ![1, 0] = ![0, 1]
#expect_true "rot sends ![0, 1] to ![-1, 0]" unfolding rot : rot ![0, 1] = ![-1, 0]
#expect_true "rot is additive (map_add')" unfolding rot :
  ∀ x y : Fin 2 → ℚ, rot (x + y) = rot x + rot y
#expect_true "rot commutes with scalars (map_smul')" unfolding rot :
  ∀ (c : ℚ) (x : Fin 2 → ℚ), rot (c • x) = c • rot x
#expect_false "some u and w make shift additive" unfolding shift :
  ∃ u w : Fin 2 → ℚ, shift (u + w) = shift u + shift w
#expect_true "the axes contain 0 and are closed under scalar multiples" unfolding axes :
  (0 : Fin 2 → ℚ) ∈ axes ∧ ∀ (c x y : ℚ), x * y = 0 → (c * x) * (c * y) = 0
#expect_true "your u and w: shift (u + w) ≠ shift u + shift w" unfolding shift u w :
  shift (u + w) ≠ shift u + shift w
#expect_true "your a and b lie on the axes" unfolding axes a b : a ∈ axes ∧ b ∈ axes
#expect_true "a + b is not on the axes" unfolding axes a b : a + b ∉ axes
#expect_equiv "ker_bot: injective iff the kernel is ⊥" :
  ker_bot ↔ ∀ {K V W : Type} [Field K] [AddCommGroup V] [Module K V] [AddCommGroup W]
    [Module K W] (f : V →ₗ[K] W), LinearMap.ker f = ⊥ ↔ Function.Injective f
  using fun f => LinearMap.ker_eq_bot

#level_report
