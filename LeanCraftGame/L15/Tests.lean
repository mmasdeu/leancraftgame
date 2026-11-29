/- Hidden test battery: Audit: Sam's definitions. -/
import LeanCraftGame.Referee
import LeanCraftGame.L15.Player

namespace L15Ref
def ConvergesTo (u : ℕ → ℝ) (a : ℝ) : Prop := ∀ ε > 0, ∃ N, ∀ n ≥ N, |u n - a| < ε
def ConvergesA (u : ℕ → ℝ) (a : ℝ) : Prop := ∀ ε, ∃ N, ∀ n ≥ N, |u n - a| < ε
def ConvergesB (u : ℕ → ℝ) (a : ℝ) : Prop := ∀ ε > 0, ∃ n, |u n - a| < ε
def ConvergesC (u : ℕ → ℝ) (a : ℝ) : Prop := ∀ ε > 0, ∃ N : ℝ, ∀ n : ℕ, N ≤ n → |u n - a| ≤ ε
def SomePositive (u : ℕ → ℝ) : Prop := ∃ n > 0, u n > 0
def BoundedAbove (f : ℝ → ℝ) : Prop := ∀ x, ∃ M, f x ≤ M
end L15Ref

#no_sorry L15.q1
#no_sorry L15.q2
#no_sorry L15.q3
#no_sorry L15.q4
#no_sorry L15.q5
#no_sorry L15.seqA
#no_sorry L15.limA
#no_sorry L15.seqB
#no_sorry L15.limB
#no_sorry L15.seqC
#no_sorry L15.limC
#no_sorry L15.seqD
#no_sorry L15.funE
#level_start "Audit: Sam's definitions"

#expect_choice "Question 1: ConvergesA" : L15.q1 = 0
#expect_choice "Question 2: ConvergesB" : L15.q2 = 1
#expect_choice "Question 3: ConvergesC" : L15.q3 = 2
#expect_choice "Question 4: SomePositive" : L15.q4 = 0
#expect_choice "Question 5: BoundedAbove" : L15.q5 = 1

-- Each example is checked against the verdict given for its definition (none for "correct"),
-- in two halves: the example has (too strong) or lacks (too weak) the property, and Sam's
-- definition gets it wrong.
#expect_true "ConvergesA: your example has the property, or lacks it, as your verdict says" unfolding L15.q1 L15.seqA L15.limA L15Ref.ConvergesTo :
  (L15.q1 = 0 → L15Ref.ConvergesTo L15.seqA L15.limA) ∧ (L15.q1 = 1 → ¬ L15Ref.ConvergesTo L15.seqA L15.limA)
#expect_true "ConvergesA: Sam's definition gets your example wrong" unfolding L15.q1 L15.seqA L15.limA L15Ref.ConvergesA :
  (L15.q1 = 0 → ¬ L15Ref.ConvergesA L15.seqA L15.limA) ∧ (L15.q1 = 1 → L15Ref.ConvergesA L15.seqA L15.limA)
#expect_true "ConvergesB: your example has the property, or lacks it, as your verdict says" unfolding L15.q2 L15.seqB L15.limB L15Ref.ConvergesTo :
  (L15.q2 = 0 → L15Ref.ConvergesTo L15.seqB L15.limB) ∧ (L15.q2 = 1 → ¬ L15Ref.ConvergesTo L15.seqB L15.limB)
#expect_true "ConvergesB: Sam's definition gets your example wrong" unfolding L15.q2 L15.seqB L15.limB L15Ref.ConvergesB :
  (L15.q2 = 0 → ¬ L15Ref.ConvergesB L15.seqB L15.limB) ∧ (L15.q2 = 1 → L15Ref.ConvergesB L15.seqB L15.limB)
#expect_true "ConvergesC: your example has the property, or lacks it, as your verdict says" unfolding L15.q3 L15.seqC L15.limC L15Ref.ConvergesTo :
  (L15.q3 = 0 → L15Ref.ConvergesTo L15.seqC L15.limC) ∧ (L15.q3 = 1 → ¬ L15Ref.ConvergesTo L15.seqC L15.limC)
#expect_true "ConvergesC: Sam's definition gets your example wrong" unfolding L15.q3 L15.seqC L15.limC L15Ref.ConvergesC :
  (L15.q3 = 0 → ¬ L15Ref.ConvergesC L15.seqC L15.limC) ∧ (L15.q3 = 1 → L15Ref.ConvergesC L15.seqC L15.limC)
#expect_true "SomePositive: your example has the property, or lacks it, as your verdict says" unfolding L15.q4 L15.seqD :
  (L15.q4 = 0 → (∃ n, L15.seqD n > 0)) ∧ (L15.q4 = 1 → ¬ (∃ n, L15.seqD n > 0))
#expect_true "SomePositive: Sam's definition gets your example wrong" unfolding L15.q4 L15.seqD L15Ref.SomePositive :
  (L15.q4 = 0 → ¬ L15Ref.SomePositive L15.seqD) ∧ (L15.q4 = 1 → L15Ref.SomePositive L15.seqD)
#expect_true "BoundedAbove: your example has the property, or lacks it, as your verdict says" unfolding L15.q5 L15.funE :
  (L15.q5 = 0 → (∃ M, ∀ x, L15.funE x ≤ M)) ∧ (L15.q5 = 1 → ¬ (∃ M, ∀ x, L15.funE x ≤ M))
#expect_true "BoundedAbove: Sam's definition gets your example wrong" unfolding L15.q5 L15.funE L15Ref.BoundedAbove :
  (L15.q5 = 0 → ¬ L15Ref.BoundedAbove L15.funE) ∧ (L15.q5 = 1 → L15Ref.BoundedAbove L15.funE)

#level_report
