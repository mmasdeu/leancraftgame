structure MyTopology (α : Type*) where
  IsOpen : Set α → Prop
  isOpen_univ : IsOpen Set.univ
  isOpen_sUnion (C : Set (Set α)) : (∀ s ∈ C, IsOpen s) → IsOpen (⋃₀ C)
  isOpen_inter (C : Set (Set α)) : (∀ s ∈ C, IsOpen s) → IsOpen (⋂₀ C)
