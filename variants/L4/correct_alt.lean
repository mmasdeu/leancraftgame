def q1 : Fin 4 := 2
def q2 : Fin 4 := 2
def q3 : Fin 4 := 1
def q4 : Fin 4 := 3
def q5 : Fin 4 := 2
def q6 : Bool := false
def recip (n : ℕ) : ℝ := 1 / n
def fib : ℕ → ℕ
  | 0 => 0
  | n + 1 => if n = 0 then 1 else fib n + fib (n - 1)
