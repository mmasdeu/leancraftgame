/- Hidden test battery for Level Making choices. -/
import LeanCraftGame.Referee
import LeanCraftGame.L3.Player

open L3

#no_sorry clamp
#no_sorry absDiff
#no_sorry collatz
#level_start "Making choices"

-- the worked example
#expect_true "biggest 3 8 = 8" unfolding biggest :
  biggest 3 8 = 8
#expect_true "biggest 8 3 = 8" unfolding biggest :
  biggest 8 3 = 8
-- your functions
#expect_true "clamp 3 8 5 = 5 (inside: unchanged)" unfolding clamp :
  clamp 3 8 5 = 5
#expect_true "clamp 3 8 1 = 3 (too small)" unfolding clamp :
  clamp 3 8 1 = 3
#expect_true "clamp 3 8 20 = 8 (too large)" unfolding clamp :
  clamp 3 8 20 = 8
#expect_true "clamp 3 8 3 = 3" unfolding clamp :
  clamp 3 8 3 = 3
#expect_true "clamp 3 8 8 = 8" unfolding clamp :
  clamp 3 8 8 = 8
#expect_true "absDiff 10 4 = 6" unfolding absDiff :
  absDiff 10 4 = 6
#expect_true "absDiff 4 10 = 6 (the smaller number comes first)" unfolding absDiff :
  absDiff 4 10 = 6
#expect_true "absDiff 7 7 = 0" unfolding absDiff :
  absDiff 7 7 = 0
#expect_true "collatz 6 = 3" unfolding collatz :
  collatz 6 = 3
#expect_true "collatz 7 = 22" unfolding collatz :
  collatz 7 = 22
#expect_true "collatz 0 = 0" unfolding collatz :
  collatz 0 = 0

#level_report
