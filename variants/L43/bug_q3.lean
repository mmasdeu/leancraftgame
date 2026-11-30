def phi : ℕ → ℕ := fun _ => 0

def ab : ℝ × ℝ := (1, 0)

def nOff : ℕ := 1

statement geom (x : ℝ) (n : ℕ) (hx : x ≠ 1) :
    ∑ k ∈ Finset.range (n + 1), x ^ k = (x ^ (n + 1) - 1) / (x - 1)

def q1 : Fin 3 := 2
def q2 : Fin 3 := 1
def q3 : Fin 3 := 2
