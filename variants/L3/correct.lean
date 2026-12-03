-- the larger of two numbers (already done)
def biggest (a b : Nat) : Nat :=
  if a ≤ b then b else a

-- force x into the interval from lo to hi: too small becomes lo, too large becomes hi
--                                      (clamp 3 8 1 is 3, clamp 3 8 5 is 5, clamp 3 8 20 is 8)
def clamp (lo hi x : Nat) : Nat := if x < lo then lo else if hi < x then hi else x

-- the absolute value of the difference, |a - b|      (absDiff 10 4 is 6, absDiff 4 10 is 6)
def absDiff (a b : Nat) : Nat := if a ≤ b then b - a else a - b

-- one step of the Collatz sequence: halve an even number, otherwise take 3n + 1
--                                      (collatz 6 is 3, collatz 7 is 22)
def collatz (n : Nat) : Nat := if n % 2 = 0 then n / 2 else 3 * n + 1
