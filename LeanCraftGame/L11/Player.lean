/-
# Spot the bug: connectives

A colleague defined three predicates. Each comes with a comment saying what
it should mean, and each says something else.

```lean
-- n is a two-digit number: from 10 to 99
def IsTwoDigit (n : Nat) : Prop := 10 ≤ n ∨ n ≤ 99

-- n is a binary digit: 0 or 1
def IsBit (n : Nat) : Prop := n = 0 ∧ n = 1

-- a and b are both odd
def BothOdd (a b : Nat) : Prop := ¬ a % 2 = 0 ∧ b % 2 = 0
```

A wrong predicate can be wrong in two directions:

* it **accepts** something it should reject (it is *too weak*), or
* it **rejects** something it should accept (it is *too strong*).

To prove the first, give an input that the predicate accepts, and show that it
should not. For the second, give an input that it rejects, and show that it
should accept it. The tests below say which direction each bug goes; your job
is to find the input.

Remember the binding strengths from "And, or, not": `¬` binds tighter than `∧`,
which binds tighter than `∨`.

## Your task

* `notTwoDigit`: a number that `IsTwoDigit` accepts, although it is not from 10 to 99.
* `bit`: a binary digit (0 or 1) that `IsBit` rejects.
* `oddA` and `oddB`: two numbers that `BothOdd` accepts, although they are not
  both odd.
-/
namespace L11

-- The colleague's code, to read (the referee uses its own copy).
def IsTwoDigit (n : Nat) : Prop := 10 ≤ n ∨ n ≤ 99
def IsBit (n : Nat) : Prop := n = 0 ∧ n = 1
def BothOdd (a b : Nat) : Prop := ¬ a % 2 = 0 ∧ b % 2 = 0

-- accepted by IsTwoDigit, but without two digits
def notTwoDigit : Nat := sorry

-- a binary digit, but rejected by IsBit
def bit : Nat := sorry

-- accepted by BothOdd, but not both odd
def oddA : Nat := sorry
def oddB : Nat := sorry

end L11
