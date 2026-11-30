/- Hidden test battery: ¬ and the order of quantifiers. -/
import LeanCraftGame.Referee
import LeanCraftGame.L12.Player

#no_sorry L12.SettlesPointwise
#no_sorry L12.SettlesUniformly
#no_sorry L12.q1
#no_sorry L12.q2
#no_sorry L12.q3
#no_sorry L12.q4
#no_sorry L12.q5
#no_sorry L12.q6
#level_start "¬ and the order of quantifiers"

#expect_true "the travelling bump settles pointwise on 0" unfolding L12.SettlesPointwise :
  L12.SettlesPointwise (fun n k => if k = n then 1 else 0) (fun _ => 0)
#expect_false "the travelling bump settles uniformly on 0" unfolding L12.SettlesUniformly :
  L12.SettlesUniformly (fun n k => if k = n then 1 else 0) (fun _ => 0)
#expect_true "F n k = (1 if n < 3, else 0) settles uniformly on 0" unfolding L12.SettlesUniformly :
  L12.SettlesUniformly (fun n _ => if n < 3 then 1 else 0) (fun _ => 0)
#expect_true "F n k = (1 if n < 3, else 0) settles pointwise on 0" unfolding L12.SettlesPointwise :
  L12.SettlesPointwise (fun n _ => if n < 3 then 1 else 0) (fun _ => 0)
#expect_true "F n k = (1 if n < k, else 0) settles pointwise on 0" unfolding L12.SettlesPointwise :
  L12.SettlesPointwise (fun n k => if n < k then 1 else 0) (fun _ => 0)
#expect_false "F n k = (1 if n < k, else 0) settles uniformly on 0" unfolding L12.SettlesUniformly :
  L12.SettlesUniformly (fun n k => if n < k then 1 else 0) (fun _ => 0)
#expect_false "F n k = (0 if n is even, else 1) settles pointwise on 0" unfolding L12.SettlesPointwise :
  L12.SettlesPointwise (fun n _ => if n % 2 = 0 then 0 else 1) (fun _ => 0)
#expect_false "F n k = (0 if n is even, else 1) settles uniformly on 0" unfolding L12.SettlesUniformly :
  L12.SettlesUniformly (fun n _ => if n % 2 = 0 then 0 else 1) (fun _ => 0)
#expect_false "the constant functions 1 settle pointwise on 0" unfolding L12.SettlesPointwise :
  L12.SettlesPointwise (fun _ _ => 1) (fun _ => 0)
#expect_false "the constant functions 0 settle uniformly on 1" unfolding L12.SettlesUniformly :
  L12.SettlesUniformly (fun _ _ => 0) (fun _ => 1)
#expect_true "F n k = k settles uniformly on g k = k" unfolding L12.SettlesUniformly :
  L12.SettlesUniformly (fun _ k => k) (fun k => k)

#expect_choice "Question 1: ¬ (f is non-decreasing)" : L12.q1 = 2
#expect_choice "Question 2: ¬ (u converges to 0)" : L12.q2 = 0
#expect_choice "Question 3: ¬ (f has a zero in [0, ∞))" : L12.q3 = 3
#expect_choice "Question 4: which formula is uniform continuity" : L12.q4 = 1
#expect_choice "Question 5: Sam's ∃ δ before ∀ ε" : L12.q5 = 2
#expect_choice "Question 6: ¬ (s ≤ t) for sets" : L12.q6 = false

#level_report
