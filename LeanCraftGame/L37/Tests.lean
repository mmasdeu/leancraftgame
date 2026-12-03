/- Hidden test battery for Level Challenge: finite sums. -/
import LeanCraftGame.Referee
import LeanCraftGame.L37.Player

open L37

#no_sorry telescope
#no_sorry sumOfSucc
#no_sorry altSum
#no_sorry totalChange
#no_sorry floorSum
#level_start "Challenge: finite sums"

#expect_true "telescope 0 = 0 (the empty sum)" unfolding telescope :
  telescope 0 = 0
#expect_true "telescope 1 = 1/2" unfolding telescope :
  telescope 1 = 1 / 2
#expect_true "telescope 2 = 2/3" unfolding telescope :
  telescope 2 = 2 / 3
#expect_true "telescope 9 = 9/10" unfolding telescope :
  telescope 9 = 9 / 10
#expect_true "sumOfSucc 0 = 0 (the empty sum)" unfolding sumOfSucc :
  sumOfSucc 0 = 0
#expect_true "sumOfSucc 1 = 1" unfolding sumOfSucc :
  sumOfSucc 1 = 1
#expect_true "sumOfSucc 4 = 10" unfolding sumOfSucc :
  sumOfSucc 4 = 10
#expect_true "altSum 0 = 0 (the empty sum)" unfolding altSum :
  altSum 0 = 0
#expect_true "altSum 1 = 0" unfolding altSum :
  altSum 1 = 0
#expect_true "altSum 3 = 1 (0 - 1 + 2)" unfolding altSum :
  altSum 3 = 1
#expect_true "altSum 4 = -2" unfolding altSum :
  altSum 4 = -2
#expect_true "altSum 7 = 3" unfolding altSum :
  altSum 7 = 3
#expect_true "totalChange (fun i => i % 3) 6 = 8" unfolding totalChange :
  totalChange (fun i => i % 3) 6 = 8
#expect_true "totalChange (fun i => i) 5 = 5 (going up)" unfolding totalChange :
  totalChange (fun i => i) 5 = 5
#expect_true "totalChange (fun i => 10 - i) 4 = 4 (going down)" unfolding totalChange :
  totalChange (fun i => 10 - i) 4 = 4
#expect_true "totalChange (fun _ => 7) 9 = 0 (constant)" unfolding totalChange :
  totalChange (fun _ => 7) 9 = 0
#expect_true "totalChange (fun i => i % 3) 0 = 0 (no steps)" unfolding totalChange :
  totalChange (fun i => i % 3) 0 = 0
#expect_true "floorSum 0 = 0" unfolding floorSum :
  floorSum 0 = 0
#expect_true "floorSum 1 = 1" unfolding floorSum :
  floorSum 1 = 1
#expect_true "floorSum 4 = 8" unfolding floorSum :
  floorSum 4 = 8
#expect_true "floorSum 6 = 14 (6 + 3 + 2 + 1 + 1 + 1)" unfolding floorSum :
  floorSum 6 = 14

#level_report
