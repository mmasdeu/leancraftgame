def InjOnSub (f : ℕ → ℕ) (s : Set ℕ) : Prop := Function.Injective (s.domRestrict f)

def PosSet : Set ℝ := {x : ℝ | x > 0}

abbrev PosType : Type := {x : ℝ // x > 0}

def q1 : Fin 4 := 1
def q2 : Bool := true
def q3 : Fin 4 := 1
def q4 : Fin 4 := 1
