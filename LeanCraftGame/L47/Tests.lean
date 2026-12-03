/- Hidden test battery for Level Challenge: structures. -/
import LeanCraftGame.Referee
import LeanCraftGame.L47.Player

open L47

#no_sorry lucas
#no_sorry FibPair.advance
#no_sorry FibPair.iter
#no_sorry Run.advanceBy
#level_start "Challenge: structures"

-- the structure and the defaults
#expect_true "FibPair.mk 4 9 has cur 4 and nxt 9" :
  (FibPair.mk 4 9).cur = 4 ∧ (FibPair.mk 4 9).nxt = 9
#expect_true "the default cur is 0" :
  ({} : FibPair).cur = 0
#expect_true "the default nxt is 1" :
  ({} : FibPair).nxt = 1
#expect_true "lucas is ⟨2, 1⟩" :
  lucas.cur = 2 ∧ lucas.nxt = 1
-- advance
#expect_true "advance ⟨0, 1⟩ is ⟨1, 1⟩" :
  (FibPair.advance ⟨0, 1⟩).cur = 1 ∧ (FibPair.advance ⟨0, 1⟩).nxt = 1
#expect_true "advance ⟨1, 2⟩ is ⟨2, 3⟩" :
  (FibPair.advance ⟨1, 2⟩).cur = 2 ∧ (FibPair.advance ⟨1, 2⟩).nxt = 3
#expect_true "advance ⟨5, 8⟩ is ⟨8, 13⟩" :
  (FibPair.advance ⟨5, 8⟩).cur = 8 ∧ (FibPair.advance ⟨5, 8⟩).nxt = 13
#expect_true "advance ⟨4, 0⟩ is ⟨0, 4⟩" :
  (FibPair.advance ⟨4, 0⟩).cur = 0 ∧ (FibPair.advance ⟨4, 0⟩).nxt = 4
-- iter
#expect_true "iter ⟨4, 9⟩ 0 is ⟨4, 9⟩" :
  (FibPair.iter ⟨4, 9⟩ 0).cur = 4 ∧ (FibPair.iter ⟨4, 9⟩ 0).nxt = 9
#expect_true "iter ⟨1, 2⟩ 1 is ⟨2, 3⟩" :
  (FibPair.iter ⟨1, 2⟩ 1).cur = 2 ∧ (FibPair.iter ⟨1, 2⟩ 1).nxt = 3
#expect_true "iter ⟨0, 1⟩ 2 is ⟨1, 2⟩" :
  (FibPair.iter ⟨0, 1⟩ 2).cur = 1 ∧ (FibPair.iter ⟨0, 1⟩ 2).nxt = 2
#expect_true "iter ⟨0, 1⟩ 10 is ⟨55, 89⟩" :
  (FibPair.iter ⟨0, 1⟩ 10).cur = 55 ∧ (FibPair.iter ⟨0, 1⟩ 10).nxt = 89
#expect_true "iter lucas 5 is ⟨11, 18⟩" :
  (FibPair.iter lucas 5).cur = 11 ∧ (FibPair.iter lucas 5).nxt = 18
-- Run: the parent comes first
#expect_true "Run.mk ⟨2, 3⟩ 7 has steps 7 and nxt 3" :
  (Run.mk ⟨2, 3⟩ 7).steps = 7 ∧ (Run.mk ⟨2, 3⟩ 7).nxt = 3
-- Run.advanceBy
#expect_true "advanceBy 0 steps changes nothing" :
  (Run.advanceBy (Run.mk ⟨2, 3⟩ 7) 0).cur = 2 ∧ (Run.advanceBy (Run.mk ⟨2, 3⟩ 7) 0).nxt = 3 ∧ (Run.advanceBy (Run.mk ⟨2, 3⟩ 7) 0).steps = 7
#expect_true "advanceBy 1 step moves the pair" :
  (Run.advanceBy (Run.mk ⟨2, 3⟩ 7) 1).cur = 3 ∧ (Run.advanceBy (Run.mk ⟨2, 3⟩ 7) 1).nxt = 5
#expect_true "advanceBy 1 step counts it" :
  (Run.advanceBy (Run.mk ⟨2, 3⟩ 7) 1).steps = 8
#expect_true "advanceBy 10 steps from ⟨0, 1⟩ has cur 55" :
  (Run.advanceBy (Run.mk ⟨0, 1⟩ 3) 10).cur = 55 ∧ (Run.advanceBy (Run.mk ⟨0, 1⟩ 3) 10).nxt = 89
#expect_true "advanceBy 10 steps from count 3 has steps 13" :
  (Run.advanceBy (Run.mk ⟨0, 1⟩ 3) 10).steps = 13

#level_report
