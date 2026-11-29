def SettlesPointwise (F : ℕ → ℕ → ℕ) (g : ℕ → ℕ) : Prop := ∀ k, ∃ N, ∀ n ≥ N, F n k = g k
def SettlesUniformly (F : ℕ → ℕ → ℕ) (g : ℕ → ℕ) : Prop := ∃ N, ∀ n ≥ N, ∀ k, F n k = g k
def q1 : Fin 4 := 2
def q2 : Fin 4 := 0
def q3 : Fin 4 := 3
def q4 : Fin 4 := 1
def q5 : Fin 4 := 2
def q6 : Bool := false
