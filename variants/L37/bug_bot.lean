open Filter Topology

def EventuallyPos (u : ℕ → ℝ) : Prop := ∀ᶠ n in atTop, 0 < u n
def OftenZero (u : ℕ → ℝ) : Prop := ∃ᶠ n in atTop, u n = 0
def ConvTo (u : ℕ → ℝ) (a : ℝ) : Prop := Tendsto u atTop (𝓝 a)
def ToInfinity (u : ℕ → ℝ) : Prop := Tendsto u atTop atTop
def ContAt (f : ℝ → ℝ) (x : ℝ) : Prop := Tendsto f (𝓝 x) (𝓝 (f x))

def q1 : Fin 4 := 1
def q2 : Bool := false
def q3 : Bool := false
def LimAt (f : ℝ → ℝ) (a L : ℝ) : Prop := Tendsto f (𝓝[≠] a) (𝓝 L)

def q4 : Fin 3 := 1
def q5 : Bool := false
