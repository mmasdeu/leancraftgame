/- Hidden test battery for Level Functions. -/
import LeanCraftGame.Referee
import LeanCraftGame.L2.Player

open L2

#no_sorry squared
#no_sorry half
#no_sorry lastDigit
#no_sorry minusOne
#level_start "Functions"

#expect_true "squared 5 = 25" unfolding squared :
  squared 5 = 25
#expect_true "squared 0 = 0" unfolding squared :
  squared 0 = 0
#expect_true "squared 3 = 9" unfolding squared :
  squared 3 = 9
#expect_true "half 8 = 4" unfolding half :
  half 8 = 4
#expect_true "half 7 = 3 (rounded down)" unfolding half :
  half 7 = 3
#expect_true "half 0 = 0" unfolding half :
  half 0 = 0
#expect_true "lastDigit 427 = 7" unfolding lastDigit :
  lastDigit 427 = 7
#expect_true "lastDigit 30 = 0" unfolding lastDigit :
  lastDigit 30 = 0
#expect_true "lastDigit 5 = 5" unfolding lastDigit :
  lastDigit 5 = 5
#expect_true "minusOne 5 = 4" unfolding minusOne :
  minusOne 5 = 4
#expect_true "minusOne 0 = 0" unfolding minusOne :
  minusOne 0 = 0

#level_report
