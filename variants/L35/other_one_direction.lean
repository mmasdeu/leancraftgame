def rot : (Fin 2 → ℚ) → (Fin 2 → ℚ) := fun v => ![-(v 1), v 0]

def shift : (Fin 2 → ℚ) → (Fin 2 → ℚ) := fun v => v + ![1, 0]

def u : Fin 2 → ℚ := ![0, 0]
def w : Fin 2 → ℚ := ![0, 0]

def axes : Set (Fin 2 → ℚ) := {v | v 0 * v 1 = 0}

def a : Fin 2 → ℚ := ![1, 0]
def b : Fin 2 → ℚ := ![0, 1]

statement ker_bot {K V W : Type*} [Field K] [AddCommGroup V] [Module K V] [AddCommGroup W]
    [Module K W] (f : V →ₗ[K] W) : Function.Injective f → LinearMap.ker f = ⊥

def q1 : Fin 3 := 1
def q2 : Bool := false
def q3 : Bool := false
