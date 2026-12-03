structure MyTopology (α : Type*) where
  IsOpen : Set α → Prop
  isOpen_univ : IsOpen Set.univ
  isOpen_sUnion (s t : Set α) : IsOpen s → IsOpen t → IsOpen (s ∪ t)
  isOpen_inter (s t : Set α) : IsOpen s → IsOpen t → IsOpen (s ∩ t)
