/- Hidden test battery: Recursion, pattern matching, inductive types. -/
import LeanCraftGame.Referee
import LeanCraftGame.L22.Player

namespace L22Ref
open L22.BinTree
/-- Every tree of height at most `h`. -/
def treesH : ℕ → List L22.BinTree
  | 0 => [empty]
  | h + 1 => empty :: ((treesH h).flatMap fun l => (treesH h).map fun r => node l r)
def e : L22.BinTree := empty
def n1 : L22.BinTree := node empty empty
def t3 : L22.BinTree := node n1 n1
def path3 : L22.BinTree := node (node n1 empty) empty
/-- Sam's code. -/
def triangle : ℕ → ℕ
  | 0 => 0
  | n + 1 => triangle n + n
def size : L22.BinTree → ℕ
  | empty => 0
  | node l r => size l + size r
def sizeRight : L22.BinTree → ℕ
  | empty => 0
  | node l r => sizeRight l + sizeRight r + 1
end L22Ref

open L22Ref

#no_sorry L22.fib
#no_sorry L22.collatz
#no_sorry L22.height
#no_sorry L22.mirror
#no_sorry L22.tn
#no_sorry L22.tree
#no_sorry L22.q1
#no_sorry L22.q2
#level_start "Recursion, pattern matching, inductive types"

#expect_true "fib 0 = 0" : L22.fib 0 = 0
#expect_true "fib 1 = 1 and fib 2 = 1" : L22.fib 1 = 1 ∧ L22.fib 2 = 1
#expect_true "fib 10 = 55" : L22.fib 10 = 55
#expect_true "collatz 6 = 3" unfolding L22.collatz : L22.collatz 6 = 3
#expect_true "collatz 7 = 22" unfolding L22.collatz : L22.collatz 7 = 22
#expect_true "collatz 1 = 4" unfolding L22.collatz : L22.collatz 1 = 4
#expect_true "collatz 0 = 0" unfolding L22.collatz : L22.collatz 0 = 0
#expect_true "mirror of the balanced tree with 3 nodes" : L22.mirror t3 = t3
#expect_false "mirror of a path-shaped tree" : L22.mirror path3 = path3
#expect_true "the empty tree has height 0" : L22.height e = 0
#expect_true "a single node has height 1" : L22.height n1 = 1
#expect_true "node (node (node empty empty) empty) empty has height 3" : L22.height path3 = 3
#expect_true "the balanced tree with 3 nodes has height 2" : L22.height t3 = 2
#expect_true "mirror swaps at every level, not only at the top" :
  L22.mirror path3 = .node .empty (.node .empty n1)
#expect_true "mirroring twice gives the tree back (every tree of height ≤ 2)" :
  ∀ t ∈ treesH 2, L22.mirror (L22.mirror t) = t
#expect_true "triangle is wrong on your tn" unfolding L22.tn :
  L22Ref.triangle L22.tn ≠ L22.tn * (L22.tn + 1) / 2
#expect_true "size is wrong on your tree" unfolding L22.tree :
  L22Ref.size L22.tree ≠ L22Ref.sizeRight L22.tree
#expect_choice "Question 1: the value of `leaves` on a small tree" : L22.q1 = 1
#expect_choice "Question 2: why Lean rejects `halve`" : L22.q2 = 0

#level_report
