def divs (n : ℕ) : Finset ℕ := (Finset.range (n + 1)).filter (fun d => d ∣ n)
statement five_primes : ((Finset.range 12).filter Nat.Prime).card = 5
def q1 : Bool := true
def q2 : Fin 4 := 1
def q3 : Fin 4 := 2
