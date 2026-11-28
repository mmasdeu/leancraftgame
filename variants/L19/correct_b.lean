def InjOnSub (f : ℕ → ℕ) (s : Set ℕ) : Prop := ∀ x y : s, f x = f y → x = y

def PosSet : Set ℝ := Set.Ioi 0

abbrev PosType : Type := {x : ℝ | 0 < x}

def q1 : Fin 4 := 1
def q2 : Bool := true
def q3 : Fin 4 := 1
def q4 : Fin 4 := 1
