def IsTwoDigit (n : Nat) : Prop := 10 ≤ n ∨ n ≤ 99
def IsBit (n : Nat) : Prop := n = 0 ∧ n = 1
def BothOdd (a b : Nat) : Prop := ¬ a % 2 = 0 ∧ b % 2 = 0
def notTwoDigit : Nat := 15
def bit : Nat := 1
def oddA : Nat := 1
def oddB : Nat := 2
