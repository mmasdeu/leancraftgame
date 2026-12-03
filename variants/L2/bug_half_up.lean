-- the input times itself  (squared 5 is 25)
def squared (n : Nat) : Nat := n * n

-- half the input, rounded down   (half 8 is 4, half 7 is 3)
def half (n : Nat) : Nat := (n + 1) / 2

-- the last digit of the input, in base ten   (lastDigit 427 is 7)
def lastDigit (n : Nat) : Nat := n % 10

-- one less than the input, but 0 stays 0   (minusOne 5 is 4, minusOne 0 is 0)
def minusOne (n : Nat) : Nat := n - 1
