inductive BinTree where
  | empty : BinTree
  | node : BinTree → BinTree → BinTree
  deriving DecidableEq

open BinTree

def fib : ℕ → ℕ
  | 0 => 0
  | 1 => 1
  | n + 2 => fib (n + 1) + fib n

def collatz (n : ℕ) : ℕ := if Even n then n / 2 else 3 * n + 1

def height : BinTree → ℕ
  | empty => 0
  | node l r => 1 + max (height r) (height l)

def mirror : BinTree → BinTree
  | empty => empty
  | node l r => node (mirror r) (mirror l)

def triangle : ℕ → ℕ
  | 0 => 0
  | n + 1 => triangle n + n

def size : BinTree → ℕ
  | empty => 0
  | node l r => size l + size r

def tn : ℕ := 4

def tree : BinTree := node (node empty empty) empty

def q1 : Fin 3 := 1
def q2 : Fin 3 := 0
