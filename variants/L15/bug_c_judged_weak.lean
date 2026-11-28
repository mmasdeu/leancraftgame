def q1 : Fin 3 := 0
def q2 : Fin 3 := 1
def q3 : Fin 3 := 1
def q4 : Fin 3 := 0
def q5 : Fin 3 := 1
def seqA : ℕ → ℝ := fun _ => 0
def limA : ℝ := 0
def seqB : ℕ → ℝ := fun n => if n % 2 = 0 then 0 else 1
def limB : ℝ := 0
def seqC : ℕ → ℝ := fun n => if n % 2 = 0 then 0 else 1
def limC : ℝ := 0
def seqD : ℕ → ℝ := fun n => if n = 0 then 1 else 0
def funE : ℝ → ℝ := fun x => x
