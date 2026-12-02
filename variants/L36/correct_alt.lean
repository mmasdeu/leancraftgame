statement exists_eig : ∀ {V : Type*} [AddCommGroup V] [Module ℂ V] [Nontrivial V]
    [FiniteDimensional ℂ V] (f : Module.End ℂ V), ∃ c, Module.End.HasEigenvalue f c

def rotM : Matrix (Fin 2) (Fin 2) ℚ := Matrix.of fun i j => if i = j then 0 else if i = 0 then -1 else 1

def q1 : Fin 4 := 1
def q2 : Bool := false
def q3 : Bool := false
def q4 : Bool := true
