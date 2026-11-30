open Polynomial

def I : Ideal ℤ := Ideal.span {12}

def p : ℤ[X] := 0
def q : ℤ[X] := X

statement roots_le {R : Type*} [CommRing R] [IsDomain R] (p : R[X]) :
    p.roots.card ≤ p.natDegree + 1

def q1 : Fin 4 := 0
def q2 : Fin 4 := 0
def q3 : Fin 3 := 2
def q4 : Fin 4 := 2
