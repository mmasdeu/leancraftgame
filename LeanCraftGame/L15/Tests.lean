/- Hidden test battery for Level Spot the bug: numbers. -/
import LeanCraftGame.Referee
import LeanCraftGame.L15.Player

namespace L15Ref
def IsPredecessor (a b : ℕ) : Prop := a = b - 1
def OnLine (x y : ℚ) : Prop := y = (x * x - 1) / (x - 1)
def half (n : ℕ) : ℚ := ((n / 2 : ℕ) : ℚ)
end L15Ref

#no_sorry L15.predA
#no_sorry L15.predB
#no_sorry L15.px
#no_sorry L15.py
#no_sorry L15.hn
#level_start "Spot the bug: numbers"

#expect_true "IsPredecessor accepts your two numbers" unfolding L15Ref.IsPredecessor L15.predA L15.predB :
  L15Ref.IsPredecessor L15.predA L15.predB
#expect_true "your two numbers are not consecutive" unfolding L15.predA L15.predB :
  L15.predA + 1 ≠ L15.predB
#expect_true "OnLine accepts your point" unfolding L15Ref.OnLine L15.px L15.py :
  L15Ref.OnLine L15.px L15.py
#expect_true "your point is not on the line y = x + 1" unfolding L15.px L15.py :
  L15.py ≠ L15.px + 1
#expect_true "half gets your number wrong" unfolding L15Ref.half L15.hn :
  L15Ref.half L15.hn ≠ (L15.hn : ℚ) / 2

#level_report
