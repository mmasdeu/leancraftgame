/- Hidden test battery for Level 3: Numbers, types and casts. -/
import LeanCraftGame.Referee
import LeanCraftGame.L3.Player

open L3

-- a `halfDown` written with `⌊(n : ℝ) / 2⌋₊` is right: let the referee compute such floors
attribute [simp] Nat.floor_div_ofNat Nat.floor_div_eq_div

#no_sorry q1
#no_sorry q2
#no_sorry q3
#no_sorry q4
#no_sorry q5
#no_sorry q6
#no_sorry q7
#no_sorry mean
#no_sorry halfDown
#no_sorry badN
#level_start "Numbers, types and casts"

#expect_choice "Question 1: `(-7 : ℤ) / 2`" : q1 = 2
#expect_choice "Question 2: `(-7 : ℤ) % 2`" : q2 = 1
#expect_choice "Question 3: `(2 : ℕ) - 5`" : q3 = 0
#expect_choice "Question 4: `(3 : Fin 4) + 1`" : q4 = 3
#expect_choice "Question 5: `(4 : ℝ) ^ (1 / 2)`" : q5 = 2
#expect_choice "Question 6: `((7 : ℕ) / 2 : ℝ)`" : q6 = 0
#expect_choice "Question 7: which expression is `(n : ℝ) - 1`" : q7 = 1
#expect_true "mean 7 2 = 7/2: no rounding" unfolding mean : mean 7 2 = 7 / 2
#expect_true "mean 1 3 = 1/3" unfolding mean : mean 1 3 = 1 / 3
#expect_true "mean 6 3 = 2" unfolding mean : mean 6 3 = 2
#expect_true "halfDown 7 = 3: seven objects make three pairs" unfolding halfDown : halfDown 7 = 3
#expect_true "halfDown 8 = 4" unfolding halfDown : halfDown 8 = 4
#expect_true "halfDown 1 = 0" unfolding halfDown : halfDown 1 = 0
#expect_true "((badN - 1 : ℕ) : ℝ) ≠ (badN : ℝ) - 1" unfolding badN :
  ((badN - 1 : ℕ) : ℝ) ≠ (badN : ℝ) - 1

#level_report
