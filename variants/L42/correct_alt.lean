def BoundedOn (f : ℝ → ℝ) (S : Set ℝ) : Prop :=
  ∃ M > 0, ∀ x, x ∈ S → |f x| < M

def missed : ℕ := 100

def q1 : Bool := false
def q2 : Bool := false
def q3 : Bool := true
def q4 : Bool := false
def q5 : Bool := false
def q6 : Bool := false
def q7 : Fin 4 := 1
def q8 : Bool := true
def q9 : Bool := true
def q10 : Fin 4 := 2
