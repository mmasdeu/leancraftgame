/- Hidden test battery: Types versus sets. -/
import LeanCraftGame.Referee
import LeanCraftGame.L19.Player

open L19

#no_sorry InjOnSub
#no_sorry PosSet
#no_sorry PosType
#no_sorry q1
#no_sorry q2
#no_sorry q3
#no_sorry q4
#level_start "Types versus sets"

#expect_true "n % 3 is injective on {0, 1, 2}" unfolding InjOnSub Function.Injective :
  InjOnSub (fun n => n % 3) {0, 1, 2}
#expect_true "n % 3 is injective on {1, 5, 9}" unfolding InjOnSub Function.Injective :
  InjOnSub (fun n => n % 3) {1, 5, 9}
#expect_false "n % 3 is not injective on {0, 3}" unfolding InjOnSub Function.Injective :
  InjOnSub (fun n => n % 3) {0, 3}
#expect_false "a constant is not injective on {1, 2}" unfolding InjOnSub Function.Injective :
  InjOnSub (fun _ => 0) {1, 2}
#expect_true "a constant is injective on {7}" unfolding InjOnSub Function.Injective :
  InjOnSub (fun _ => 0) {7}
#expect_true "(3 : ℕ+) - 5 = 1" : (3 : ℕ+) - 5 = 1
#expect_false "(2 : ℝ≥0) - 3 + 3 = 2" : (2 : NNReal) - 3 + 3 = 2
#expect_true "2 ∈ PosSet" unfolding PosSet : (2 : ℝ) ∈ PosSet
#expect_false "0 ∉ PosSet" unfolding PosSet : (0 : ℝ) ∈ PosSet
#expect_true "every element of PosType is positive" unfolding PosSet : ∀ x : PosType, 0 < (x : ℝ)
#expect_true "1 / 2 has a place in PosType" unfolding PosSet : ∃ x : PosType, (x : ℝ) = 1 / 2
#expect_choice "Question 1: what `x` is in `f x`, for `f : s → ℝ`" : q1 = 1
#expect_choice "Question 2: the value of a sum in `Fin 5`?" : q2 = false
#expect_choice "Question 3: what `((3 : ℝ≥0) : ℝ) - 5` is" : q3 = 2
#expect_choice "Question 4: which statement holds for every `i : Fin 3`" : q4 = 1

#level_report
