/-
# Derivatives

*New project: calculus. Noor wants Rolle's theorem and the mean value theorem in the
library, stated as the textbook states them, and a word on what a derivative is when
the map goes from the plane to ℝ. Sam's first attempt already mixed up two arguments, so
read the signatures slowly.*

## Three ways to say "derivative"

```lean
deriv f x                  -- a real number: the derivative of f at x
HasDerivAt f f' x          -- a statement: f has derivative f' at x
DifferentiableAt ℝ f x     -- a statement: f is differentiable at x
```

* `deriv f x` is a number you can compute with: `deriv (fun x : ℝ => x ^ 2) 3` is `6`.
* `HasDerivAt f f' x` takes the function, then the derivative, then the point.
* `DifferentiableAt ℝ f x` names `ℝ` because Mathlib also differentiates over `ℂ`. On a
  set, write `DifferentiableOn ℝ f s`, and `ContinuousOn f s` for continuity on `s`.

`Set.Icc a b` is `[a, b]` and `Set.Ioo a b` is `(a, b)` (closed or open at each end).
"Some `c` in `(a, b)` has `P c`" is `∃ c ∈ Set.Ioo a b, P c`.

## A junk value

`deriv f x` is always defined. Where `f` has no derivative, it's `0`. So
`deriv (fun x : ℝ => min x 3) 3 = 0`, despite the corner. A real `0` looks the same:
`x² - 4x + 4` has derivative `0` at `2`, where the graph is flat. It's the convention of
`x / 0 = 0`. A statement that says `deriv f c = 0` says less than it seems, unless
something else makes `f` differentiable at `c`.

## Maps between normed spaces

For `f : E → F` between normed spaces (vector spaces over `ℝ` with a norm `‖x‖`, such as
`ℝ × ℝ` and `ℝ`), the derivative at a point is a linear map, not a number:

```lean
fderiv ℝ f x : E →L[ℝ] F
```

`E →L[ℝ] F` is the type of continuous linear maps from `E` to `F`. `×` binds tighter than
`→L[ℝ]`, so `ℝ →L[ℝ] ℝ × ℝ` has target `ℝ × ℝ`. You apply one like a function:
`fderiv ℝ f x v` is the derivative of `f` at `x` in the direction `v`.

:::more Which derivative to state with
`deriv` is convenient in conclusions, because it is a term. In hypotheses it is a trap:
`deriv f x = 2` does not say that `f` is differentiable at `x`, while `HasDerivAt f 2 x`
does (`HasDerivAt.deriv` and `HasDerivAt.differentiableAt` recover both). When you audit
a statement that uses `deriv`, look for the differentiability hypothesis, or check that
the junk value `0` makes no difference.
:::

:::more `fderiv` and `deriv`
`deriv f x` is defined as `fderiv ℝ f x 1`: the derivative in the direction `1`. In
`fderiv ℝ f x` the field is explicit and the spaces `E`, `F` are implicit, read off from
`f`. The general theory is for `f : E → F` over any nontrivially normed field `𝕜`, which
is why signatures show `𝕜` where you write `ℝ`. On `ℝ × ℝ` the norm is
`‖(x, y)‖ = max |x| |y|`; all norms on a finite-dimensional space give the same
derivatives.
:::

:::more Other derivatives
`derivWithin f s x` and `HasDerivWithinAt f f' s x` only look at points of `s`. One-sided
derivatives are the case `s = Set.Ici x` or `Set.Iic x`. On a closed interval `[a, b]`,
Mathlib's statements usually ask for `DifferentiableOn ℝ f (Set.Ioo a b)` or use
`derivWithin` at the endpoints.
:::

## Your task

1. `sq_hasDeriv`: *`x ↦ x²` has derivative `6` at `3`*, with `HasDerivAt`.
2. `rolle`: *Let `f : ℝ → ℝ` and `a < b`. If `f` is continuous on `[a, b]`,
   differentiable on `(a, b)`, and `f(a) = f(b)`, then `f'(c) = 0` for some
   `c ∈ (a, b)`.* Use `deriv` for `f'(c)`.
3. `mvt`: *Let `f : ℝ → ℝ` and `a < b`. If `f` is continuous on `[a, b]` and
   differentiable on `(a, b)`, then `f'(c) = (f(b) - f(a)) / (b - a)` for some
   `c ∈ (a, b)`.*
4. `Df`: replace the first `sorry` by the type of `fderiv ℝ f p`, and the second by
   `fderiv ℝ f p`.
5. Answer the questions below the lesson.

For `rolle` and `mvt`, the referee compares the variables in order, so write them as
`(f : ℝ → ℝ) (a b : ℝ)`. The hypotheses may come in any order.
-/
import Mathlib.Analysis.Calculus.Deriv.Pow
import Mathlib.Analysis.Calculus.Deriv.Abs
import Mathlib.Analysis.Calculus.LocalExtr.Rolle
import Mathlib.Analysis.Calculus.MeanValue
import Mathlib.Analysis.Calculus.Deriv.MeanValue
import Mathlib.Analysis.Calculus.FDeriv.Prod

namespace L40

statement sq_hasDeriv : sorry

statement rolle : sorry

statement mvt : sorry

-- the derivative of a function from the plane to ℝ, at a point p
def Df (f : ℝ × ℝ → ℝ) (p : ℝ × ℝ) : sorry := sorry

def q1 : Fin 4 := sorry
def q2 : Bool := sorry
def q3 : Fin 4 := sorry

end L40
