-- The answer to life, the universe and everything.
def answer : Nat := 42

-- The name of this programming language, as text.
def language : String := "Lean"

-- half the input, rounded down   (half 8 is 4, half 7 is 3)
def half (n : Nat) : Nat := (n + 1) / 2

-- the last digit of the input, in base ten   (lastDigit 427 is 7)
def lastDigit (n : Nat) : Nat := n % 10

-- how far the input is below the answer, or 0 if it is not below   (untilAnswer 40 is 2, untilAnswer 50 is 0)
-- Use `answer` in the definition.
def untilAnswer (n : Nat) : Nat := answer - n
