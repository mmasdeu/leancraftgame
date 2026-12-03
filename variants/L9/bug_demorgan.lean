-- n is below lo or above hi        (Outside 10 20 5 is true, Outside 10 20 15 is false)
def Outside (lo hi n : Nat) : Prop := n < lo ∨ hi < n

-- n is not outside: the opposite of Outside      (Inside 10 20 15 is true)
def Inside (lo hi n : Nat) : Prop := ¬ (n < lo) ∨ ¬ (hi < n)

-- n is neither 0 nor 1            (NotTiny 5 is true, NotTiny 1 is false)
def NotTiny (n : Nat) : Prop := ¬ (n = 0 ∨ n = 1)
