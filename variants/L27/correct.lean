structure StandardTwoSimplex where
  x : ℝ
  y : ℝ
  z : ℝ
  x_nonneg : 0 ≤ x
  y_nonneg : 0 ≤ y
  z_nonneg : 0 ≤ z
  sum_eq : x + y + z = 1

@[ext] structure GaussInt where
  re : ℤ
  im : ℤ

def GaussInt.mul (z w : GaussInt) : GaussInt := ⟨z.re * w.re - z.im * w.im, z.re * w.im + z.im * w.re⟩
def GaussInt.norm (z : GaussInt) : ℤ := z.re ^ 2 + z.im ^ 2
def q1 : Fin 4 := 0
