def rot : (Fin 2 → ℚ) → (Fin 2 → ℚ) := fun v => v 0 • ![0, 1] + v 1 • ![-1, 0]

def shift : (Fin 2 → ℚ) → (Fin 2 → ℚ) := fun v => v + ![1, 0]

def u : Fin 2 → ℚ := ![1, 2]
def w : Fin 2 → ℚ := ![3, 0]

def axes : Set (Fin 2 → ℚ) := {v | v 0 * v 1 = 0}

def a : Fin 2 → ℚ := ![0, 3]
def b : Fin 2 → ℚ := ![-2, 0]

statement ker_bot {K V W : Type*} [Field K] [AddCommGroup V] [Module K V] [AddCommGroup W]
    [Module K W] (f : V →ₗ[K] W) : Function.Injective f ↔ f.ker = ⊥

def q1 : Fin 3 := 1
def q2 : Bool := false
def q3 : Bool := false
