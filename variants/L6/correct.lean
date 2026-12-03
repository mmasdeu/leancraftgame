def middle (a b c : Nat) : Nat :=
  if a ≤ b then (if b ≤ c then b else c)
  else (if a ≤ c then a else c)
def countBetween (lo hi : Nat) : Nat := hi - lo + 1
def ma : Nat := 2
def mb : Nat := 3
def mc : Nat := 1
def lo : Nat := 5
def hi : Nat := 3
