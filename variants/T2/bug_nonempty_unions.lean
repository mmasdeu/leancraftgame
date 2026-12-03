def ClosedUnderUnions {α : Type*} (C : Set (Set α)) : Prop :=
  ∀ D : Set (Set α), D ⊆ C → D.Nonempty → ⋃₀ D ∈ C

def ClosedUnderIntersections {α : Type*} (C : Set (Set α)) : Prop :=
  ∀ D : Set (Set α), D ⊆ C → ⋂₀ D ∈ C

def ClosedUnderBinaryIntersections {α : Type*} (C : Set (Set α)) : Prop :=
  ∀ s ∈ C, ∀ t ∈ C, s ∩ t ∈ C

def interOnly : List (Finset (Fin 3)) := [∅, {0}, {1}, Finset.univ]

def unionOnly : List (Finset (Fin 3)) := [∅, {0, 1}, {1, 2}, Finset.univ]
