inductive BinTree where
  | empty : BinTree
  | node : BinTree → BinTree → BinTree
  deriving DecidableEq

open BinTree

def fib : ℕ → ℕ
  | 0 => 0
  | 1 => 1
  | n + 2 => fib n + fib (n + 1)

def collatz (n : ℕ) : ℕ := if n % 2 = 0 then n / 2 else 3 * n + 1

def height : BinTree → ℕ
  | empty => 0
  | node l r => max (height l) (height r) + 1

def mirror : BinTree → BinTree
  | empty => empty
  | node l r => node (mirror r) (mirror l)

def triangle : ℕ → ℕ
  | 0 => 0
  | n + 1 => triangle n + n

def size : BinTree → ℕ
  | empty => 0
  | node l r => size l + size r

def tn : ℕ := 1

def tree : BinTree := node empty empty

def q1 : Fin 3 := 1
def q2 : Fin 3 := 1
