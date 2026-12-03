/- Hidden test battery for Level Spot the bug (Basics). -/
import LeanCraftGame.Referee
import LeanCraftGame.L6.Player

-- the referee's own copies: the colleague's code, and the right answers
namespace L6Ref
def middle (a b c : Nat) : Nat :=
  if a ≤ b then (if b ≤ c then b else c)
  else (if a ≤ c then a else c)
def median (a b c : Nat) : Nat := max (min a b) (min (max a b) c)
def countBetween (lo hi : Nat) : Nat := hi - lo + 1
def countBetweenRight (lo hi : Nat) : Nat := if lo ≤ hi then hi - lo + 1 else 0
end L6Ref

#no_sorry L6.ma
#no_sorry L6.mb
#no_sorry L6.mc
#no_sorry L6.lo
#no_sorry L6.hi
#level_start "Spot the bug"

#expect_true "middle gives the wrong answer on your three numbers" :
  L6Ref.middle L6.ma L6.mb L6.mc ≠ L6Ref.median L6.ma L6.mb L6.mc
#expect_true "countBetween gives the wrong answer on your two numbers" :
  L6Ref.countBetween L6.lo L6.hi ≠ L6Ref.countBetweenRight L6.lo L6.hi

#level_report
