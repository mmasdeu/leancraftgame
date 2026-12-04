/- Hidden test battery for Level Definitions and functions. -/
import LeanCraftGame.Referee
import LeanCraftGame.L1.Player

open L1

#no_sorry answer
#no_sorry language
#no_sorry half
#no_sorry lastDigit
#no_sorry untilAnswer
#level_start "Definitions and functions"

#expect_true "answer = 42" unfolding answer :
  answer = 42
#expect_true "language is the text Lean (with a capital L)" unfolding language :
  language = "Lean"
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
#expect_true "untilAnswer 40 = 2" unfolding untilAnswer answer :
  untilAnswer 40 = 2
#expect_true "untilAnswer 0 = 42" unfolding untilAnswer answer :
  untilAnswer 0 = 42
#expect_true "untilAnswer 42 = 0" unfolding untilAnswer answer :
  untilAnswer 42 = 0
#expect_true "untilAnswer 50 = 0 (subtraction stops at zero)" unfolding untilAnswer answer :
  untilAnswer 50 = 0

#level_report
