/-
# Functions on structures

A function can take structures as inputs and give a structure as its output.
Name it *inside* the name of the structure and you get **dot notation**:

```lean
structure Point where
  x : ℕ
  y : ℕ

namespace Point

def add (p q : Point) : Point := ⟨p.x + q.x, p.y + q.y⟩

end Point
```

* Inside `namespace Point`, `add` is really called `Point.add`, and for two
  points `p` and `q`, `p.add q` means `Point.add p q`.
* The result is built with `⟨ , ⟩`: first the new `x`, then the new `y`.

## Updating with `with`

```lean
def Point.up (p : Point) : Point := { p with y := p.y + 1 }
```

`{ p with y := e }` is a copy of `p` in which `y` is `e`; the new value may use
the old one. Every field you do not mention is copied.

## Extending a structure

```lean
structure Point3 extends Point where
  z : ℕ
```

A `Point3` has all the fields of a `Point`, plus `z`. The parent comes first in
the constructor: `Point3.mk ⟨1, 2⟩ 3` has `x = 1`, `y = 2`, `z = 3`. Read the
inherited fields directly, `q.x`; `{ q with z := 0 }` copies `x` and `y`.

Take care: natural numbers stop at zero, `3 - 5` is `0`.

## Your task

`Point` and `Run` (a point with the number of `steps` taken so far) are
declared for you. Write the four functions; the comments give examples.
-/
namespace L45

structure Point where
  x : ℕ
  y : ℕ

structure Run extends Point where
  steps : ℕ

namespace Point

-- add the two coordinates separately    (add ⟨1, 2⟩ ⟨3, 4⟩ is ⟨4, 6⟩)
def add (p q : Point) : Point := sorry

-- the squared distance: (difference of the x's)² plus (difference of the y's)²,
-- where a difference is never negative
--   (dist2 ⟨0, 0⟩ ⟨3, 4⟩ is 25, and so is dist2 ⟨3, 4⟩ ⟨0, 0⟩)
def dist2 (p q : Point) : ℕ := sorry

-- `n` more to the right: x grows by `n`, y stays     (moveRight ⟨3, 4⟩ 2 is ⟨5, 4⟩)
def moveRight (p : Point) (n : ℕ) : Point := sorry

end Point

-- move `k` to the right: x and steps both grow by `k`, y stays
--   (Run.move (Run.mk ⟨2, 3⟩ 7) 4 has x = 6, y = 3 and steps = 11)
def Run.move (r : Run) (k : ℕ) : Run := sorry

end L45
