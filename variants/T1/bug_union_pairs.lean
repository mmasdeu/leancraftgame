def IsCover {α : Type*} (s : Set α) (C : Set (Set α)) : Prop :=
  ∀ x ∈ s, ∃ U ∈ C, x ∈ U

def ClosedUnderUnions {α : Type*} (C : Set (Set α)) : Prop :=
  ∀ s ∈ C, ∀ t ∈ C, s ∪ t ∈ C

def ClosedUnderBinaryIntersections {α : Type*} (C : Set (Set α)) : Prop :=
  ∀ s ∈ C, ∀ t ∈ C, s ∩ t ∈ C

def counterexampleMap : Bool → Bool := fun _ => true
