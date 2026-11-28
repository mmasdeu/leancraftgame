/-
# Audit: Sam's definitions

*Before the Logic project closes, Noor goes through Sam's notebook. Five definitions,
written from memory, are in the editor. Each compiles. Some are wrong, and Sam asks for
one example per wrong definition, "so I can see it fail".*

A definition is **too strong** when it rejects something it should accept, and **too
weak** when it accepts something it should reject. Otherwise it is **correct**: it says
the intended thing, even if it is written differently from the textbook. One
example shows that a definition is wrong. No example shows that one is right: for that,
compare it with the intended one piece by piece.

## Your task

Read Sam's definitions in the editor (don't change them). For each one:

1. answer its question below the lesson: too strong, too weak, or correct;
2. if it is wrong, fill in its example:
   * too strong: an object that has the property, which Sam's definition rejects;
   * too weak: an object without the property, which Sam's definition accepts.

For a definition you judge correct, the example is not checked: leave any value of the
right type there, such as `fun _ ↦ 0` or `0`.

The referee checks both halves of each example: that the object really has (or lacks)
the property, and that Sam's definition gets it wrong. Use eventually constant or
alternating sequences and small numbers, so that it can compute. Sam's `late` and
`blink` from {{level:convergence}} are worth a look.

:::more Two-sided tests
A definition is checked from two sides. Sanity theorems (examples that must satisfy it)
catch a definition that is too strong. Anti-theorems (examples that must fail it) catch
one that is too weak. A definition can pass every sanity theorem and still be useless:
`∀ ε, …` without `ε > 0` rejects everything, and `∃ n, …` in place of `∃ N, ∀ n ≥ N, …`
accepts far too much. An audit needs both kinds.
:::

:::more Unfolding by hand
In your own Lean, `#print ConvergesA` shows a definition as Lean stored it, with every
binder and coercion (`↑n` when a natural number meets a real). In a proof, `unfold
ConvergesA` or `simp only [ConvergesA]` replaces the name by its body, which is how you
compare two definitions line by line.
:::
-/
namespace L15

-- Sam's code (don't edit)

-- u converges to a
def ConvergesA (u : ℕ → ℝ) (a : ℝ) : Prop := ∀ ε, ∃ N, ∀ n ≥ N, |u n - a| < ε

-- u converges to a
def ConvergesB (u : ℕ → ℝ) (a : ℝ) : Prop := ∀ ε > 0, ∃ n, |u n - a| < ε

-- u converges to a
def ConvergesC (u : ℕ → ℝ) (a : ℝ) : Prop := ∀ ε > 0, ∃ N : ℝ, ∀ n : ℕ, N ≤ n → |u n - a| ≤ ε

-- some term of u is positive
def SomePositive (u : ℕ → ℝ) : Prop := ∃ n > 0, u n > 0

-- f is bounded above
def BoundedAbove (f : ℝ → ℝ) : Prop := ∀ x, ∃ M, f x ≤ M

-- Your verdicts: 0 = too strong, 1 = too weak, 2 = correct

def q1 : Fin 3 := sorry
def q2 : Fin 3 := sorry
def q3 : Fin 3 := sorry
def q4 : Fin 3 := sorry
def q5 : Fin 3 := sorry

-- Your examples

def seqA : ℕ → ℝ := sorry
def limA : ℝ := sorry

def seqB : ℕ → ℝ := sorry
def limB : ℝ := sorry

def seqC : ℕ → ℝ := sorry
def limC : ℝ := sorry

def seqD : ℕ → ℝ := sorry

def funE : ℝ → ℝ := sorry

end L15
