/- Hidden test battery for Level Filters, counting and closed forms. -/
import LeanCraftGame.Referee
import LeanCraftGame.L35.Player

open L35

#no_sorry numDivisors
#no_sorry cubeFormula
#no_sorry meanSquare
#no_sorry altSum
#level_start "Filters, counting and closed forms"

-- the worked examples
#expect_true "sumOdds 6 = 9 (the worked example)" unfolding sumOdds :
  sumOdds 6 = 9
#expect_true "triFormula agrees with the sum 0 + … + n below 10 (the worked example)" unfolding triFormula :
  ∀ n < 10, triFormula n = ∑ i ∈ Finset.range (n + 1), i
-- your definitions
#expect_true "numDivisors 12 = 6" unfolding numDivisors :
  numDivisors 12 = 6
#expect_true "numDivisors 13 = 2 (a prime has two divisors)" unfolding numDivisors :
  numDivisors 13 = 2
#expect_true "numDivisors 1 = 1" unfolding numDivisors :
  numDivisors 1 = 1
#expect_true "numDivisors 0 = 0 (0 has no positive divisor)" unfolding numDivisors :
  numDivisors 0 = 0
#expect_true "cubeFormula 0 = 0" unfolding cubeFormula :
  cubeFormula 0 = 0
#expect_true "cubeFormula 2 = 9 (the square of 1 + 2)" unfolding cubeFormula :
  cubeFormula 2 = 9
#expect_true "cubeFormula 4 = 100" unfolding cubeFormula :
  cubeFormula 4 = 100
#expect_true "cubeFormula agrees with 1³ + … + n³ for every n < 8" unfolding cubeFormula :
  ∀ n < 8, cubeFormula n = ∑ i ∈ Finset.Icc 1 n, i ^ 3
#expect_true "meanSquare 0 = 0 (division by zero gives 0)" unfolding meanSquare :
  meanSquare 0 = 0
#expect_true "meanSquare 1 = 0" unfolding meanSquare :
  meanSquare 1 = 0
#expect_true "meanSquare 4 = 7/2 (the mean of 0, 1, 4, 9)" unfolding meanSquare :
  meanSquare 4 = 7 / 2
#expect_true "meanSquare 3 = 5/3 (not a whole number)" unfolding meanSquare :
  meanSquare 3 = 5 / 3
#expect_false "meanSquare 3 = 2 (5/3 is not rounded)" unfolding meanSquare :
  meanSquare 3 = 2
#expect_true "altSum 0 = 0 (the empty sum)" unfolding altSum :
  altSum 0 = 0
#expect_true "altSum 1 = 0" unfolding altSum :
  altSum 1 = 0
#expect_true "altSum 3 = 1 (0 - 1 + 2)" unfolding altSum :
  altSum 3 = 1
#expect_true "altSum 4 = -2" unfolding altSum :
  altSum 4 = -2
#expect_false "altSum 3 = -1 (the sign of the odd terms)" unfolding altSum :
  altSum 3 = -1
#expect_true "altSum 7 = 3" unfolding altSum :
  altSum 7 = 3

#level_report
