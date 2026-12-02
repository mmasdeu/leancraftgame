statement exists_eig {V : Type*} [AddCommGroup V] [Module ℂ V] [FiniteDimensional ℂ V]
    [Nontrivial V] (f : Module.End ℂ V) : ∃ c : ℂ, f.HasEigenvalue c

def rotM : Matrix (Fin 2) (Fin 2) ℚ := !![0, -1; 1, 0]

def q1 : Fin 4 := 2
def q2 : Bool := false
def q3 : Bool := false
def q4 : Bool := false
