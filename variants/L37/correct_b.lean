def telescope (n : ℕ) : ℚ := ∑ i ∈ Finset.range n, (1 / (i + 1 : ℚ) - 1 / (i + 2 : ℚ))
def sumOfSucc (n : ℕ) : ℕ := ∑ i ∈ Finset.Icc 1 n, i
def altSum (n : ℕ) : ℤ := ∑ i ∈ Finset.range n, (if i % 2 = 0 then (i : ℤ) else -(i : ℤ))
def totalChange (a : ℕ → ℕ) (n : ℕ) : ℕ := ∑ i ∈ Finset.range n, (if a i ≤ a (i + 1) then a (i + 1) - a i else a i - a (i + 1))
def floorSum (n : ℕ) : ℕ := ∑ i ∈ Finset.Icc 0 n, n / i
