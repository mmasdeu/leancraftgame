def ConvPointwise (F : ℕ → ℕ → ℝ) (g : ℕ → ℝ) : Prop := ∀ k, ∀ ε > 0, ∃ N, ∀ n ≥ N, |F n k - g k| < ε
def ConvUniform (F : ℕ → ℕ → ℝ) (g : ℕ → ℝ) : Prop := ∀ ε > 0, ∃ N, ∀ n ≥ N, ∀ k, |F n k - g k| < ε
def q1 : Fin 4 := 2
def q2 : Fin 4 := 0
def q3 : Fin 4 := 3
def q4 : Fin 4 := 0
def q5 : Fin 4 := 2
def q6 : Bool := false
