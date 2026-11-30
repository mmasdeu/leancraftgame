def divs (n : ℕ) : Finset ℕ := (Finset.Icc 1 n).filter (· ∣ n)
statement five_primes : ((Finset.Icc 1 11).filter (fun p => p.Prime)).card = 5
def q1 : Bool := true
def q2 : Fin 4 := 1
def q3 : Fin 4 := 2
