/- Hidden test battery for Level 2: Definitions and parsing. -/
import LeanCraftGame.Referee
import LeanCraftGame.L2.Player

open L2

#no_sorry q1
#no_sorry q2
#no_sorry q3
#no_sorry q4
#no_sorry q5
#no_sorry q6
#no_sorry q7
#no_sorry q8
#no_sorry negSq
#no_sorry sqOf
#no_sorry ratio
#no_sorry tower
#no_sorry diff3
#no_sorry addThenDouble
#no_sorry fSucc
#no_sorry am
#level_start "Definitions and parsing"

#expect_choice "Question 1: `-x ^ 2`" : q1 = false
#expect_choice "Question 2: `f x ^ 2`" : q2 = true
#expect_choice "Question 3: `a / b * c`" : q3 = false
#expect_choice "Question 4: `2 ^ 3 ^ 2`" : q4 = true
#expect_choice "Question 5: `a - b - c`" : q5 = true
#expect_choice "Question 6: `fun x ↦ x + 1 * 2`" : q6 = false
#expect_choice "Question 7: `f n + 1`" : q7 = false
#expect_choice "Question 8: `a + b / 2`" : q8 = false
#expect_true "negSq 3 = 9: (-3)² is positive" unfolding negSq : negSq 3 = 9
#expect_true "negSq (-2) = 4" unfolding negSq : negSq (-2) = 4
#expect_true "sqOf (fun x ↦ x + 1) 2 = 9" unfolding sqOf : sqOf (fun x ↦ x + 1) 2 = 9
#expect_true "ratio 8 2 2 = 2" unfolding ratio : ratio 8 2 2 = 2
#expect_true "ratio 12 2 3 = 2" unfolding ratio : ratio 12 2 3 = 2
#expect_true "tower = 512" unfolding tower : tower = 512
#expect_true "diff3 5 2 1 = 2" unfolding diff3 : diff3 5 2 1 = 2
#expect_true "addThenDouble 3 = 8" unfolding addThenDouble : addThenDouble 3 = 8
#expect_true "addThenDouble 0 = 2" unfolding addThenDouble : addThenDouble 0 = 2
#expect_true "fSucc (fun n ↦ n * n) 2 = 9" unfolding fSucc : fSucc (fun n ↦ n * n) 2 = 9
#expect_true "fSucc (fun n ↦ 2 * n) 0 = 2" unfolding fSucc : fSucc (fun n ↦ 2 * n) 0 = 2
#expect_true "am 2 4 = 3" unfolding am : am 2 4 = 3
#expect_true "am 0 4 = 2" unfolding am : am 0 4 = 2

#level_report
