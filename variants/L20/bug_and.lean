-- every member of s is at least 10 (already done)
def AllBig (s : Finset ℕ) : Prop := ∀ x ∈ s, 10 ≤ x

-- f is zero at some n other than 0
def HasPositiveRoot (f : ℕ → ℕ) : Prop := ∃ n > 0, f n = 0

-- from some index on, u stays at one fixed value
def EventuallyConstant (u : ℕ → ℕ) : Prop := ∃ N c, ∀ n ≥ N, u n = c

-- every term of u with index below k is positive
def PositiveBelow (u : ℕ → ℕ) (k : ℕ) : Prop := ∀ n, n < k ∧ 0 < u n

-- some member of s is even
def HasEvenMember (s : Finset ℕ) : Prop := ∃ x ∈ s, x % 2 = 0
