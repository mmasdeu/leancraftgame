def middle (a b c : Nat) : Nat :=
  if a ≤ b then (if b ≤ c then b else c)
  else (if a ≤ c then a else c)
def countBetween (lo hi : Nat) : Nat := hi - lo + 1
-- the other branch of middle is wrong too: middle 3 2 1 is 1
def ma : Nat := 3
def mb : Nat := 2
def mc : Nat := 1
def lo : Nat := 4
def hi : Nat := 0
