def numValues {α β : Type} [Fintype α] [DecidableEq α] [DecidableEq β] (f : α → β) : ℕ := (Finset.univ.image f).card
def Collides {α β : Type} (f : α → β) : Prop := ∃ x y, x ≠ y ∧ f x = f y
statement pigeonhole {α β : Type} [Fintype α] [Fintype β] (f : α → β)
    (h : Fintype.card β < Fintype.card α) : ∃ x y, x ≠ y ∧ f x = f y
def q1 : Fin 4 := 1
