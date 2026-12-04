-- the sum of the odd numbers below n (already done)
def sumOdds (n : ℕ) : ℕ := ∑ i ∈ Finset.filter (fun i => i % 2 = 1) (Finset.range n), i

-- 1 + 2 + … + n, in closed form (already done)
def triFormula (n : ℕ) : ℕ := n * (n + 1) / 2

-- how many positive numbers divide n       (numDivisors 12 is 6: 1, 2, 3, 4, 6, 12)
def numDivisors (n : ℕ) : ℕ := (Finset.filter (· ∣ n) (Finset.Ico 1 (n + 1))).card

-- the closed form of 1³ + 2³ + … + n³: the square of 1 + 2 + … + n
-- (cubeFormula 3 is 36). Use the closed form above, not a sum.
def cubeFormula (n : ℕ) : ℕ := (∑ i ∈ Finset.Icc 1 n, i) ^ 2

-- the mean of the squares 0², 1², …, (n - 1)², as a rational   (meanSquare 4 is 7/2)
def meanSquare (n : ℕ) : ℚ := (∑ i ∈ Finset.range n, ((i ^ 2 : ℕ) : ℚ)) / (n : ℚ)

-- the alternating sum 0 - 1 + 2 - 3 + … ± (n - 1), as an integer: the term for i
-- is i when i is even and -i when i is odd   (altSum 4 is 0 - 1 + 2 - 3 = -2)
def altSum (n : ℕ) : ℤ := ∑ i ∈ Finset.range n, if i % 2 = 0 then (i : ℤ) else -(i : ℤ)
