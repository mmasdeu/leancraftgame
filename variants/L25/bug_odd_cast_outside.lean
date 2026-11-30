def samH (n : ℕ) : ℚ := ((∑ i ∈ Finset.Icc 1 n, 1 / i : ℕ) : ℚ)
def H (n : ℕ) : ℚ := ∑ i ∈ Finset.Icc 1 n, (1 / i : ℚ)
def pairsLt (n : ℕ) : ℕ := ((Finset.range n ×ˢ Finset.range n).filter (fun p => p.1 < p.2)).card
statement gauss_formula (n : ℕ) : ∑ i ∈ Finset.range (n + 1), i = n * (n + 1) / 2
statement odd_sum (n : ℕ) : ((∑ i ∈ Finset.range n, (2 * i - 1) : ℕ) : ℤ) = n ^ 2 - 2 * n
def q1 : Fin 4 := 0
