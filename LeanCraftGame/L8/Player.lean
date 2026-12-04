/-
# And, or, not

Statements can be combined:

* `p ∧ q` means "p **and** q": true when both are true. Type `\and` (or `/\`).
* `p ∨ q` means "p **or** q": true when at least one is true, possibly both.
  Type `\or` (or `\/`).
* `¬ p` means "**not** p". Type `\not` (or `\neg`), or write `Not p`.

```lean
def InRange (lo hi n : Nat) : Prop := lo ≤ n ∧ n ≤ hi
```

`InRange 10 20 15` is true, `InRange 10 20 25` is false. You cannot write
`lo ≤ n ≤ hi` as in school mathematics: write the two comparisons and join them.

A definition may use the ones written above it.

## Which operator comes first?

From the strongest to the weakest binding: `¬`, then `∧`, then `∨`, then `→`
(a later level). So `¬ p ∧ q` means `(¬ p) ∧ q`, not `¬ (p ∧ q)`, and
`p ∨ q ∧ r` means `p ∨ (q ∧ r)`. When in doubt, add parentheses.

Typing `∀` and friends: click **Symbols** at the top right of the page. It lists every symbol with the keys to type it, and has typing practice.

## Your task

`InRange` is done. Define the other four. The tests are hidden, so think about
the edge cases before you run.
-/
namespace L8

-- lo ≤ n ≤ hi (already done)
def InRange (lo hi n : Nat) : Prop := lo ≤ n ∧ n ≤ hi

-- d divides both a and b (a "common divisor")    (CommonDivisor 12 18 6 is true, CommonDivisor 12 18 4 is false)
def CommonDivisor (a b d : Nat) : Prop := sorry

-- n lies strictly outside the interval from lo to hi: below lo, or above hi
-- (Outside 10 20 5 is true, Outside 10 20 15 is false; the ends 10 and 20 are not outside)
def Outside (lo hi n : Nat) : Prop := sorry

-- n is neither 0 nor 1            (NotTiny 5 is true, NotTiny 1 is false)
def NotTiny (n : Nat) : Prop := sorry

-- exactly one of a, b, c is even       (ExactlyOneEven 2 3 5 is true, ExactlyOneEven 2 4 5 is false)
def ExactlyOneEven (a b c : Nat) : Prop := sorry

end L8
