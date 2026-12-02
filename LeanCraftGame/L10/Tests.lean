/- Hidden test battery: ∀ and →. -/
import LeanCraftGame.Referee
import LeanCraftGame.L10.Player

#no_sorry L10.FnUb
#no_sorry L10.MonotoneOn'
#no_sorry L10.Lipschitz
#no_sorry L10.Periodic
#no_sorry L10.q1
#level_start "∀ and →"

#expect_true "3 is an upper bound of the constant function 3" unfolding L10.FnUb :
  L10.FnUb (fun _ => 3) 3
#expect_false "5 is an upper bound of x ↦ x" unfolding L10.FnUb :
  L10.FnUb (fun x => x) 5
#expect_true "0 is an upper bound of x ↦ min x 0" unfolding L10.FnUb :
  L10.FnUb (fun x => min x 0) 0

#expect_true "x ↦ |x| is monotone on [0, ∞)" unfolding L10.MonotoneOn' :
  L10.MonotoneOn' (fun x => |x|) {x | 0 ≤ x}
#expect_true "x ↦ -|x| is monotone on (-∞, 0]" unfolding L10.MonotoneOn' :
  L10.MonotoneOn' (fun x => -|x|) {x | x ≤ 0}
#expect_false "x ↦ x² is monotone on (-∞, 0]" unfolding L10.MonotoneOn' :
  L10.MonotoneOn' (fun x => x ^ 2) {x | x ≤ 0}
#expect_true "x ↦ |x| is monotone on the two-point set {-1, 2}" unfolding L10.MonotoneOn' :
  L10.MonotoneOn' (fun x => |x|) {-1, 2}
#expect_true "every function is monotone on the empty set" unfolding L10.MonotoneOn' :
  ∀ f : ℝ → ℝ, L10.MonotoneOn' f ∅
#expect_equiv "MonotoneOn' is Mathlib's MonotoneOn" unfolding L10.MonotoneOn' :
  ∀ (f : ℝ → ℝ) (s : Set ℝ), L10.MonotoneOn' f s ↔ MonotoneOn f s

#expect_true "x ↦ 2x is Lipschitz with constant 2" unfolding L10.Lipschitz :
  L10.Lipschitz (fun x => 2 * x) 2
#expect_false "x ↦ 2x is Lipschitz with constant 1" unfolding L10.Lipschitz :
  L10.Lipschitz (fun x => 2 * x) 1
#expect_true "x ↦ -x is Lipschitz with constant 1" unfolding L10.Lipschitz :
  L10.Lipschitz (fun x => -x) 1
#expect_false "x ↦ x² is Lipschitz with constant 100" unfolding L10.Lipschitz :
  L10.Lipschitz (fun x => x ^ 2) 100

#expect_false "the constant function 0 is Lipschitz with constant -1" unfolding L10.Lipschitz :
  L10.Lipschitz (fun _ => 0) (-1)

#expect_true "the constant function 1 is periodic" unfolding L10.Periodic :
  L10.Periodic (fun _ => 1)
#expect_true "the fractional part x ↦ x - ⌊x⌋ is periodic" unfolding L10.Periodic :
  L10.Periodic (fun x => Int.fract x)
#expect_false "x ↦ x is periodic" unfolding L10.Periodic :
  L10.Periodic (fun x => x)

#expect_choice "Question 1: using a hypothesis with strict-implicit variables" : L10.q1 = 0

#level_report
