def IsMonoidHom {M N : Type} [Monoid M] [Monoid N] (f : M → N) : Prop :=
  f 1 = 1 ∧ (∀ a b, f (a * b) = f a * f b) ∧ Function.Injective f
statement comp_mul {M N P : Type} [Monoid M] [Monoid N] [Monoid P] (f : M →* N) (g : N →* P)
    (a b : M) : (g.comp f) (a * b) = (g.comp f) a * (g.comp f) b
def q1 : Bool := false
def q2 : Fin 4 := 1
