-- two numbers `lo` and `hi`, in this order, with an axiom `lo ≤ hi`
structure Interval where
  lo : Nat
  hi : Nat
  h : lo ≤ hi

-- a relation `lt` with the axioms `irrefl` and `trans`
structure StrictOrder' (α : Type) where
  lt : α → α → Prop
  irrefl : ∀ a b, lt a b → ¬ lt b a
  trans : ∀ a b c, lt a b → lt b c → lt a c
