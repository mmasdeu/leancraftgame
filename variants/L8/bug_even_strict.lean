-- lo ≤ n ≤ hi (already done)
def InRange (lo hi n : Nat) : Prop := lo ≤ n ∧ n ≤ hi

-- d divides both a and b (a "common divisor")    (CommonDivisor 12 18 6 is true, CommonDivisor 12 18 4 is false)
def CommonDivisor (a b d : Nat) : Prop := a % d = 0 ∧ b % d = 0

-- n is even and lies between lo and hi        (EvenInRange 1 10 4 is true, EvenInRange 1 10 5 is false)
def EvenInRange (lo hi n : Nat) : Prop := n % 2 = 0 ∧ lo < n ∧ n < hi
