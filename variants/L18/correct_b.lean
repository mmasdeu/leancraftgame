def Inj (f : ℕ → ℕ) : Prop := ∀ {a b}, a ≠ b → f a ≠ f b
def Surj (f : ℕ → ℕ) : Prop := ∀ y : ℕ, ∃ x : ℕ, y = f x
def pred' : ℕ → ℕ := Nat.pred
statement schroeder_bernstein {α β : Type*} {f : α → β} {g : β → α}
    (hg : Function.Injective g) (hf : Function.Injective f) :
    ∃ h : α → β, Function.Bijective h
statement sq_injOn : Set.InjOn (fun x : ℝ => x ^ 2) {x | 0 ≤ x}
def q1 : Fin 3 := 0
def q2 : Bool := false
def q3 : Fin 4 := 0
