def Inj (f : ℕ → ℕ) : Prop := ∀ a b, f a = f b → a = b
def Surj (f : ℕ → ℕ) : Prop := ∀ b, ∃ a, f a = b
def pred' : ℕ → ℕ := fun n => n - 1
statement schroeder_bernstein : ∀ (α β : Type) (f : α → β) (g : β → α),
    Function.Injective f → Function.Injective g → ∃ h : α → β, Function.Injective h ∧ Function.Surjective h
statement sq_injOn : Set.InjOn (fun x : ℝ => x * x) (Set.Ici 0)
def q1 : Fin 3 := 0
def q2 : Bool := false
def q3 : Fin 4 := 0
