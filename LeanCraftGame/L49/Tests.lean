/- Hidden test battery for Level Your first structure. -/
import LeanCraftGame.Referee
import LeanCraftGame.L49.Player

open L49

#level_start "Your first structure"

#no_sorry StrictOrder'

-- things that should be accepted
#expect_model "Interval [2, 5] is an interval" :
  Interval.mk 2 5
#expect_model "Interval [5, 5] is an interval" :
  Interval.mk 5 5
#expect_model "< on ℕ is a strict order" :
  StrictOrder'.mk (α := ℕ) (fun a b => a < b)
#expect_model "> on ℕ is a strict order" :
  StrictOrder'.mk (α := ℕ) (fun a b => b < a)
#expect_model "the always-false relation is a strict order" :
  StrictOrder'.mk (α := ℕ) (fun _ _ => False)
#expect_model "'a % 2 < b % 2' on {0, …, 3} is a strict order" :
  StrictOrder'.mk (α := Fin 4) (fun a b => a.val % 2 < b.val % 2)
-- junk that should be rejected
#expect_not_model "Interval [5, 2] is not an interval" :
  Interval.mk 5 2
#expect_not_model "Interval [1, 0] is not an interval" :
  Interval.mk 1 0
#expect_not_model "≤ on ℕ is not a strict order" :
  StrictOrder'.mk (α := ℕ) (fun a b => a ≤ b)
#expect_not_model "equality on ℕ is not a strict order" :
  StrictOrder'.mk (α := ℕ) (fun a b => a = b)
#expect_not_model "the always-true relation is not a strict order" :
  StrictOrder'.mk (α := ℕ) (fun _ _ => True)
#expect_not_model "≠ on ℕ is not a strict order" :
  StrictOrder'.mk (α := ℕ) (fun a b => a ≠ b)
#expect_not_model "'differ by exactly 1' on {0, 1, 2} is not a strict order" :
  StrictOrder'.mk (α := Fin 3) (fun a b => a.val + 1 = b.val ∨ b.val + 1 = a.val)

#level_report
