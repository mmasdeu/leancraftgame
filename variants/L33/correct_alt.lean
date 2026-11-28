statement cauchy : ∀ {G : Type*} [Group G] [Finite G] {p : ℕ}, p ∣ Nat.card G → Nat.Prime p →
    ∃ x : G, orderOf x = p

def σ : Equiv.Perm (Fin 3) := Equiv.swap 1 2 * Equiv.swap 0 1

def q1 : Fin 4 := 0
def q2 : Fin 3 := 1
def q3 : Bool := false
def q4 : Bool := false
