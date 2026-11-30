def TakesBothSigns (f : ℝ → ℝ) : Prop := (∃ x, f x > 0) ∧ (∃ x, f x < 0)
def HasZeroIn (f : ℝ → ℝ) (a b : ℝ) : Prop := ∃ x, a ≤ x ∧ x ≤ b ∧ f x = 0
def HasUniqueZero (f : ℝ → ℝ) : Prop := ∀ x y, f x = 0 → f y = 0 → x = y
def q1 : Bool := false
def q2 : Bool := false
def q3 : Bool := false
def q4 : Bool := true
def q5 : Bool := true
