/- Hidden test battery: Derivatives. -/
import LeanCraftGame.Referee
import LeanCraftGame.L40.Player

theorem L40T.sq_ref : HasDerivAt (fun x : ℝ => x ^ 2) 6 3 := by
  have := hasDerivAt_pow 2 (3 : ℝ); norm_num at this; exact this

-- Facts the referee may use: Mathlib's derivative of `|x|`, and `HasDerivAt` in terms of `deriv`.
@[simp] theorem L40T.deriv_abs' (x : ℝ) : deriv (fun y : ℝ => |y|) x = SignType.sign x :=
  deriv_abs x
@[simp] theorem L40T.hasDerivAt_iff' {f : ℝ → ℝ} {f' x : ℝ} :
    HasDerivAt f f' x ↔ DifferentiableAt ℝ f x ∧ deriv f x = f' := by
  constructor
  · intro h; exact ⟨h.differentiableAt, h.deriv⟩
  · rintro ⟨h₁, rfl⟩; exact h₁.hasDerivAt
-- the derivative of the first coordinate is the projection
@[simp] theorem L40T.fderiv_fst' (p : ℝ × ℝ) :
    fderiv ℝ (fun q : ℝ × ℝ => q.1) p = ContinuousLinearMap.fst ℝ ℝ ℝ :=
  fderiv_fst

@[simp] theorem L40T.not_diff_abs : ¬ DifferentiableAt ℝ (fun y : ℝ => |y|) 0 :=
  not_differentiableAt_abs_zero
@[simp] theorem L40T.deriv_inv_zero : deriv (fun x : ℝ => x⁻¹) 0 = 0 := by rw [deriv_inv]; simp

#no_sorry L40.sq_hasDeriv
#no_sorry L40.rolle
#no_sorry L40.mvt
#no_sorry L40.Df
#no_sorry L40.q1
#no_sorry L40.q2
#no_sorry L40.q3
#level_start "Derivatives"

#expect_choice "Question 1: why Mathlib's Rolle needs no differentiability" : L40.q1 = 1
#expect_choice "Question 2: `deriv f x = 2` and differentiability" : L40.q2 = true
#expect_choice "Question 3: what kind of object `fderiv ℝ f x` is" : L40.q3 = 2

#expect_true "In Mathlib, deriv (fun x => |x|) 0 = 0" :
  deriv (fun x : ℝ => |x|) 0 = 0
#expect_false "In Mathlib, HasDerivAt (fun x => |x|) 0 0" :
  HasDerivAt (fun x : ℝ => |x|) 0 0
#expect_true "In Mathlib, deriv (fun x => x⁻¹) 0 = 0" :
  deriv (fun x : ℝ => x⁻¹) 0 = 0
#expect_equiv "sq_hasDeriv says: x ↦ x² has derivative 6 at 3" :
  L40.sq_hasDeriv ↔ HasDerivAt (fun x : ℝ => x ^ 2) 6 3
  using L40T.sq_ref
#expect_equiv "rolle is Rolle's theorem" :
  L40.rolle ↔ ∀ (f : ℝ → ℝ) (a b : ℝ), a < b → ContinuousOn f (Set.Icc a b) →
    DifferentiableOn ℝ f (Set.Ioo a b) → f a = f b → ∃ c ∈ Set.Ioo a b, deriv f c = 0
  using fun _ _ _ hab hc _ hfab => exists_deriv_eq_zero hab hc hfab
#expect_equiv "mvt is the mean value theorem" :
  L40.mvt ↔ ∀ (f : ℝ → ℝ) (a b : ℝ), a < b → ContinuousOn f (Set.Icc a b) →
    DifferentiableOn ℝ f (Set.Ioo a b) → ∃ c ∈ Set.Ioo a b, deriv f c = (f b - f a) / (b - a)
  using fun f _ _ => exists_deriv_eq_slope f
#expect_type "Df has the type of a derivative of a map ℝ × ℝ → ℝ" :
  L40.Df : (ℝ × ℝ → ℝ) → ℝ × ℝ → (ℝ × ℝ →L[ℝ] ℝ)
#expect_true "Df f p is the derivative of f at p: for f (x, y) = x, at (0, 0), in the direction (1, 0), it is 1" unfolding L40.Df :
  L40.Df (fun q => q.1) (0, 0) (1, 0) = 1

#level_report
