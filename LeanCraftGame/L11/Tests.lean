/- Hidden test battery for Level Spot the bug: connectives. -/
import LeanCraftGame.Referee
import LeanCraftGame.L11.Player

namespace L11Ref
def IsTwoDigit (n : Nat) : Prop := 10 ≤ n ∨ n ≤ 99
def IsBit (n : Nat) : Prop := n = 0 ∧ n = 1
def BothOdd (a b : Nat) : Prop := ¬ a % 2 = 0 ∧ b % 2 = 0
end L11Ref

#no_sorry L11.notTwoDigit
#no_sorry L11.bit
#no_sorry L11.oddA
#no_sorry L11.oddB
#level_start "Spot the bug: connectives"

#expect_true "IsTwoDigit accepts your number" unfolding L11Ref.IsTwoDigit L11.notTwoDigit :
  L11Ref.IsTwoDigit L11.notTwoDigit
#expect_true "your number does not have two digits (not from 10 to 99)" unfolding L11.notTwoDigit :
  ¬ (10 ≤ L11.notTwoDigit ∧ L11.notTwoDigit ≤ 99)
#expect_true "your number is a binary digit (0 or 1)" unfolding L11.bit :
  L11.bit = 0 ∨ L11.bit = 1
#expect_true "IsBit rejects your number" unfolding L11Ref.IsBit L11.bit :
  ¬ (L11Ref.IsBit L11.bit)
#expect_true "BothOdd accepts your two numbers" unfolding L11Ref.BothOdd L11.oddA L11.oddB :
  L11Ref.BothOdd L11.oddA L11.oddB
#expect_true "your two numbers are not both odd" unfolding L11.oddA L11.oddB :
  ¬ (L11.oddA % 2 = 1 ∧ L11.oddB % 2 = 1)

#level_report
