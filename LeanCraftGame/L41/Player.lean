/-
# Integrals and measures

*The last project before the audit: integrals. Noor wants the fundamental theorem of
calculus in the library, and a warning list of the places where Mathlib's integral says
less than it seems.*

Mathlib's **interval integral** is the integral of a first calculus course:

```lean
∫ x in a..b, f x        -- the integral of f from a to b
∫ x in (0:ℝ)..1, x ^ 2  -- = 1 / 3
```

* `∫ x in a..b, f x` is a real number. The `x` is bound, like in `fun x => …`. The
  `(0:ℝ)` tells Lean the bounds are reals.
* It's oriented: `∫ x in b..a, f x = -∫ x in a..b, f x`.
* Like `deriv`, it's a total function, with a junk value where there's no honest answer.

## The fundamental theorem of calculus

*If `f` has derivative `f'(x)` at every point `x` between `a` and `b`, and `f'` is
integrable there, then `∫ₐᵇ f'(x) dx = f(b) - f(a)`.* No order between `a` and `b` is
assumed: the integral is oriented. Two names you need:

* `Set.uIcc a b` (written `[[a, b]]` after `open Interval`) is the closed interval between
  `a` and `b`, in either order: `Set.Icc (min a b) (max a b)`.
* `IntervalIntegrable f' MeasureTheory.volume a b` says that `f'` is integrable between
  `a` and `b`.

## Measures

Behind the integral is a **measure**. On `ℝ` it's `MeasureTheory.volume`, the length.
Measures take values in `ENNReal` (also written `ℝ≥0∞`), the numbers in `[0, ∞]`, since a
set can have infinite measure. A numeral such as `2` can be written directly as an
`ENNReal`.

* `MeasurableSet s`: `s` is one of the sets the measure is defined on.
* `∀ᵐ x ∂μ, P x`: `P x` holds for almost every `x` (`∂μ` reads "with respect to `μ`").
* `∫ x, f x ∂μ`: the integral of `f` over the whole space with respect to `μ`.

:::more Integral junk
Where `f` is not integrable, `∫ x in a..b, f x` is `0`: `intervalIntegral.integral_undef`
(and `MeasureTheory.integral_undef` for `∫ x, f x ∂μ`). So a conclusion of the form
`∫ … = c` proves little unless integrability is assumed or follows from the hypotheses.
Mathlib's `intervalIntegral.integral_eq_sub_of_hasDerivAt` is the theorem of this level.
:::

:::more `ℝ≥0∞` arithmetic
`ENNReal` has `⊤ = ∞`, with `⊤ + x = ⊤` and `0 * ⊤ = 0`. Converting back to `ℝ` is
another junk value: `ENNReal.toReal ⊤ = 0` (`ENNReal.toReal_top`). Mathlib's
`MeasureTheory.Measure.real` (`μ.real s`) is `(μ s).toReal`, so it is `0` for a set of
infinite measure.
:::

:::more Almost everywhere
`∀ᵐ x ∂μ, P x` is the filter statement `∀ᶠ x in ae μ, P x`, like "eventually" in
{{level:filters}}. The filter `ae μ` holds the sets whose complement has measure `0`.
Mathlib's dominated convergence theorem,
`MeasureTheory.tendsto_integral_of_dominated_convergence`, is stated with it: the bound
`‖F n a‖ ≤ bound a` and the pointwise limit are only asked for almost every `a`.
:::

## Your task

1. `I2`: the integral of `x ↦ x²` from `0` to `1`, written with `∫`.
2. `vol`: the measure of the closed interval `[0, 2]` of `ℝ`, written with
   `MeasureTheory.volume`.
3. `ftc`: the fundamental theorem of calculus, as stated above. The referee compares the
   variables in order, so start with `(f f' : ℝ → ℝ) (a b : ℝ)`; the hypotheses may come
   in any order.
4. Answer the questions below the lesson.
-/
import Mathlib.Analysis.SpecialFunctions.Integrals.Basic
import Mathlib.MeasureTheory.Integral.IntervalIntegral.FundThmCalculus

namespace L41

def I2 : ℝ := sorry

def vol : ENNReal := sorry

statement ftc : sorry

def q1 : Bool := sorry
def q2 : Fin 4 := sorry

end L41
