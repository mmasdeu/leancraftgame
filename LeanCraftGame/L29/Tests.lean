/- Hidden test battery for Level Mathlib's names, for any type. -/
import LeanCraftGame.Referee
import LeanCraftGame.L29.Player

open L29

#no_sorry TwinPrime
#no_sorry CommonDivisor
#level_start "Mathlib's names, for any type"

-- the worked example
#expect_true "EvenBelow (fun n : ℕ => -(n : ℤ)) 0 is true" unfolding EvenBelow :
  EvenBelow (fun n : ℕ => -(n : ℤ)) 0
#expect_false "EvenBelow (fun n : ℕ => (n : ℤ)) 5 is false" unfolding EvenBelow :
  EvenBelow (fun n : ℕ => (n : ℤ)) 5
-- Mathlib's names
#expect_true "TwinPrime 5 is true" unfolding TwinPrime :
  TwinPrime 5
#expect_true "TwinPrime 11 is true" unfolding TwinPrime :
  TwinPrime 11
#expect_false "TwinPrime 7 is false" unfolding TwinPrime :
  TwinPrime 7
#expect_false "TwinPrime 2 is false" unfolding TwinPrime :
  TwinPrime 2
#expect_true "CommonDivisor 3 6 9 is true" unfolding CommonDivisor :
  CommonDivisor 3 6 9
#expect_true "CommonDivisor 5 0 0 is true" unfolding CommonDivisor :
  CommonDivisor 5 0 0
#expect_false "CommonDivisor 2 6 9 is false" unfolding CommonDivisor :
  CommonDivisor 2 6 9
-- any ordered type
#expect_true "Between (2 : ℕ) 5 5 is true" unfolding Between :
  Between (2 : ℕ) 5 5
#expect_true "Between (-3 : ℤ) 3 0 is true" unfolding Between :
  Between (-3 : ℤ) 3 0
#expect_false "Between (-3 : ℤ) 3 4 is false" unfolding Between :
  Between (-3 : ℤ) 3 4
#expect_true "Between (0 : ℚ) 1 (1 / 2) is true" unfolding Between :
  Between (0 : ℚ) 1 (1 / 2)
#expect_false "Between (0 : ℚ) 1 2 is false" unfolding Between :
  Between (0 : ℚ) 1 2
#expect_true "largest (2 : ℕ) 9 = 9" unfolding largest :
  largest (2 : ℕ) 9 = 9
#expect_true "largest (-3 : ℤ) 2 = 2" unfolding largest :
  largest (-3 : ℤ) 2 = 2
#expect_true "largest (7 : ℤ) (-1) = 7" unfolding largest :
  largest (7 : ℤ) (-1) = 7

#level_report
