/- Hidden test battery for Level Continuity, Cauchy sequences, subsequences. -/
import LeanCraftGame.Referee
import LeanCraftGame.L40.Player

open L40

#no_sorry IsDeltaFor
#no_sorry ContAt
#no_sorry IsCauchy
#no_sorry IsSubseqLimit
#level_start "Continuity, Cauchy, subsequences"

-- the worked example
#expect_true "the constant sequence 3 converges to 3" unfolding ConvergesTo :
  ConvergesTo (fun _ => 3) 3
-- the inner part of continuity: concrete numbers
#expect_true "δ = 1/2 is good for ε = 1 for 2x at 0" unfolding IsDeltaFor :
  IsDeltaFor (fun x => 2 * x) 0 1 (1 / 2)
#expect_false "δ = 1 is too big for ε = 1 for 2x at 0" unfolding IsDeltaFor :
  IsDeltaFor (fun x => 2 * x) 0 1 1
#expect_false "δ = 0 is never good, even for a constant function" unfolding IsDeltaFor :
  IsDeltaFor (fun _ => 5) 0 1 0
#expect_false "a jump of exactly ε is not within ε" unfolding IsDeltaFor :
  IsDeltaFor (fun x => if x ≤ 0 then 0 else 1) 0 1 1
#expect_true "x is measured from a: δ = 1 is good for ε = 1 for x at 3" unfolding IsDeltaFor :
  IsDeltaFor (fun x => x) 3 1 1
#expect_true "f x is compared with f a: δ = 1 is good for ε = 1 for x + 1 at 2" unfolding IsDeltaFor :
  IsDeltaFor (fun x => x + 1) 2 1 1
-- continuity
#expect_true "a constant function is continuous" unfolding ContAt IsDeltaFor :
  ContAt (fun _ => 5) 3
#expect_true "x is continuous at 3" unfolding ContAt IsDeltaFor :
  ContAt (fun x => x) 3
#expect_true "a step function is continuous away from its jump" unfolding ContAt IsDeltaFor :
  ContAt (fun x => if x ≤ 0 then 0 else 1) 1
-- Cauchy
#expect_true "the constant sequence 3 is Cauchy" unfolding IsCauchy :
  IsCauchy (fun _ => 3)
#expect_true "1, 0, 0, 0, … is Cauchy: the first terms never matter" unfolding IsCauchy :
  IsCauchy (fun n => if n = 0 then 1 else 0)
#expect_false "0, 1, 2, 3, … is not Cauchy" unfolding IsCauchy :
  IsCauchy (fun n => (n : ℝ))
-- subsequences
#expect_true "the even terms of 0, 1, 0, 1, … converge to 0" unfolding IsSubseqLimit ConvergesTo :
  IsSubseqLimit (fun n => if n % 2 = 0 then 0 else 1) (fun n => 2 * n) 0
#expect_false "φ n = 0 is not a subsequence: it is not strictly increasing" unfolding IsSubseqLimit ConvergesTo :
  IsSubseqLimit (fun n => if n % 2 = 0 then 0 else 1) (fun _ => 0) 0
#expect_false "φ n = n / 2 repeats terms: it is not strictly increasing" unfolding IsSubseqLimit ConvergesTo :
  IsSubseqLimit (fun _ => 3) (fun n => n / 2) 3

#level_report
