def InjOnSub (f : ℕ → ℕ) (s : Set ℕ) : Prop := Function.Injective (fun x : s => f x)

def PosSet : Set ℝ := {x | 0 ≤ x}

abbrev PosType : Type := {x : ℝ // 0 < x}

def q1 : Fin 4 := 1
def q2 : Bool := false
def q3 : Fin 4 := 2
def q4 : Fin 4 := 1
