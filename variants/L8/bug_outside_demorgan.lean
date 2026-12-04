-- lo ≤ n ≤ hi (already done)
def InRange (lo hi n : Nat) : Prop := lo ≤ n ∧ n ≤ hi

-- d divides both a and b (a "common divisor")    (CommonDivisor 12 18 6 is true, CommonDivisor 12 18 4 is false)
def CommonDivisor (a b d : Nat) : Prop := a % d = 0 ∧ b % d = 0

-- n lies strictly outside the interval from lo to hi: below lo, or above hi
-- (Outside 10 20 5 is true, Outside 10 20 15 is false; the ends 10 and 20 are not outside)
def Outside (lo hi n : Nat) : Prop := ¬ (n < lo) ∨ ¬ (hi < n)

-- n is neither 0 nor 1            (NotTiny 5 is true, NotTiny 1 is false)
def NotTiny (n : Nat) : Prop := ¬ (n = 0 ∨ n = 1)

-- exactly one of a, b, c is even       (ExactlyOneEven 2 3 5 is true, ExactlyOneEven 2 4 5 is false)
def ExactlyOneEven (a b c : Nat) : Prop :=
  (a % 2 = 0 ∧ b % 2 ≠ 0 ∧ c % 2 ≠ 0) ∨
  (a % 2 ≠ 0 ∧ b % 2 = 0 ∧ c % 2 ≠ 0) ∨
  (a % 2 ≠ 0 ∧ b % 2 ≠ 0 ∧ c % 2 = 0)
