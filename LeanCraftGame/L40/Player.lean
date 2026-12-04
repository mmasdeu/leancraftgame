/-
# Continuity, Cauchy sequences, subsequences

"Limits" gave you the shape `∀ ε > 0, ∃ N, …`. Three more sentences use the
same ingredients, but compare different things.

```lean
-- the worked example: u converges to a
def ConvergesTo (u : ℕ → ℝ) (a : ℝ) : Prop := ∀ ε > 0, ∃ N, ∀ n ≥ N, |u n - a| < ε
```

* **Continuity.** A real function `f : ℝ → ℝ` is continuous at `a` when for every
  `ε > 0` there is a `δ` (type `\delta`) such that every `x` with `|x - a| < δ`
  has `|f x - f a| < ε`. We split it in two: `IsDeltaFor f a ε δ` says "`δ` is a
  good choice for this `ε`", and `ContAt f a` asks for one for every `ε`.
* **Cauchy sequence.** The terms crowd together: for every `ε > 0` there is an
  `N` such that any two terms from `N` on are within `ε` of *each other*.
* **Subsequence.** A function `φ : ℕ → ℕ` with `φ 0 < φ 1 < φ 2 < …` picks the
  terms `u (φ 0), u (φ 1), …` (`φ n = 2 * n` keeps `0, 0, 0, …` out of
  `0, 1, 0, 1, …`). `IsSubseqLimit u φ a` says that `φ` increases and that
  *this* sequence, `fun n => u (φ n)`, converges to `a`.

## What can go wrong

* `δ` must be positive (nothing is within distance `0`), and `<` is not `≤`.
* The distance is `|x - a|`, not `|x|`; and `f x` is compared with `f a`.
* In `ε`-`δ`, the `δ` comes after `ε`; `ε` ranges over positive numbers only.
* "Any two terms": `m` and `n` are both `≥ N`, with `∀`. The first terms never
  matter.
* `φ` must be *strictly* increasing, and it is `u ∘ φ` that converges, not `u`.

## Your task

`ConvergesTo` is done. Define the other four.
-/
namespace L40

-- u converges to a (already done)
def ConvergesTo (u : ℕ → ℝ) (a : ℝ) : Prop := ∀ ε > 0, ∃ N, ∀ n ≥ N, |u n - a| < ε

-- δ is a good choice for ε at a: δ > 0, and every x within δ of a
-- has f x within ε of f a
def IsDeltaFor (f : ℝ → ℝ) (a ε δ : ℝ) : Prop := sorry

-- f is continuous at a: for every ε > 0 some δ is a good choice
def ContAt (f : ℝ → ℝ) (a : ℝ) : Prop := sorry

-- u is a Cauchy sequence: for every ε > 0, from some index N on,
-- any two terms are within ε of each other
def IsCauchy (u : ℕ → ℝ) : Prop := sorry

-- φ is strictly increasing, and the sequence u (φ 0), u (φ 1), … converges to a
def IsSubseqLimit (u : ℕ → ℝ) (φ : ℕ → ℕ) (a : ℝ) : Prop := sorry

end L40
