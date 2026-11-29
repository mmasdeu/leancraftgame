def ConvergesTo (s : ℕ → ℝ) (a : ℝ) : Prop := ∀ ε > 0, ∃ N, ∀ n ≥ N, |s n - a| < ε
statement convergesTo_const (a : ℝ) : ConvergesTo (fun _ ↦ a) a
statement convergesTo_add (a b : ℝ) (s t : ℕ → ℝ) (hs : ConvergesTo s a) (ht : ConvergesTo t b) :
    ConvergesTo (fun n ↦ s n + t n) (a + b)
statement convergesTo_unique (a b : ℝ) (s : ℕ → ℝ) (sa : ConvergesTo s a) (sb : ConvergesTo s b) : a = b
