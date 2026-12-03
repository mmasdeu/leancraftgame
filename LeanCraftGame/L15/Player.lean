/-
# Spot the bug: numbers

Junk values are where definitions go wrong without anybody noticing: `3 - 5`
is `0` in `ℕ`, and `x / 0` is `0` in `ℚ`. A colleague, who has not played the
Numbers world, wrote:

```lean
-- a is the number just before b: a + 1 = b
def IsPredecessor (a b : ℕ) : Prop := a = b - 1

-- the point (x, y) lies on the line y = x + 1  (the colleague "simplified" the
-- right-hand side into the quotient (x² - 1) / (x - 1))
def OnLine (x y : ℚ) : Prop := y = (x * x - 1) / (x - 1)

-- half of n, as a rational number: half 3 is 3/2
def half (n : ℕ) : ℚ := ((n / 2 : ℕ) : ℚ)
```

Each definition agrees with the intended meaning on *many* inputs. That is
what makes these bugs dangerous: a few random checks will not find them. Ask
instead: **where is the junk value?** Which subtraction can go below zero,
which division can be by zero, and where does the cast happen?

## Your task

* `predA`, `predB`: two natural numbers that `IsPredecessor` accepts, although
  `predA + 1 ≠ predB`.
* `px`, `py`: two rationals that `OnLine` accepts, although `py ≠ px + 1`.
* `hn`: a natural number with `half hn ≠ hn / 2`, where the second division is
  in `ℚ` (it is `(hn : ℚ) / 2`).

A rational number is written like an integer, or as a fraction: `3`, `-2`,
`(1 / 2 : ℚ)`.
-/
namespace L15

-- The colleague's code, to read (the referee uses its own copy).
def IsPredecessor (a b : ℕ) : Prop := a = b - 1
def OnLine (x y : ℚ) : Prop := y = (x * x - 1) / (x - 1)
def half (n : ℕ) : ℚ := ((n / 2 : ℕ) : ℚ)

-- IsPredecessor accepts these, but predA + 1 ≠ predB
def predA : ℕ := sorry
def predB : ℕ := sorry

-- OnLine accepts this point, but it is not on the line y = x + 1
def px : ℚ := sorry
def py : ℚ := sorry

-- half gets this wrong
def hn : ℕ := sorry

end L15
