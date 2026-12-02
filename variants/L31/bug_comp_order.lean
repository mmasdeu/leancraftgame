def IsMonoidHom {M N : Type} [Monoid M] [Monoid N] (f : M → N) : Prop :=
  f 1 = 1 ∧ ∀ a b, f (a * b) = f a * f b
statement comp_mul {M N P : Type} [Monoid M] [Monoid N] [Monoid P] (f : M →* N) (g : N →* P)
    (a b : M) : (f.comp g) (a * b) = (f.comp g) a * (f.comp g) b
def q1 : Bool := false
def q2 : Fin 4 := 1
