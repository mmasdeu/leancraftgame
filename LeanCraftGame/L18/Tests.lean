/- Hidden test battery: Injective, surjective, inverses. -/
import LeanCraftGame.Referee
import LeanCraftGame.L18.Player

open L18

#no_sorry Inj
#no_sorry Surj
#no_sorry pred'
#no_sorry L18.schroeder_bernstein
#no_sorry L18.sq_injOn
#no_sorry q1
#no_sorry q2
#no_sorry q3
#level_start "Injective, surjective, inverses"

#expect_true "Inj (n + 1)" unfolding Inj : Inj (fun n => n + 1)
#expect_true "squaring on ℕ" : Function.Injective (fun n : ℕ => n ^ 2)
#expect_false "squaring on ℤ" unfolding Function.Injective : Function.Injective (fun x : ℤ => x ^ 2)
#expect_false "not Inj (n - 1)" unfolding Inj : Inj (fun n => n - 1)
#expect_true "Inj (2 n)" unfolding Inj : Inj (fun n => 2 * n)
#expect_false "not Inj of a constant function" unfolding Inj : Inj (fun _ => 0)
#expect_false "not Surj (n + 1)" unfolding Surj : Surj (fun n => n + 1)
#expect_true "Surj (n - 1)" unfolding Surj : Surj (fun n => n - 1)
#expect_false "not Surj (n % 3)" unfolding Surj : Surj (fun n => n % 3)
#expect_true "Surj of the identity" unfolding Surj : Surj (fun n => n)
#expect_true "pred' is a left inverse of n + 1" unfolding Function.LeftInverse pred' :
  Function.LeftInverse pred' (fun n => n + 1)
#expect_equiv "schroeder_bernstein: two injections give a bijection" :
  L18.schroeder_bernstein ↔ ∀ {α β : Type} (f : α → β) (g : β → α),
    Function.Injective f → Function.Injective g → ∃ h : α → β, Function.Bijective h
  using fun _ _ hf hg => Function.Embedding.schroeder_bernstein hf hg
#expect_equiv "sq_injOn: squaring is injective on [0, ∞)" :
  L18.sq_injOn ↔ Set.InjOn (fun x : ℝ => x ^ 2) (Set.Ici 0)
  using fun _ hx _ hy h => by simp_all [Set.mem_Ici]
#expect_choice "Question 1: why `invFun` asks for `[Nonempty α]`" : q1 = 0
#expect_choice "Question 2: is `invFun f` always a left inverse of `f`?" : q2 = false
#expect_choice "Question 3: what `hf h` is" : q3 = 0

#level_report
