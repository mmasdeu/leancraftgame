/- Hidden test battery: Finding lemmas. -/
import LeanCraftGame.Referee
import LeanCraftGame.L6.Player

#no_sorry L6.fact1
#no_sorry L6.fact2
#no_sorry L6.fact3
#no_sorry L6.fact4
#no_sorry L6.fact5
#no_sorry L6.q1
#no_sorry L6.q2
#level_start "Finding lemmas"

#expect_choice "Question 1: what `mul_le_mul_of_nonneg_left` says" : L6.q1 = 1
#expect_choice "Question 2: what `Nat.le_of_dvd` says" : L6.q2 = 3
#expect_type "fact1: in ℕ, a ∣ b and b ∣ a give a = b" :
  L6.fact1 : ∀ {a b : ℕ}, a ∣ b → b ∣ a → a = b
#expect_type "fact2: a prime is at least 2" :
  L6.fact2 : ∀ {p : ℕ}, p.Prime → 2 ≤ p
#expect_type "fact3: a < b and b ≤ c give a < c" :
  L6.fact3 : ∀ {a b c : ℝ}, a < b → b ≤ c → a < c
#expect_type "fact4: for 0 < c, a / c ≤ b ↔ a ≤ b * c" :
  L6.fact4 : ∀ {a b c : ℝ}, 0 < c → (a / c ≤ b ↔ a ≤ b * c)
#expect_type "fact5: |a - b| = |b - a|" :
  L6.fact5 : ∀ a b : ℝ, |a - b| = |b - a|

#level_report
