/- Hidden test battery: ¬ and the order of quantifiers. -/
import LeanCraftGame.Referee
import LeanCraftGame.L12.Player

#no_sorry L12.ConvPointwise
#no_sorry L12.ConvUniform
#no_sorry L12.q1
#no_sorry L12.q2
#no_sorry L12.q3
#no_sorry L12.q4
#no_sorry L12.q5
#no_sorry L12.q6
#level_start "¬ and the order of quantifiers"

#expect_true "the travelling bump converges pointwise to 0" unfolding L12.ConvPointwise :
  L12.ConvPointwise (fun n k => if k = n then 1 else 0) (fun _ => 0)
#expect_false "the travelling bump converges uniformly to 0" unfolding L12.ConvUniform :
  L12.ConvUniform (fun n k => if k = n then 1 else 0) (fun _ => 0)
#expect_true "F n k = (1 if n < 3, else 0) converges uniformly to 0" unfolding L12.ConvUniform :
  L12.ConvUniform (fun n _ => if n < 3 then 1 else 0) (fun _ => 0)
#expect_true "F n k = (1 if n < 3, else 0) converges pointwise to 0" unfolding L12.ConvPointwise :
  L12.ConvPointwise (fun n _ => if n < 3 then 1 else 0) (fun _ => 0)
#expect_true "F n k = (1 if n < k, else 0) converges pointwise to 0" unfolding L12.ConvPointwise :
  L12.ConvPointwise (fun n k => if n < k then 1 else 0) (fun _ => 0)
#expect_false "F n k = (1 if n < k, else 0) converges uniformly to 0" unfolding L12.ConvUniform :
  L12.ConvUniform (fun n k => if n < k then 1 else 0) (fun _ => 0)
#expect_false "F n k = (0 if n is even, else 1) converges pointwise to 0" unfolding L12.ConvPointwise :
  L12.ConvPointwise (fun n _ => if n % 2 = 0 then 0 else 1) (fun _ => 0)
#expect_false "the constant functions 1 converge pointwise to 0" unfolding L12.ConvPointwise :
  L12.ConvPointwise (fun _ _ => 1) (fun _ => 0)
#expect_false "the constant functions 1 converge uniformly to 0" unfolding L12.ConvUniform :
  L12.ConvUniform (fun _ _ => 1) (fun _ => 0)
#expect_false "F n k = (0 if n is even, else 1) converges uniformly to 0" unfolding L12.ConvUniform :
  L12.ConvUniform (fun n _ => if n % 2 = 0 then 0 else 1) (fun _ => 0)
#expect_true "F n k = -1 for n < 3, else 0, converges uniformly to 0" unfolding L12.ConvUniform :
  L12.ConvUniform (fun n _ => if n < 3 then -1 else 0) (fun _ => 0)
#expect_false "F n k = -1 converges uniformly to 0" unfolding L12.ConvUniform :
  L12.ConvUniform (fun _ _ => -1) (fun _ => 0)
#expect_false "F n k = -1 converges pointwise to 0" unfolding L12.ConvPointwise :
  L12.ConvPointwise (fun _ _ => -1) (fun _ => 0)

#expect_choice "Question 1: ¬ (f is non-decreasing)" : L12.q1 = 2
#expect_choice "Question 2: ¬ (u converges to 0)" : L12.q2 = 0
#expect_choice "Question 3: ¬ (f has a zero in [0, ∞))" : L12.q3 = 3
#expect_choice "Question 4: which formula is uniform continuity" : L12.q4 = 1
#expect_choice "Question 5: Sam's ∃ δ before ∀ ε" : L12.q5 = 2
#expect_choice "Question 6: ¬ (s ≤ t) for sets" : L12.q6 = false

#level_report
