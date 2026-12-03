def triangle (n : ℕ) : ℕ := ∑ i ∈ Finset.range n, i
def numDivisors (n : ℕ) : ℕ := (Finset.filter (fun d => d ∣ n) (Finset.range (n + 1))).card
def meanBelow (n : ℕ) : ℚ := (((∑ i ∈ Finset.range n, i) / n : ℕ) : ℚ)
def evenSquares (n : ℕ) : ℕ := (∑ i ∈ Finset.filter (fun i => i % 2 = 0) (Finset.range n), i) ^ 2

def tn : ℕ := 5
def dn : ℕ := 0
def mn : ℕ := 6
def en : ℕ := 7
