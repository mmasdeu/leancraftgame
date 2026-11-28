open Top

structure FinTopology (n : Nat) where
  opens : Family n
  empty : ∅ ∈ opens
  univ : Finset.univ ∈ opens
  inter : ∀ U V, U ∈ opens → V ∈ opens → U ∩ V ∈ opens
  union : ∀ U V, U ∈ opens → V ∈ opens → U ∪ V ∈ opens

def mySierpinski : Family 2 := {∅, {1}, {0, 1}}

def IsCont {m n : Nat} (T : Family m) (S : Family n) (f : Fin m → Fin n) : Prop :=
  ∀ V, V ∈ S → Top.Ref.pre f V ∈ T

def IsT2 {n : Nat} (T : Family n) : Prop :=
  ∀ x y : Fin n, x ≠ y → ∃ U V, U ∈ T ∧ V ∈ T ∧ x ∈ U ∧ y ∈ V ∧ Disjoint U V

def p : Fin 2 := 1
def x : Fin 2 := 1
def y : Fin 2 := 0

def f₂ : Fin 2 → Fin 2 := fun i => i

def q1 : Bool := false
