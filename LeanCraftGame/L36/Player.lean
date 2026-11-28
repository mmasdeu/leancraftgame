/-
# Endomorphisms, matrices, dimension

*Noor wants a classic theorem stated with every hypothesis it needs: an endomorphism of a
finite-dimensional complex vector space has an eigenvalue. Then the quarter turn of
{{level:linear-maps}} as a matrix.*

## Endomorphisms

A linear map from a space to itself is an **endomorphism**. Mathlib's type for them:

```lean
abbrev Module.End (R : Type*) (M : Type*) [Semiring R] [AddCommMonoid M] [Module R M] :=
  M →ₗ[R] M
```

`abbrev` is a `def` that Lean unfolds freely. The eigen-vocabulary, for
`f : Module.End K V`:

```lean
Module.End.eigenspace f μ : Submodule K V     -- {x | f x = μ • x}
Module.End.HasEigenvector f μ x : Prop        -- x ∈ eigenspace f μ ∧ x ≠ 0
Module.End.HasEigenvalue f μ : Prop           -- eigenspace f μ ≠ ⊥
```

With `f : Module.End K V`, the dot notation `f.HasEigenvalue μ` works too.

## Hypotheses that are classes

Some hypotheses about a space are written as instance binders, although they are plain
propositions:

* `[FiniteDimensional K V]`: `V` has a finite basis over `K`.
* `[Nontrivial V]`: `V` has two different elements.

A statement about "a complex vector space" starts with the type and its structure,
`{V : Type*} [AddCommGroup V] [Module ℂ V]`, and then lists the hypotheses on `V`.

## Matrices

`Matrix m n R` is the type of matrices with rows indexed by `m`, columns by `n`, and
entries in `R`. A matrix is a function of two indices: `M i j` is the entry in row `i`,
column `j`, both counted from 0. The notation `!![a, b; c, d]` lists the rows, separated
by `;`.

* `A * B` is the product, `A ^ n` a power, and `1` the identity matrix.
* `A.mulVec v` (written `A *ᵥ v` after `open Matrix`) multiplies `A` by the column
  vector `v : Fin 2 → ℚ`. For example `!![1, 2; 3, 4].mulVec ![1, 0] = ![1, 3]`.

## Dimension

`Module.finrank K V : ℕ` is the dimension of `V` over `K`. The plane `Fin 2 → ℚ` has
`finrank` 2. Like `Nat.card`, it is a natural number, so it has a value on every space.

:::more `Module.End K V` is a ring
Endomorphisms can be added and composed, and `Module.End K V` is a ring with
`f * g = f ∘ g`: `Module.End.mul_apply` says `(f * g) x = f (g x)`, so `g` acts first,
as for permutations. `f ^ n` is the `n`-th iterate, and `1` is the identity map.
:::

:::more Matrices are functions
`Matrix m n R` is by definition `m → n → R`, so `M i j` is function application.
`!![a, b; c, d]` is `Matrix.of ![![a, b], ![c, d]]`. `Matrix.toLin'` turns a matrix into
the linear map `v ↦ A *ᵥ v` on `n → R`, and `LinearMap.toMatrix'` goes back. In both,
column `j` of `A` is the image of the `j`-th basis vector.
:::

:::more `finrank` and `FiniteDimensional`
`Module.finrank` is the natural-number shadow of `Module.rank`, which is a cardinal and
can be infinite. Lemmas about `finrank` usually assume `[FiniteDimensional K V]`; read the
hypotheses before you trust a dimension count. `Module.finrank_of_not_finite` says what
happens without it.
:::

## Your task

1. `exists_eig`: state *every endomorphism of a finite-dimensional complex vector space
   has an eigenvalue*, with every hypothesis it needs. After `{V : Type*}` and its two
   structure instances, the hypotheses may come in any order.
2. `rotM`: the matrix of the counterclockwise quarter turn, which sends `![1, 0]` to
   `![0, 1]` and `![0, 1]` to `![-1, 0]`.
3. Answer the questions below the lesson.
-/
import Mathlib.LinearAlgebra.Eigenspace.Triangularizable
import Mathlib.Analysis.Complex.Polynomial.Basic
import Mathlib.LinearAlgebra.Matrix.ToLin

namespace L36

statement exists_eig : sorry

def rotM : Matrix (Fin 2) (Fin 2) ℚ := sorry

def q1 : Fin 4 := sorry
def q2 : Bool := sorry
def q3 : Bool := sorry
def q4 : Bool := sorry

end L36
