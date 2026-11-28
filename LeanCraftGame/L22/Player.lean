/-
# Recursion, pattern matching, inductive types

*The Annex needs its own recursive definitions: Fibonacci numbers, the Collatz map, and
binary trees for Noor's counting project. Sam has written two already. Both compile, and
both are off by one somewhere.*

## Pattern matching

```lean
def pow2 : ℕ → ℕ
  | 0 => 1
  | n + 1 => 2 * pow2 n
```

There is no `:=`. Each line `| pattern => value` covers one shape of the argument. A
natural number is `0` or `n + 1`, so two lines cover everything, and `pow2 (n + 1)` may
call `pow2 n`. The `0` line is where every value starts: `pow2 3 = 2 * (2 * (2 * 1))`.
Patterns can go deeper:

```lean
def blink : ℕ → ℕ      -- 0, 1, 0, 1, …
  | 0 => 0
  | 1 => 1
  | n + 2 => blink n
```

For a value that depends on a condition, `if c then a else b` is `a` when `c` holds and
`b` otherwise, as in `late` (see {{level:convergence}}).

## Inductive types

An `inductive` type lists the ways to build its elements. Binary trees:

```lean
inductive BinTree where
  | empty : BinTree
  | node : BinTree → BinTree → BinTree
```

A tree is `empty`, or a `node` with a left and a right subtree. These **constructors** are
the only ways to build one: `node empty (node empty empty)` has two nodes. ℕ is built the
same way, from `0` and `n + 1`. A function on trees says what it does on each constructor,
and in the `node` case it may call itself on the subtrees:

```lean
def leaves : BinTree → ℕ
  | empty => 1
  | node l r => leaves l + leaves r
```

`leaves (node empty empty)` is `leaves empty + leaves empty = 2`. In the editor,
`open BinTree` lets you write `empty` for `BinTree.empty`, and `deriving DecidableEq` lets
Lean decide whether two trees are equal.

## Recursion that is not one step down

Lean only accepts a recursive definition that stops. A call on `n` from `n + 1`, or on a
subtree from a tree, is fine. Other calls need a reason:

```lean
def digitSum (n : ℕ) : ℕ :=
  if n < 10 then n else n % 10 + digitSum (n / 10)
termination_by n
decreasing_by omega
```

`termination_by n` names a quantity that must get smaller at each call, and
`decreasing_by` proves it does. (`omega` is a tactic that proves simple arithmetic facts on
ℕ. Inside the `else` branch it knows `¬ n < 10`.)

## Sam's code

```lean
def triangle : ℕ → ℕ          -- 1 + 2 + ⋯ + n
  | 0 => 0
  | n + 1 => triangle n + n

def size : BinTree → ℕ        -- the number of nodes
  | empty => 0
  | node l r => size l + size r
```

## Your task

1. `fib`: the Fibonacci numbers, `0, 1, 1, 2, 3, 5, …`, starting from `fib 0 = 0`.
2. `collatz`: one Collatz step, which halves an even number and sends an odd `n` to
   `3 n + 1`.
3. `height`: `empty` has height `0`, and a node is one more than its higher subtree.
   `mirror`: swap left and right at every node.
4. Counterexamples: an input `tn` where `triangle` is wrong, and a tree where `size` is
   wrong.
5. Answer the two questions.

:::more Three ways to write a recursive function
The equations above (`| 0 => … | n + 1 => …` right after the type) are short for a
`match`: `def pow2 (n : ℕ) : ℕ := match n with | 0 => 1 | k + 1 => 2 * pow2 k`. An
anonymous function can match too: `fun | 0 => 1 | k + 1 => …`. All three define the same
function. Mathlib's own `Nat.fib` is defined differently (by iterating on pairs), but
`Nat.fib_add_two : fib (n + 2) = fib n + fib (n + 1)` gives back the equation.
:::

:::more Termination in more detail
A call on a constructor's argument (`n` from `n + 1`, `l` from `node l r`) is *structural*
recursion, and needs nothing more. For other calls Lean looks for a decreasing quantity by
itself, and often finds it: `digitSum` compiles without its last two lines. When it fails,
the error shows the goal it could not prove, such as `n / 2 < n`. A `partial def` skips
the check, but Lean then knows nothing about the function's values, so no theorem about
it can be proved.
:::

:::more Computing with definitions
Lean can evaluate these definitions: `#eval fib 10` prints `55`, and `decide` or `rfl`
proves `fib 10 = 55` by computing. The equations hold *by definition* only in the
direction the recursion goes: `n + 0 = n` is `rfl` because `+` recurses on its second
argument, but `0 + n = n` is not, and needs a proof by induction (`Nat.zero_add`).
:::
-/
namespace L22

inductive BinTree where
  | empty : BinTree
  | node : BinTree → BinTree → BinTree
  deriving DecidableEq

open BinTree

def fib : ℕ → ℕ
  | 0 => sorry
  | 1 => sorry
  | n + 2 => sorry

-- one step of the Collatz map
def collatz (n : ℕ) : ℕ := sorry

def height : BinTree → ℕ
  | empty => sorry
  | node l r => sorry

def mirror : BinTree → BinTree
  | empty => sorry
  | node l r => sorry

-- Sam's code (given, don't edit; the referee uses its own copy)

-- 1 + 2 + ⋯ + n
def triangle : ℕ → ℕ
  | 0 => 0
  | n + 1 => triangle n + n

-- the number of nodes
def size : BinTree → ℕ
  | empty => 0
  | node l r => size l + size r

-- an input on which `triangle` is wrong
def tn : ℕ := sorry

-- a tree on which `size` is wrong
def tree : BinTree := sorry

def q1 : Fin 3 := sorry
def q2 : Fin 3 := sorry

end L22
