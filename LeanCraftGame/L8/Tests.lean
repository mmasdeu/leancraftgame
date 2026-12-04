/- Hidden test battery for Level And, or, not. -/
import LeanCraftGame.Referee
import LeanCraftGame.L8.Player

open L8

#no_sorry CommonDivisor
#no_sorry Outside
#no_sorry NotTiny
#no_sorry ExactlyOneEven
#level_start "And, or, not"

-- the worked example
#expect_true "InRange 10 20 15 is true" unfolding InRange :
  InRange 10 20 15
#expect_false "InRange 10 20 9 is false" unfolding InRange :
  InRange 10 20 9
-- your predicates
#expect_true "CommonDivisor 12 18 6 is true" unfolding CommonDivisor :
  CommonDivisor 12 18 6
#expect_true "CommonDivisor 12 18 1 is true" unfolding CommonDivisor :
  CommonDivisor 12 18 1
#expect_false "CommonDivisor 12 18 4 is false" unfolding CommonDivisor :
  CommonDivisor 12 18 4
#expect_false "CommonDivisor 12 18 9 is false" unfolding CommonDivisor :
  CommonDivisor 12 18 9
#expect_true "Outside 10 20 5 is true" unfolding Outside InRange :
  Outside 10 20 5
#expect_true "Outside 10 20 30 is true" unfolding Outside InRange :
  Outside 10 20 30
#expect_false "Outside 10 20 15 is false" unfolding Outside InRange :
  Outside 10 20 15
#expect_false "Outside 10 20 10 is false (the ends are not outside)" unfolding Outside InRange :
  Outside 10 20 10
#expect_false "Outside 10 20 20 is false (the ends are not outside)" unfolding Outside InRange :
  Outside 10 20 20
#expect_true "NotTiny 5 is true" unfolding NotTiny :
  NotTiny 5
#expect_false "NotTiny 0 is false" unfolding NotTiny :
  NotTiny 0
#expect_false "NotTiny 1 is false" unfolding NotTiny :
  NotTiny 1
#expect_true "ExactlyOneEven 2 3 5 is true" unfolding ExactlyOneEven :
  ExactlyOneEven 2 3 5
#expect_true "ExactlyOneEven 3 5 4 is true" unfolding ExactlyOneEven :
  ExactlyOneEven 3 5 4
#expect_true "ExactlyOneEven 3 6 5 is true" unfolding ExactlyOneEven :
  ExactlyOneEven 3 6 5
#expect_false "ExactlyOneEven 2 4 5 is false (two even)" unfolding ExactlyOneEven :
  ExactlyOneEven 2 4 5
#expect_false "ExactlyOneEven 2 4 6 is false (all even)" unfolding ExactlyOneEven :
  ExactlyOneEven 2 4 6
#expect_false "ExactlyOneEven 1 3 5 is false (none even)" unfolding ExactlyOneEven :
  ExactlyOneEven 1 3 5

#level_report
