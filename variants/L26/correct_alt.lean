def numValues {α β : Type} [DecidableEq β] [Fintype α] (f : α → β) : ℕ := (Finset.univ.image f).card
def Collides {α β : Type} (f : α → β) : Prop := ∃ x, ∃ y, f x = f y ∧ ¬ x = y
statement pigeonhole : ∀ {α β : Type} [Fintype α] [Fintype β] (f : α → β),
    Fintype.card α > Fintype.card β → ∃ a b, a ≠ b ∧ f a = f b
def q1 : Fin 4 := 1
