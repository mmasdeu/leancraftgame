open Top

structure FinTopology (n : Nat) where
  opens : Family n
  empty_mem : ∅ ∈ opens
  univ_mem : Finset.univ ∈ opens
  union_mem : ∀ U ∈ opens, ∀ V ∈ opens, U ∪ V ∈ opens
  inter_mem : ∀ U ∈ opens, ∀ V ∈ opens, U ∩ V ∈ opens

def mySierpinski : Family 2 := {∅, {1}, Finset.univ}

def IsCont {m n : Nat} (T : Family m) (S : Family n) (f : Fin m → Fin n) : Prop :=
  ∀ U ∈ T, Top.Ref.img f U ∈ S

def IsT2 {n : Nat} (T : Family n) : Prop :=
  ∀ x y : Fin n, x ≠ y → ∃ U ∈ T, ∃ V ∈ T, x ∈ U ∧ y ∈ V ∧ U ∩ V = ∅

def p : Fin 2 := 1
def x : Fin 2 := 0
def y : Fin 2 := 1

def f₂ : Fin 2 → Fin 2 := id

def q1 : Bool := false
