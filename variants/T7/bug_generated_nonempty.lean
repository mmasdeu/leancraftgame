def CoversBy {α : Type*} (B : Set (Set α)) : Prop := ∀ x, ∃ U ∈ B, x ∈ U

def IntersectionRefines {α : Type*} (B : Set (Set α)) : Prop :=
  ∀ U ∈ B, ∀ V ∈ B, ∀ x ∈ U ∩ V, ∃ W ∈ B, x ∈ W ∧ W ⊆ U ∩ V

def GeneratedOpen {α : Type*} (B : Set (Set α)) (s : Set α) : Prop :=
  s.Nonempty ∧ ∀ x ∈ s, ∃ U ∈ B, x ∈ U ∧ U ⊆ s

def firstCell : Set (Fin 4) := {0, 1, 2}

def secondCell : Set (Fin 4) := {1, 2, 3}
