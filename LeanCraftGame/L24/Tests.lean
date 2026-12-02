/- Hidden test battery for the level "Finset against Set". -/
import LeanCraftGame.Referee
import LeanCraftGame.L24.Player

open L24

#no_sorry divs
#no_sorry five_primes
#no_sorry q1
#no_sorry q2
#no_sorry q3
#level_start "Finset against Set"

#expect_true "Icc 5 3 has no elements" : (Finset.Icc 5 3).card = 0
#expect_false "even numbers below 7" : ((Finset.range 7).filter (fun n => n % 2 = 0)).card = 3
#expect_false "4 ∈ Finset.range 4" : 4 ∈ Finset.range 4
#expect_true "divs 12 is {1, 2, 3, 4, 6, 12}" unfolding divs : divs 12 = {1, 2, 3, 4, 6, 12}
#expect_true "9 is one of the divisors of 9" unfolding divs : 9 ∈ divs 9
#expect_false "0 is one of the divisors of 9" unfolding divs : 0 ∈ divs 9
#expect_true "7 has exactly two divisors" unfolding divs : (divs 7).card = 2
#expect_true "1 has exactly one divisor" unfolding divs : (divs 1).card = 1
#expect_equiv "five_primes counts the primes p ≤ 11" :
  five_primes ↔ ((Finset.range 12).filter Nat.Prime).card = 5
#expect_choice "Question 1: the ncard of the set of primes" : q1 = true
#expect_choice "Question 2: the image of n ↦ n / 2" : q2 = 1
#expect_choice "Question 3: filtering with ∃ m, m * m = n" : q3 = 2

#level_report
