def c1 : Option (ℕ × ℕ) := some (0, 1)
def c2 : Option (ℝ × ℝ) := some (1, 0)
def c3 : Option ℝ := none
def c4 : Option (ℝ × ℝ) := some (0, 2)
def c5 : Option (ℝ × ℝ) := some (1, -1)
statement s2_fixed (x y : ℝ) (hy : y ≠ 0) : x / y * y = x
statement s4_fixed (x y : ℝ) (hx : x ≠ 0) (hy : y ≠ 0) : Real.log (x * y) = Real.log x + Real.log y
