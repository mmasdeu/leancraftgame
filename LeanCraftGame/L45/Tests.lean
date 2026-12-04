/- Hidden test battery for Level Functions on structures. -/
import LeanCraftGame.Referee
import LeanCraftGame.L45.Player

open L45

#no_sorry Point.add
#no_sorry Point.dist2
#no_sorry Point.moveRight
#no_sorry Run.move
#level_start "Functions on structures"

-- Point.add
#expect_true "add ⟨1, 2⟩ ⟨3, 4⟩ has x = 4" :
  (Point.add ⟨1, 2⟩ ⟨3, 4⟩).x = 4
#expect_true "add ⟨1, 2⟩ ⟨3, 4⟩ has y = 6" :
  (Point.add ⟨1, 2⟩ ⟨3, 4⟩).y = 6
#expect_true "add ⟨5, 0⟩ ⟨0, 9⟩ has x = 5 and y = 9" :
  (Point.add ⟨5, 0⟩ ⟨0, 9⟩).x = 5 ∧ (Point.add ⟨5, 0⟩ ⟨0, 9⟩).y = 9
-- Point.dist2
#expect_true "dist2 ⟨0, 0⟩ ⟨3, 4⟩ = 25" :
  Point.dist2 ⟨0, 0⟩ ⟨3, 4⟩ = 25
#expect_true "dist2 ⟨3, 4⟩ ⟨0, 0⟩ = 25" :
  Point.dist2 ⟨3, 4⟩ ⟨0, 0⟩ = 25
#expect_true "dist2 ⟨1, 1⟩ ⟨4, 5⟩ = 25" :
  Point.dist2 ⟨1, 1⟩ ⟨4, 5⟩ = 25
#expect_true "dist2 ⟨4, 1⟩ ⟨1, 5⟩ = 25" :
  Point.dist2 ⟨4, 1⟩ ⟨1, 5⟩ = 25
#expect_true "dist2 ⟨2, 2⟩ ⟨2, 2⟩ = 0" :
  Point.dist2 ⟨2, 2⟩ ⟨2, 2⟩ = 0
#expect_true "dist2 ⟨7, 2⟩ ⟨2, 7⟩ = 50" :
  Point.dist2 ⟨7, 2⟩ ⟨2, 7⟩ = 50
#expect_false "dist2 ⟨1, 1⟩ ⟨4, 5⟩ = 0" :
  Point.dist2 ⟨1, 1⟩ ⟨4, 5⟩ = 0
-- Point.moveRight
#expect_true "moveRight ⟨3, 4⟩ 2 has x = 5" :
  (Point.moveRight ⟨3, 4⟩ 2).x = 5
#expect_true "moveRight ⟨3, 4⟩ 2 has y = 4" :
  (Point.moveRight ⟨3, 4⟩ 2).y = 4
#expect_true "moveRight ⟨0, 7⟩ 0 is ⟨0, 7⟩" :
  (Point.moveRight ⟨0, 7⟩ 0).x = 0 ∧ (Point.moveRight ⟨0, 7⟩ 0).y = 7
-- Run.move
#expect_true "Run.mk ⟨2, 3⟩ 7 has steps 7 and y 3" :
  (Run.mk ⟨2, 3⟩ 7).steps = 7 ∧ (Run.mk ⟨2, 3⟩ 7).y = 3
#expect_true "move by 4 gives x = 6" :
  (Run.move (Run.mk ⟨2, 3⟩ 7) 4).x = 6
#expect_true "move by 4 keeps y = 3" :
  (Run.move (Run.mk ⟨2, 3⟩ 7) 4).y = 3
#expect_true "move by 4 gives steps = 11" :
  (Run.move (Run.mk ⟨2, 3⟩ 7) 4).steps = 11
#expect_false "move by 4 gives steps = 4" :
  (Run.move (Run.mk ⟨2, 3⟩ 7) 4).steps = 4
#expect_true "move by 0 changes nothing" :
  (Run.move (Run.mk ⟨2, 3⟩ 7) 0).x = 2 ∧ (Run.move (Run.mk ⟨2, 3⟩ 7) 0).y = 3 ∧ (Run.move (Run.mk ⟨2, 3⟩ 7) 0).steps = 7

#level_report
