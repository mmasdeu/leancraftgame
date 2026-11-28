structure StandardTwoSimplex where
  x : ℝ
  y : ℝ
  z : ℝ
  nonneg : 0 ≤ x ∧ 0 ≤ y ∧ 0 ≤ z
  total : 1 = x + y + z

@[ext] structure GaussInt where
  re : ℤ
  im : ℤ

def GaussInt.mul (z w : GaussInt) : GaussInt := { re := w.re * z.re - w.im * z.im, im := w.re * z.im + w.im * z.re }
def GaussInt.norm (z : GaussInt) : ℤ := z.re * z.re + z.im * z.im
def q1 : Fin 4 := 0
