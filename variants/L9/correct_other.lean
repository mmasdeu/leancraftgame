def c1 : Option (ℕ × ℕ) := some (1, 3)
def c2 : Option (ℝ × ℝ) := some (2, 0)
def c3 : Option ℝ := none
def c4 : Option (ℝ × ℝ) := some (3, 0)
def c5 : Option (ℝ × ℝ) := none
statement s2_fixed : ∀ x y : ℝ, ¬ y = 0 → x / y * y = x
statement s4_fixed (x y : ℝ) (hy : y ≠ 0) (hx : x ≠ 0) : Real.log (y * x) = Real.log y + Real.log x
