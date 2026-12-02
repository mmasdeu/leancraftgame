def IsMonoidHom {M N : Type} [Monoid M] [Monoid N] (f : M → N) : Prop :=
  (∀ x y : M, f (x * y) = f x * f y) ∧ f 1 = 1
statement comp_mul {M N P : Type*} [Monoid M] [Monoid N] [Monoid P] (f : M →* N) (g : N →* P) :
    ∀ x y : M, (g.comp f) (x * y) = (g.comp f) x * (g.comp f) y
def q1 : Bool := false
def q2 : Fin 4 := 1
