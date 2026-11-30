/- Hidden test battery: Reading Mathlib signatures. -/
import LeanCraftGame.Referee
import LeanCraftGame.L5.Player

open L5

#no_sorry q1
#no_sorry q2
#no_sorry q3
#no_sorry q4
#no_sorry q5
#no_sorry q6
#no_sorry q7
#level_start "Reading Mathlib signatures"

#expect_choice "Question 1: the arguments you write for `mul_le_mul`" : q1 = 0
#expect_choice "Question 2: applying `pow_le_pow_left₀`" : q2 = 1
#expect_choice "Question 3: `le_div_iff₀` for natural numbers" : q3 = false
#expect_choice "Question 4: the argument of `tendsto_nhds_unique` that rules out ⊥" : q4 = 1
#expect_choice "Question 5: using `Finset.card_image_of_injective`" : q5 = 2
#expect_choice "Question 6: a strict implicit argument" : q6 = 0
#expect_choice "Question 7: what `le_div_iff₀ hc` fixes" : q7 = 2

#level_report
