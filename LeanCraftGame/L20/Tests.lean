/- Hidden test battery: Divisibility, primes, dot notation. -/
import LeanCraftGame.Referee
import LeanCraftGame.L20.Player

open L20

#no_sorry TwinPrime
#no_sorry PrimitiveTriple
#no_sorry lcm'
#no_sorry q1
#no_sorry q2
#no_sorry q3
#level_start "Divisibility, primes, dot notation"

#expect_true "11 and 13 are twin primes" unfolding TwinPrime : TwinPrime 11
#expect_false "7 and 9 are not twin primes" unfolding TwinPrime : TwinPrime 7
#expect_false "2 and 4 are not twin primes" unfolding TwinPrime : TwinPrime 2
#expect_true "(3, 4, 5) is a primitive triple" unfolding PrimitiveTriple : PrimitiveTriple 3 4 5
#expect_true "(5, 12, 13) is a primitive triple" unfolding PrimitiveTriple : PrimitiveTriple 5 12 13
#expect_false "(6, 8, 10) is not primitive" unfolding PrimitiveTriple : PrimitiveTriple 6 8 10
#expect_false "(1, 1, 1) is not a triple" unfolding PrimitiveTriple : PrimitiveTriple 1 1 1
#expect_false "0 and 0 are not coprime" : Nat.Coprime 0 0
#expect_true "lcm' 4 6 = 12" unfolding lcm' : lcm' 4 6 = 12
#expect_true "lcm' 3 5 = 15" unfolding lcm' : lcm' 3 5 = 15
#expect_true "lcm' 0 0 = 0" unfolding lcm' : lcm' 0 0 = 0
#expect_choice "Question 1: the border values" : q1 = 2
#expect_choice "Question 2: dot notation on a proof, and an equivalence" : q2 = 1
#expect_choice "Question 3: is `-3` prime in ℤ?" : q3 = true

#level_report
