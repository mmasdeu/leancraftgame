def q1 : Fin 4 := 2
def q2 : Fin 4 := 2
def q3 : Fin 4 := 1
def q4 : Fin 4 := 3
def q5 : Fin 4 := 2
def q6 : Bool := false
def recip (n : ℕ) : ℝ := (n : ℝ)⁻¹
def fib : ℕ → ℕ
  | 0 => 0
  | 1 => 0
  | n + 2 => fib n + fib (n + 1)
