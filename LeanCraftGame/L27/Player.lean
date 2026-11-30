/-
# Structures

*A new project: the library needs objects of its own. Noor starts with two: the points of
the standard triangle, and the Gaussian integers `a + bi`. The Gaussian integers come back
later in this world.*

A **structure** bundles data together:

```lean
structure Point where
  x : ℝ
  y : ℝ
  z : ℝ
```

A `Point` has three **fields**. You can build one in three ways:

```lean
def p : Point := ⟨1, 2, 3⟩                    -- anonymous constructor: fields in order
def q : Point := Point.mk 1 2 3               -- the constructor `Point.mk`
def r : Point := { x := 1, y := 2, z := 3 }   -- field names: order does not matter
```

Type `⟨ ⟩` as `\<` and `\>`. `p.x` is the field `x` of `p`, here `1`.

## Dot notation

A function declared in the namespace `Point` can be called with a dot:

```lean
def Point.add (a b : Point) : Point := ⟨a.x + b.x, a.y + b.y, a.z + b.z⟩
-- `p.add q` means `Point.add p q`
```

## Fields that are propositions

A field can also be a property of the earlier fields:

```lean
structure PosPoint where
  x : ℝ
  y : ℝ
  x_pos : 0 < x
```

To build a `PosPoint` you give the numbers and a proof of `0 < x`. So the Prop fields
decide which data are allowed in. Leave one out and unwanted points get in.

## Attributes

A line like `@[simp]` or `@[ext]` before a declaration is an **attribute**: it asks Lean to
do something extra with the declaration. `@[ext]` is for *extensionality*:

```lean
@[ext] structure Point where
  x : ℝ
  y : ℝ
  z : ℝ
```

## Gaussian integers

`ℤ` (type `\Z`) is the type of integers. A Gaussian integer `a + bi`, with `a, b ∈ ℤ`
and `i² = -1`, is stored as its two parts: `⟨3, 4⟩ : GaussInt` is `3 + 4i`.

## Your task

1. Finish `StandardTwoSimplex`: the points `(x, y, z)` of ℝ³ with nonnegative coordinates
   that add up to 1. Keep `x`, `y`, `z` as the first three fields, and name the others as you
   like.
2. `GaussInt.mul`: the product of two Gaussian integers. No formula is given: work it out.
3. `GaussInt.norm`: the norm `a² + b²` of `a + bi`.
4. Answer the question.

:::more What `structure` generates
`structure Point` declares the type `Point`, the constructor `Point.mk : ℝ → ℝ → ℝ → Point`
and one projection per field, `Point.x : Point → ℝ` and so on. Eta holds by definition:
`⟨p.x, p.y, p.z⟩` and `p` are the same term to Lean. `#print Point` shows the fields, and
`#check @Point.mk` the constructor's type.
:::

:::more Structure, subtype or `∃`?
A structure with a Prop field, a subtype `{p : ℝ × ℝ × ℝ // 0 ≤ p.1 ∧ …}` ({{level:subtypes}})
and a predicate `InSimplex : ℝ × ℝ × ℝ → Prop` all describe the same points. Use a
structure for a new kind of object with named fields, a subtype for "the elements of an
existing type with a property", and a predicate when the property is what you will state
things about. `∃ x, P x` is a proposition: it forgets which `x`.
:::

:::more Mathlib's Gaussian integers
Mathlib's `GaussianInt` is `ℤ√-1`, that is `Zsqrtd (-1)`: the numbers `a + b√d` with
`d = -1`, with fields `re` and `im` like yours. It is a commutative ring, and in fact a
Euclidean domain, so all of Mathlib's ring theory applies to it.
:::
-/
import Mathlib.Tactic

namespace L27

-- the points with nonnegative coordinates whose sum is 1
structure StandardTwoSimplex where
  x : ℝ
  y : ℝ
  z : ℝ
  -- your fields here

-- a + bi, stored as ⟨a, b⟩
@[ext] structure GaussInt where
  re : ℤ
  im : ℤ

-- the product of two Gaussian integers
def GaussInt.mul (z w : GaussInt) : GaussInt := sorry

-- the norm a² + b² of a + bi
def GaussInt.norm (z : GaussInt) : ℤ := sorry

-- Question 1
def q1 : Fin 4 := sorry

end L27
