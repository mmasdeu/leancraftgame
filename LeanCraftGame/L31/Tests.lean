/- Hidden test battery for the level "Bundled morphisms". -/
import LeanCraftGame.Referee
import LeanCraftGame.L31.Player

open L31

#no_sorry IsMonoidHom
#no_sorry comp_mul
#no_sorry q1
#no_sorry q2
#level_start "Bundled morphisms"

#expect_true "n ↦ n² is a homomorphism of (ℕ, *)" unfolding IsMonoidHom :
  IsMonoidHom (fun n : ℕ => n ^ 2)
#expect_false "The constant map 0 is a homomorphism of (ℕ, *)" unfolding IsMonoidHom :
  IsMonoidHom (fun _ : ℕ => (0 : ℕ))
#expect_false "n ↦ 2n is a homomorphism of (ℕ, *)" unfolding IsMonoidHom :
  IsMonoidHom (fun n : ℕ => 2 * n)
#expect_false "n ↦ -n is a homomorphism of (ℤ, *)" unfolding IsMonoidHom :
  IsMonoidHom (fun n : ℤ => -n)
#expect_true "The constant map 1 is a homomorphism of (ℕ, *)" unfolding IsMonoidHom :
  IsMonoidHom (fun _ : ℕ => (1 : ℕ))
#expect_true "Every bundled f : ℕ →* ℤ satisfies IsMonoidHom f" unfolding IsMonoidHom :
  ∀ f : ℕ →* ℤ, IsMonoidHom f
#expect_equiv "comp_mul: the composite respects multiplication" :
  comp_mul ↔ ∀ {M N P : Type} [Monoid M] [Monoid N] [Monoid P] (f : M →* N) (g : N →* P) (a b : M),
    (g.comp f) (a * b) = (g.comp f) a * (g.comp f) b
  using fun f g a b => map_mul (g.comp f) a b
#expect_choice "Question 1: map_mul for an additive homomorphism" : q1 = false
#expect_choice "Question 2: the bundled type of n ↦ 3n" : q2 = 1

#level_report
