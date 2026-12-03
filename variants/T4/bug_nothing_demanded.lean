structure MyTopology (α : Type*) where
  IsOpen : Set α → Prop
  isOpen_univ : True
  isOpen_sUnion : True
  isOpen_inter : True
