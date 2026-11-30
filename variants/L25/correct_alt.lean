def samH (n : ℕ) : ℚ := ((∑ i ∈ Finset.Icc 1 n, 1 / i : ℕ) : ℚ)
def H (n : ℕ) : ℚ := ∑ i ∈ Finset.range n, 1 / ((i : ℚ) + 1)
def pairsLt (n : ℕ) : ℕ := (Finset.powersetCard 2 (Finset.range n)).card
statement gauss_formula : ∀ m : ℕ, ∑ j ∈ Finset.range (m + 1), j = (m + 1) * m / 2
statement odd_sum {n : ℕ} : (∑ i ∈ Finset.range n, (2 * i - 1) : ℤ) = (n : ℤ) ^ 2 - 2 * n
def q1 : Fin 4 := 0
