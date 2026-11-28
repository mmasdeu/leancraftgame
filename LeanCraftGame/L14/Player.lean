/-
# Be the referee

*Everyone at the Annex writes convergence from memory, and not always right. Would the
referee's tests catch them? This time you write the tests, and the referee tries to slip
wrong definitions past them.*

The right definition, for limit `0`:

```lean
def ConvergesTo0 (s : ℕ → ℝ) : Prop := ∀ ε > 0, ∃ N, ∀ n ≥ N, |s n| < ε
```

Your test suite is four sequences: two that converge to 0 (`good₁`, `good₂`) and two that
don't (`bad₁`, `bad₂`).

The referee first checks your labels. Then it brings out the **mutants**: hidden wrong
definitions of convergence, the kind people write from memory. A mutant is caught when it
rejects a `good` sequence or accepts a `bad` one. A mutant that gets all four right
survives. This is *mutation testing*, and it's how this game's tests were chosen.

## Choosing good tests

Obvious examples like `fun _ ↦ 0` and `fun n ↦ n` catch little. Aim at the boundary:

* a sequence that converges even though it lacks a property people confuse with
  convergence (it isn't monotone, or isn't always positive);
* a sequence that doesn't converge even though it has such a property (it keeps coming
  back near `0`, or stays small, or has every term below every `ε > 0` without coming
  close to `0`: think about signs).

The referee computes, so use sequences that are eventually constant or alternate, like
Sam's `late` and `blink` from {{level:convergence}} (`fun n ↦ if n < 5 then 7 else 0` and
`fun n ↦ if n % 2 = 0 then 0 else 1`), with small numbers (`1`, `2`, `1/2`, `-1`). Write
them out in full: the template doesn't know `late` and `blink`.

## Your task

Fill in the four sequences so that every mutant is caught. The report says how many
mutants there are. A ❌ on a mutant means the referee proved that your four sequences
can't tell it apart from the right definition, and it shows that mutant. The run stops
at the first mutant your tests miss, so fix that one and run again.

:::more Mutation testing
A test suite is only as good as the wrong programs it rejects. Mutation testing makes
small changes to the right code (drop a hypothesis, swap two quantifiers, flip `<` and
`≤`) and checks that some test fails on each. The same idea audits a formalization: write
the likely wrong versions of a definition and ask which of your examples tells them
apart. A definition with no example that separates it from a plausible mutant has not
really been checked.
:::

:::more Sanity checks in your own Lean
In your own files, test a new definition on examples before stating theorems with it:
`example : ConvergesTo0 (fun _ ↦ 0) := by …` and `example : ¬ ConvergesTo0 (fun _ ↦ 1) :=
by …`. Two kinds help. A **sanity check** is a statement that should hold (it catches a
definition that is too strong), an **anti-theorem** one that should fail (it catches a
definition that is too weak). For finite or numerical facts, `decide` and `norm_num`
often close them at once.
:::
-/
namespace L14

def ConvergesTo0 (s : ℕ → ℝ) : Prop := ∀ ε > 0, ∃ N, ∀ n ≥ N, |s n| < ε

-- two sequences that converge to 0
def good₁ : ℕ → ℝ := sorry
def good₂ : ℕ → ℝ := sorry

-- two sequences that don't
def bad₁ : ℕ → ℝ := sorry
def bad₂ : ℕ → ℝ := sorry

end L14
