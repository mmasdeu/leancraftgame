/- Hidden test battery for Level 4: Reading error messages. -/
import LeanCraftGame.Referee
import LeanCraftGame.L4.Player

open L4

#no_sorry q1
#no_sorry q2
#no_sorry q3
#no_sorry q4
#no_sorry q5
#no_sorry q6
#no_sorry recip
#no_sorry fib
#level_start "Reading error messages"

#expect_choice "Question 1: snippet A, the type mismatch" : q1 = 2
#expect_choice "Question 2: snippet B, the unknown constant" : q2 = 2
#expect_choice "Question 3: snippet C, function expected" : q3 = 1
#expect_choice "Question 4: snippet D, the placeholder" : q4 = 3
#expect_choice "Question 5: snippet E, what `hε` assumes" : q5 = 2
#expect_choice "Question 6: snippet F, ℕ against ℝ" : q6 = false
#expect_true "recip 4 = 1/4" unfolding recip : recip 4 = 1 / 4
#expect_true "recip 1 = 1" unfolding recip : recip 1 = 1
#expect_true "fib 1 = 1" unfolding fib : fib 1 = 1
#expect_true "fib 2 = 1" unfolding fib : fib 2 = 1
#expect_true "fib 7 = 13" unfolding fib : fib 7 = 13

#level_report
