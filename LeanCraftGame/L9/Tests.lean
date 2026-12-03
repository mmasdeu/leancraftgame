/- Hidden test battery for Level Or and not. -/
import LeanCraftGame.Referee
import LeanCraftGame.L9.Player

open L9

#no_sorry Outside
#no_sorry Inside
#no_sorry NotTiny
#level_start "Or and not"

#expect_true "Outside 10 20 5 is true" unfolding Outside :
  Outside 10 20 5
#expect_true "Outside 10 20 30 is true" unfolding Outside :
  Outside 10 20 30
#expect_false "Outside 10 20 15 is false" unfolding Outside :
  Outside 10 20 15
#expect_false "Outside 10 20 10 is false (the ends are not outside)" unfolding Outside :
  Outside 10 20 10
#expect_false "Outside 10 20 20 is false (the ends are not outside)" unfolding Outside :
  Outside 10 20 20
#expect_true "Inside 10 20 15 is true" unfolding Inside Outside :
  Inside 10 20 15
#expect_true "Inside 10 20 10 is true" unfolding Inside Outside :
  Inside 10 20 10
#expect_false "Inside 10 20 5 is false" unfolding Inside Outside :
  Inside 10 20 5
#expect_false "Inside 10 20 30 is false" unfolding Inside Outside :
  Inside 10 20 30
#expect_true "NotTiny 5 is true" unfolding NotTiny :
  NotTiny 5
#expect_true "NotTiny 2 is true" unfolding NotTiny :
  NotTiny 2
#expect_false "NotTiny 0 is false" unfolding NotTiny :
  NotTiny 0
#expect_false "NotTiny 1 is false" unfolding NotTiny :
  NotTiny 1

#level_report
