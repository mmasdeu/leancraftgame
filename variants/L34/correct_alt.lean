open Polynomial

def I : Ideal ℤ := Ideal.span {-12}

def p : ℤ[X] := X ^ 2 + 1
def q : ℤ[X] := 0

statement roots_le : ∀ {R : Type*} [CommRing R] [IsDomain R] (f : Polynomial R),
    Multiset.card f.roots ≤ f.natDegree

def q1 : Fin 4 := 0
def q2 : Fin 4 := 0
def q3 : Fin 3 := 2
def q4 : Fin 4 := 2
