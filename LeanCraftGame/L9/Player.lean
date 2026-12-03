/-
# Or and not

* `p ∨ q` means "p **or** q": true when at least one of them is true,
  possibly both. Type it `\or` (or write `\/`).
* `¬ p` means "**not** p". Type it `\not` (or `\neg`), or write `Not p`.

```lean
def Odd' (n : Nat) : Prop := ¬ (n % 2 = 0)
```

## Which operator comes first?

From the strongest to the weakest binding: `¬`, then `∧`, then `∨`, then `→`
(next level). So

* `¬ p ∧ q` means `(¬ p) ∧ q`, not `¬ (p ∧ q)`;
* `p ∨ q ∧ r` means `p ∨ (q ∧ r)`.

When in doubt, add parentheses. They never hurt.

## Your task

Define `Outside`: the number `n` lies strictly outside the interval from `lo`
to `hi` (below `lo`, or above `hi`). Then define `Inside` using `Outside`: it is
the opposite. Finally define `NotTiny`: a number that is neither 0 nor 1.
-/
namespace L9

-- n is below lo or above hi        (Outside 10 20 5 is true, Outside 10 20 15 is false)
def Outside (lo hi n : Nat) : Prop := sorry

-- n is not outside: the opposite of Outside      (Inside 10 20 15 is true)
def Inside (lo hi n : Nat) : Prop := sorry

-- n is neither 0 nor 1            (NotTiny 5 is true, NotTiny 1 is false)
def NotTiny (n : Nat) : Prop := sorry

end L9
