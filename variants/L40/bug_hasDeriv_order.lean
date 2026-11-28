statement sq_hasDeriv : HasDerivAt (fun x : ℝ => x ^ 2) 3 6

statement rolle (f : ℝ → ℝ) (a b : ℝ) (hab : a < b) (hfc : ContinuousOn f (Set.Icc a b))
    (hfd : DifferentiableOn ℝ f (Set.Ioo a b)) (hfab : f a = f b) :
    ∃ c ∈ Set.Ioo a b, deriv f c = 0

statement mvt (f : ℝ → ℝ) (a b : ℝ) (hab : a < b) (hfc : ContinuousOn f (Set.Icc a b))
    (hfd : DifferentiableOn ℝ f (Set.Ioo a b)) :
    ∃ c ∈ Set.Ioo a b, deriv f c = (f b - f a) / (b - a)

def Df (f : ℝ × ℝ → ℝ) (p : ℝ × ℝ) : ℝ × ℝ →L[ℝ] ℝ := fderiv ℝ f p

def q1 : Fin 4 := 1
def q2 : Bool := false
def q3 : Fin 4 := 2
