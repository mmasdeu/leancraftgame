def phi : ℕ → ℕ := fun _ => 3

def ab : ℝ × ℝ := (2, -1)

def nOff : ℕ := 2

statement geom (x : ℝ) (n : ℕ) (hx : ¬ x = 1) :
    ∑ i ∈ Finset.range (n + 1), x ^ i = (x ^ (n + 1) - 1) / (x - 1)

def q1 : Fin 3 := 2
def q2 : Fin 3 := 1
def q3 : Fin 3 := 0
