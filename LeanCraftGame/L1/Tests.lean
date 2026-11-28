/- Hidden test battery for Level 1: Reading a Lean file. -/
import LeanCraftGame.Referee
import LeanCraftGame.L1.Player

open L1

#no_sorry q1
#no_sorry q2
#no_sorry q3
#no_sorry q4
#no_sorry q5
#level_start "Reading a Lean file"

#expect_choice "Question 1: the line that defines something" : q1 = 1
#expect_choice "Question 2: what `#check am 2 4` prints" : q2 = 0
#expect_choice "Question 3: which theorems are proved" : q3 = 1
#expect_choice "Question 4: the arguments of `two_pos'`" : q4 = false
#expect_choice "Question 5: can a later line use the `example` by name?" : q5 = false

#level_report
