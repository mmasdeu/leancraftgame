/- Hidden test battery for Level Challenge: combining conditions. -/
import LeanCraftGame.Referee
import LeanCraftGame.L10.Player

open L10

#no_sorry Between
#no_sorry IsTriangle
#no_sorry ExactlyOneEven
#level_start "Challenge: combining conditions"

#expect_true "Between 1 2 3 is true" unfolding Between :
  Between 1 2 3
#expect_true "Between 3 2 1 is true (the ends may come in either order)" unfolding Between :
  Between 3 2 1
#expect_true "Between 2 2 5 is true (b may equal an end)" unfolding Between :
  Between 2 2 5
#expect_true "Between 5 2 2 is true (b may equal an end)" unfolding Between :
  Between 5 2 2
#expect_true "Between 4 4 4 is true" unfolding Between :
  Between 4 4 4
#expect_false "Between 1 5 3 is false (b above both)" unfolding Between :
  Between 1 5 3
#expect_false "Between 3 5 1 is false (b above both)" unfolding Between :
  Between 3 5 1
#expect_false "Between 5 1 3 is false (b below both)" unfolding Between :
  Between 5 1 3
#expect_false "Between 3 1 5 is false (b below both)" unfolding Between :
  Between 3 1 5
#expect_true "IsTriangle 3 4 5 is true" unfolding IsTriangle :
  IsTriangle 3 4 5
#expect_true "IsTriangle 2 2 2 is true" unfolding IsTriangle :
  IsTriangle 2 2 2
#expect_false "IsTriangle 1 2 3 is false (flat)" unfolding IsTriangle :
  IsTriangle 1 2 3
#expect_false "IsTriangle 5 1 1 is false (first side too long)" unfolding IsTriangle :
  IsTriangle 5 1 1
#expect_false "IsTriangle 1 5 1 is false (second side too long)" unfolding IsTriangle :
  IsTriangle 1 5 1
#expect_false "IsTriangle 1 1 5 is false (third side too long)" unfolding IsTriangle :
  IsTriangle 1 1 5
#expect_false "IsTriangle 0 3 3 is false (a side of length 0)" unfolding IsTriangle :
  IsTriangle 0 3 3
#expect_true "IsTriangle 2 3 4 is true" unfolding IsTriangle :
  IsTriangle 2 3 4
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
#expect_false "ExactlyOneEven 0 2 3 is false (0 and 2 are even)" unfolding ExactlyOneEven :
  ExactlyOneEven 0 2 3

#level_report
