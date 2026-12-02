/- Hidden test battery for the level "Fintype, DecidableEq and pigeonhole". -/
import LeanCraftGame.Referee
import LeanCraftGame.L26.Player

open L26

#no_sorry numValues
#no_sorry Collides
#no_sorry pigeonhole
#no_sorry q1
#level_start "Fintype, DecidableEq and pigeonhole"

#expect_true "i ↦ (i is even) takes 2 values on Fin 4" unfolding numValues :
  numValues (fun i : Fin 4 => decide (i.val % 2 = 0)) = 2
#expect_true "the identity of Fin 3 takes 3 values" unfolding numValues :
  numValues (id : Fin 3 → Fin 3) = 3
#expect_type "numValues works for maps Fin 5 → ℕ" :
  numValues (fun i : Fin 5 => (i : ℕ) % 2) : ℕ
#expect_type "numValues works for any finite α and any β with decidable equality" :
  (fun {α β : Type} [Fintype α] [DecidableEq β] (f : α → β) => numValues f) :
    ∀ {α β : Type} [Fintype α] [DecidableEq β], (α → β) → ℕ
#expect_false "the identity of Fin 3 collides" unfolding Collides : Collides (id : Fin 3 → Fin 3)
#expect_false "a constant map Fin 1 → Fin 2 collides" unfolding Collides :
  Collides (fun _ : Fin 1 => (0 : Fin 2))
#expect_true "Fintype.card (Bool → Fin 3) = 9" : Fintype.card (Bool → Fin 3) = 9
#expect_true "a constant map Fin 3 → Fin 2 collides" unfolding Collides :
  Collides (fun _ : Fin 3 => (0 : Fin 2))
#expect_true "n ↦ n % 3 collides on ℕ" unfolding Collides : Collides (fun n : ℕ => n % 3)
#expect_false "n ↦ n + 1 collides on ℕ" unfolding Collides : Collides (fun n : ℕ => n + 1)
#expect_false "with ≤, pigeonhole holds for the maps Bool → Bool" :
  Fintype.card Bool ≤ Fintype.card Bool → ∀ f : Bool → Bool, ∃ x y, x ≠ y ∧ f x = f y
#expect_equiv "pigeonhole is the pigeonhole principle" :
  pigeonhole ↔ ∀ {α β : Type} [Fintype α] [Fintype β] (f : α → β),
    Fintype.card β < Fintype.card α → ∃ x y, x ≠ y ∧ f x = f y
  using @Fintype.exists_ne_map_eq_of_card_lt
#expect_choice "Question 1: Sam's pigeonhole" : q1 = 1

#level_report
