def MyDisjoint {α : Type*} (s t : Set α) : Prop :=
  ∀ x, x ∈ s → x ∈ t → False

def IsCover {α : Type*} (s : Set α) (C : Set (Set α)) : Prop :=
  ∀ x ∈ s, ∃ U ∈ C, x ∈ U

def PreimagesPreserveOperations {α β : Type*} (f : α → β) : Prop :=
  (∀ s t : Set β, f ⁻¹' (s ∪ t) = (f ⁻¹' s) ∪ (f ⁻¹' t)) ∧
  (∀ s t : Set β, f ⁻¹' (s ∩ t) = (f ⁻¹' s) ∩ (f ⁻¹' t)) ∧ ∀ s : Set β, f ⁻¹' s = ∅

def counterexampleMap : Bool → Bool := fun _ => true

def counterexampleS : Set Bool := {true}

def counterexampleT : Set Bool := {false}
