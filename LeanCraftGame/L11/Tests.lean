/- Hidden test battery: ∃, ∃! and connectives. -/
import LeanCraftGame.Referee
import LeanCraftGame.L11.Player

#no_sorry L11.TakesBothSigns
#no_sorry L11.HasZeroIn
#no_sorry L11.HasUniqueZero
#no_sorry L11.q1
#no_sorry L11.q2
#no_sorry L11.q3
#no_sorry L11.q4
#no_sorry L11.q5
#level_start "∃, ∃! and connectives"

#expect_true "x ↦ x takes both signs" unfolding L11.TakesBothSigns :
  L11.TakesBothSigns (fun x => x)
#expect_false "x ↦ x² + 1 takes both signs" unfolding L11.TakesBothSigns :
  L11.TakesBothSigns (fun x => x ^ 2 + 1)
#expect_false "x ↦ -1 takes both signs" unfolding L11.TakesBothSigns :
  L11.TakesBothSigns (fun _ => -1)

#expect_true "x ↦ x - 1 has a zero in [0, 2]" unfolding L11.HasZeroIn :
  L11.HasZeroIn (fun x => x - 1) 0 2
#expect_true "x ↦ x - 2 has a zero in [0, 2]" unfolding L11.HasZeroIn :
  L11.HasZeroIn (fun x => x - 2) 0 2
#expect_false "x ↦ x + 10 has a zero in [0, 1]" unfolding L11.HasZeroIn :
  L11.HasZeroIn (fun x => x + 10) 0 1
#expect_false "x ↦ x - 3 has a zero in [0, 2]" unfolding L11.HasZeroIn :
  L11.HasZeroIn (fun x => x - 3) 0 2

#expect_true "x ↦ x - 1 has exactly one zero" unfolding L11.HasUniqueZero ExistsUnique :
  L11.HasUniqueZero (fun x => x - 1)
#expect_true "x ↦ x² has exactly one zero" unfolding L11.HasUniqueZero ExistsUnique :
  L11.HasUniqueZero (fun x => x ^ 2)
#expect_false "the zero function has exactly one zero" unfolding L11.HasUniqueZero ExistsUnique :
  L11.HasUniqueZero (fun _ => 0)
#expect_false "the constant function 1 has exactly one zero" unfolding L11.HasUniqueZero ExistsUnique :
  L11.HasUniqueZero (fun _ => 1)

#expect_true "∃ x, x > 5 → x² + 1 = 0" :
  ∃ x : ℝ, x > 5 → x ^ 2 + 1 = 0

#expect_choice "Question 1: a zero in [0, 1]" : L11.q1 = false
#expect_choice "Question 2: zeros at two different points" : L11.q2 = false
#expect_choice "Question 3: no zero, and f 0 > 0" : L11.q3 = false
#expect_choice "Question 4: two zeros give a zero" : L11.q4 = true
#expect_choice "Question 5: exactly one zero in [0, 1]" : L11.q5 = true

#level_report
