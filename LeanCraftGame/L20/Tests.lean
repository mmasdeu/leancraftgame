/- Hidden test battery for Level If … then, and bounded quantifiers. -/
import LeanCraftGame.Referee
import LeanCraftGame.L20.Player

open L20

#no_sorry HasPositiveRoot
#no_sorry EventuallyConstant
#no_sorry PositiveBelow
#no_sorry HasEvenMember
#level_start "If … then, and bounded quantifiers"

-- the worked example
#expect_true "AllBig {10, 12} is true" unfolding AllBig :
  AllBig {10, 12}
#expect_false "AllBig {3, 20} is false" unfolding AllBig :
  AllBig {3, 20}
-- your definitions
#expect_true "HasPositiveRoot (fun n => n % 3) is true" unfolding HasPositiveRoot :
  HasPositiveRoot (fun n => n % 3)
#expect_false "HasPositiveRoot (fun n => n) is false (its only root is 0)" unfolding HasPositiveRoot :
  HasPositiveRoot (fun n => n)
#expect_false "HasPositiveRoot (fun n => n + 1) is false" unfolding HasPositiveRoot :
  HasPositiveRoot (fun n => n + 1)
#expect_true "EventuallyConstant (fun n => if n < 5 then 7 else 0) is true" unfolding EventuallyConstant :
  EventuallyConstant (fun n => if n < 5 then 7 else 0)
#expect_true "EventuallyConstant (fun n => if n < 5 then 0 else 6) is true (the constant is not 0)" unfolding EventuallyConstant :
  EventuallyConstant (fun n => if n < 5 then 0 else 6)
#expect_false "EventuallyConstant (fun n => n) is false" unfolding EventuallyConstant :
  EventuallyConstant (fun n => n)
#expect_false "EventuallyConstant (fun n => n % 2) is false (0, 1, 0, 1, … keeps changing)" unfolding EventuallyConstant :
  EventuallyConstant (fun n => n % 2)
#expect_true "PositiveBelow (fun n => if n < 3 then 1 else 0) 3 is true (index 3 is not below 3)" unfolding PositiveBelow :
  PositiveBelow (fun n => if n < 3 then 1 else 0) 3
#expect_false "PositiveBelow (fun n => if n < 3 then 1 else 0) 4 is false (u 3 = 0)" unfolding PositiveBelow :
  PositiveBelow (fun n => if n < 3 then 1 else 0) 4
#expect_true "PositiveBelow (fun _ => 0) 0 is true (no index is below 0)" unfolding PositiveBelow :
  PositiveBelow (fun _ => 0) 0
#expect_false "PositiveBelow (fun n => n) 5 is false (u 0 = 0)" unfolding PositiveBelow :
  PositiveBelow (fun n => n) 5
#expect_true "HasEvenMember {1, 2, 3} is true" unfolding HasEvenMember :
  HasEvenMember {1, 2, 3}
#expect_false "HasEvenMember {1, 3} is false (no member is even)" unfolding HasEvenMember :
  HasEvenMember {1, 3}
#expect_false "HasEvenMember ∅ is false" unfolding HasEvenMember :
  HasEvenMember ∅

#level_report
