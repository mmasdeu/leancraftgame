/-
# Audit: true for the wrong reason

*The Prover's new file compiles, every theorem in it has a proof, and the Prover wants it in
the Annex library by Friday. Noor asks you to read the statements first.*

## Two questions, not one

An audit asks two things about each theorem.

1. **Is it proved?** `#print axioms thm` lists the axioms the proof rests on, through every
   lemma it uses ({{level:reading-a-file}}). An ordinary Mathlib proof uses at most
   `propext`, `Classical.choice` and `Quot.sound`. `sorryAx` means a `sorry` somewhere down
   the line. An axiom with `native_decide` in its name means the proof ran compiled code and
   trusted its answer: the kernel never checked it, and Mathlib doesn't accept it.
2. **Does the statement say what the claim says?** Lean checks the proof against the
   statement you wrote, never against the one you meant. A clean axiom list says nothing
   about this second question.

## The auditor's checklist

* **Can the hypotheses hold?** Find values that satisfy all of them. If none exist, the
  theorem is true and says nothing.
* **What did Lean read?** With `set_option autoImplicit true`, a name nobody declared
  becomes a variable, and Lean picks its type ({{level:error-messages}}). `#check @thm`
  shows every binder with its type.
* **Which quantifier comes first?** ({{level:negation}})
* **Junk values.** Does the statement still say the claim in the cases the claim is about,
  and is it true for a silly reason in the others? ({{level:junk-values}})
* **Numerals and casts.** Which type does each number get? ({{level:numbers-casts}})
* **Ranges.** Which numbers does the `Finset` contain, exactly? ({{level:finset}})

## The Prover's file

Each theorem comes after the claim it's meant to state.

```lean
set_option autoImplicit true

-- A. If 0 < x < 1, then x² < x.
theorem ai_A (x : ℝ) (h₁ : 0 < x) (h₂ : x < 0) : x ^ 2 < x := by linarith

-- B. A function continuous on [0, 1] is bounded there.
theorem ai_B (f : ℝ → ℝ) (hf : ContinuousOn f (Set.Icc 0 1)) :
    ∀ x ∈ Set.Icc 0 1, ∃ M, |f x| ≤ M :=
  fun x _ => ⟨|f x|, le_rfl⟩

-- C. At a local minimum, the derivative is zero (Fermat).
theorem ai_C (f : ℝ → ℝ) (a : ℝ) (h : IsLocalMin f a) : deriv f a = 0 :=
  h.deriv_eq_zero

-- D. A function whose derivative is zero everywhere is constant.
theorem ai_D (f : ℝ → ℝ) (h : ∀ x, deriv f x = 0) : ∀ x y, f x = f y :=
  const_of_deriv_zero f h      -- a lemma from the Prover's other file

-- E. For x ≥ 1, √x ≤ x.
theorem ai_E (x : ℝ) (hx : 1 ≤ x) : x ^ (1/2) ≤ x := by simpa using hx

-- F. Every even number from 4 to 100 is a sum of two primes.
theorem ai_F : ∀ n ∈ Finset.range 100, 4 ≤ n → Even n →
    ∃ p < n, Nat.Prime p ∧ Nat.Prime (n - p) := by native_decide

-- G. Halving a positive real number makes it smaller.
theorem ai_G (h : 0 < x) : x / 2 < x := by omega

-- H. For every real x, √(x²) = |x|.
theorem ai_H (x : ℝ) : √(x ^ 2) = |x| := Real.sqrt_sq_eq_abs x

-- I. The sum of the first n odd numbers is n².
theorem ai_I (n : ℕ) : ∑ i ∈ Finset.range n, (2 * i + 1) = n ^ 2 := by
  induction n with
  | zero => rfl
  | succ n ih => rw [Finset.sum_range_succ, ih]; ring
```

`Set.Icc 0 1` is the closed interval [0, 1], and `ContinuousOn f S` says `f` is continuous
on `S`. `IsLocalMin f a` says that `f x ≥ f a` for every `x` near `a`. `deriv f x` is the
derivative of `f` at `x` ({{level:derivatives}}).

Noor ran `#print axioms` on all nine:

```lean
'ai_A' depends on axioms: [propext, Classical.choice, Quot.sound]
'ai_B' depends on axioms: [propext, Classical.choice, Quot.sound]
'ai_C' depends on axioms: [propext, Classical.choice, Quot.sound]
'ai_D' depends on axioms: [propext, sorryAx, Classical.choice, Quot.sound]
'ai_E' depends on axioms: [propext, Classical.choice, Quot.sound]
'ai_F' depends on axioms: [propext, Classical.choice, Quot.sound,
  ai_F._native.native_decide.ax_1_1]
'ai_G' depends on axioms: [propext, Quot.sound]
'ai_H' depends on axioms: [propext, Classical.choice, Quot.sound]
'ai_I' depends on axioms: [propext, Classical.choice, Quot.sound]
```

## Your task

1. Answer the questions below the lesson: for each theorem, does the statement say what its
   claim says? Then: which proofs go back to the Prover?
2. `BoundedOn f S`: "`f` is bounded on the set `S`", the conclusion `ai_B` should have had.
   The referee tries it on functions and sets it knows.
3. `missed`: an even number the claim of `ai_F` covers but the theorem doesn't.

:::more Testing satisfiability
Before you trust a theorem with hypotheses, instantiate them. An `example` with concrete
values asks Lean whether they satisfy every hypothesis:

```lean
example : (0 : ℝ) < 1/2 ∧ (1/2 : ℝ) < 1 := by norm_num
```

If you can't find values, try to prove that none exist, with the hypotheses as assumptions
and `False` as the goal. A theorem whose hypotheses can never hold is true, and useless.
There is one honest exception: a statement of the form "these hypotheses never hold
together" (its conclusion is `False`) is meant to be vacuous.
:::

:::more Read the full signature
`#check thm` prints the statement as written. `#check @thm` also shows the implicit
binders, the ones `autoImplicit` added included, with their types:

```lean
#check @ai_G      -- shows the binder Lean added for x, with its type
```

Mathlib sets `autoImplicit` to false, so an undeclared name is an error there. An AI's
file that sets it to true, or a project whose `lakefile` does, deserves this check on
every theorem.
:::

:::more What `#print axioms` can and can't show
It follows every constant a proof uses and reports the axioms at the bottom. It catches a
`sorry` hidden in another file, and a `native_decide` anywhere. It can't catch an `axiom`
declaration with an innocent name, except by listing it: read every name that isn't one of
the usual three. And it never looks at the statement.
:::
-/
import Mathlib.Analysis.SpecialFunctions.Pow.Real

namespace L42

def BoundedOn (f : ℝ → ℝ) (S : Set ℝ) : Prop :=
  sorry

def missed : ℕ := sorry

def q1 : Bool := sorry
def q2 : Bool := sorry
def q3 : Bool := sorry
def q4 : Bool := sorry
def q5 : Bool := sorry
def q6 : Bool := sorry
def q7 : Fin 4 := sorry
def q8 : Bool := sorry
def q9 : Bool := sorry
def q10 : Fin 4 := sorry

end L42
