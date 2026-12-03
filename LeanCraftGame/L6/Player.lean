/-
# Spot the bug

Until now you have *written* definitions. Every world from here on ends with a
level where you **read** someone else's definitions instead, and prove them
wrong. This is the everyday skill of checking a formalisation: an AI or a
colleague hands you code that compiles, and you must find out whether it means
what it claims.

How do you prove that a definition is wrong? Not by saying so: by giving a
**counterexample**, an input on which it gives the wrong answer. The referee
then checks your counterexample against the right answer, so it is evidence,
not opinion.

A colleague wrote the two functions below. Both compile, both look reasonable,
and both are wrong.

```lean
-- the middle one of three numbers (the median): middle 1 5 3 is 3
def middle (a b c : Nat) : Nat :=
  if a ≤ b then (if b ≤ c then b else c)
  else (if a ≤ c then a else c)

-- how many natural numbers n satisfy lo ≤ n ≤ hi?
-- countBetween 3 7 is 5 (3, 4, 5, 6, 7).
def countBetween (lo hi : Nat) : Nat := hi - lo + 1
```

## How to hunt

* **Run the code in your head on small inputs.** Try the cases the author was
  probably thinking of, then the ones they probably were not.
* **Walk through every branch of an `if`.** Each branch is a claim. Find inputs
  that land in each branch, and check the claim there.
* **Read the specification again, word by word.** Does the code do what it
  says on *every* input, also the unusual ones?
  Remember what `-` does on natural numbers.

## Your task

Give three numbers on which `middle` returns the wrong number, and two numbers
`lo` and `hi` on which `countBetween` gives the wrong answer.
-/
namespace L6

-- The colleague's code, to read (changing it here changes nothing: the
-- referee uses its own copy).
def middle (a b c : Nat) : Nat :=
  if a ≤ b then (if b ≤ c then b else c)
  else (if a ≤ c then a else c)

def countBetween (lo hi : Nat) : Nat := hi - lo + 1

-- Three numbers on which `middle` is wrong.
def ma : Nat := sorry
def mb : Nat := sorry
def mc : Nat := sorry

-- Two numbers on which `countBetween` is wrong.
def lo : Nat := sorry
def hi : Nat := sorry

end L6
