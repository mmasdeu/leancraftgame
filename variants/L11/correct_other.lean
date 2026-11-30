def TakesBothSigns (f : ℝ → ℝ) : Prop := ∃ x y, 0 < f x ∧ f y < 0
def HasZeroIn (f : ℝ → ℝ) (a b : ℝ) : Prop := ∃ x ∈ Set.Icc a b, f x = 0
def HasUniqueZero (f : ℝ → ℝ) : Prop := ∃ x, f x = 0 ∧ ∀ y, f y = 0 → y = x
def q1 : Bool := false
def q2 : Bool := false
def q3 : Bool := false
def q4 : Bool := true
def q5 : Bool := true
