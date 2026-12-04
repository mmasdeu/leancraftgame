/- Hidden test battery for Level Bounded, monotone, injective. -/
import LeanCraftGame.Referee
import LeanCraftGame.L24.Player

open L24

#no_sorry Bounded
#no_sorry NonDecreasing
#no_sorry Injective
#no_sorry Surjective
#level_start "Level Bounded, monotone, injective"

-- the worked example
#expect_true "Constant (fun _ => 3) is true" unfolding Constant :
  Constant (fun _ => (3 : ℤ))
#expect_false "Constant (fun n => n) is false" unfolding Constant :
  Constant (fun n => (n : ℤ))

-- bounded
#expect_false "Bounded (-n) is false (0, -1, -2, … falls forever: bounded means on both sides)" unfolding Bounded :
  Bounded (fun n => -(n : ℤ))
#expect_false "Bounded n is false (0, 1, 2, …)" unfolding Bounded :
  Bounded (fun n => (n : ℤ))
#expect_true "Bounded (1, -1, 1, -1, …) is true" unfolding Bounded :
  Bounded (fun n => if n % 2 = 0 then (1 : ℤ) else -1)
#expect_true "Bounded (a constant) is true" unfolding Bounded :
  Bounded (fun _ => (-5 : ℤ))

-- monotone
#expect_true "NonDecreasing (n / 2) is true (0, 0, 1, 1, 2, …)" unfolding NonDecreasing :
  NonDecreasing (fun n => (n : ℤ) / 2)
#expect_true "NonDecreasing (a constant) is true" unfolding NonDecreasing :
  NonDecreasing (fun _ => (3 : ℤ))
#expect_false "NonDecreasing (-n) is false (it is going down, not up)" unfolding NonDecreasing :
  NonDecreasing (fun n => -(n : ℤ))
#expect_false "NonDecreasing (0, 1, 2, 0, 0, …) is false (up at first, then it falls back)" unfolding NonDecreasing :
  NonDecreasing (fun n => if n < 3 then (n : ℤ) else 0)
#expect_false "NonDecreasing (0, 1, 0, 1, …) is false" unfolding NonDecreasing :
  NonDecreasing (fun n => ((n % 2 : ℕ) : ℤ))
#expect_true "NonDecreasing u implies u n ≤ u (n + 1)" unfolding NonDecreasing :
  ∀ u : ℕ → ℤ, NonDecreasing u → ∀ n, u n ≤ u (n + 1)

-- injective
#expect_true "Injective (n + 1) is true" unfolding Injective :
  Injective (fun n => n + 1)
#expect_false "Injective (n - 1) is false (0 and 1 both go to 0)" unfolding Injective :
  Injective (fun n => n - 1)
#expect_true "Injective (2 * n) is true" unfolding Injective :
  Injective (fun n => 2 * n)
#expect_false "Injective (fun _ => 0) is false" unfolding Injective :
  Injective (fun _ => 0)
-- swapping neighbours 0↔1, 2↔3, …
#expect_true "Injective (swap neighbours: 1, 0, 3, 2, …) is true" unfolding Injective :
  Injective (fun n => if n % 2 = 0 then n + 1 else n - 1)
#expect_true "Injective f fails as soon as two different inputs collide" unfolding Injective :
  ∀ f : ℕ → ℕ, ∀ a b, a ≠ b → f a = f b → ¬ Injective f

-- surjective
#expect_false "Surjective (n + 1) is false (nothing is sent to 0)" unfolding Surjective :
  Surjective (fun n => n + 1)
#expect_true "Surjective (n - 1) is true (y is hit by y + 1)" unfolding Surjective :
  Surjective (fun n => n - 1)
#expect_false "Surjective (n % 3) is false (3 is never hit)" unfolding Surjective :
  Surjective (fun n => n % 3)
#expect_false "Surjective (2 * n) is false (1 is never hit)" unfolding Surjective :
  Surjective (fun n => 2 * n)

#level_report
