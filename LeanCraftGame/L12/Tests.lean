/- Hidden test battery for Level Integers and casts. -/
import LeanCraftGame.Referee
import LeanCraftGame.L12.Player

open L12

#no_sorry diff
#no_sorry distance
#no_sorry belowZero
#level_start "Integers and casts"

#expect_true "diff 3 5 = -2" unfolding diff :
  diff 3 5 = -2
#expect_true "diff 5 3 = 2" unfolding diff :
  diff 5 3 = 2
#expect_true "diff 0 0 = 0" unfolding diff :
  diff 0 0 = 0
#expect_true "distance 3 (-4) = 7" unfolding distance :
  distance 3 (-4) = 7
#expect_true "distance (-4) 3 = 7" unfolding distance :
  distance (-4) 3 = 7
#expect_true "distance 2 2 = 0" unfolding distance :
  distance 2 2 = 0
#expect_true "belowZero (-3) = 3" unfolding belowZero :
  belowZero (-3) = 3
#expect_true "belowZero (-1) = 1" unfolding belowZero :
  belowZero (-1) = 1
#expect_true "belowZero 5 = 0 (not negative)" unfolding belowZero :
  belowZero 5 = 0
#expect_true "belowZero 0 = 0" unfolding belowZero :
  belowZero 0 = 0
#expect_false "belowZero (-3) = 0 is false" unfolding belowZero :
  belowZero (-3) = 0

#level_report
