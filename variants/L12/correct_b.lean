-- a minus b, as an integer        (diff 3 5 is -2)
def diff (a b : ℕ) : ℤ := (a - b : ℤ)

-- the distance between two integers, as a natural number   (distance 3 (-4) is 7)
def distance (a b : ℤ) : ℕ := (a - b).natAbs

-- how far below zero x is, as a natural number; 0 if x is not negative   (belowZero (-3) is 3, belowZero 5 is 0)
def belowZero (x : ℤ) : ℕ := if x < 0 then (-x).toNat else 0
