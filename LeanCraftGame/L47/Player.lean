/-
# Challenge: structures

No new syntax here: put together everything from the three previous levels.
You build a small machine that produces the **Fibonacci numbers** `0, 1, 1, 2,
3, 5, 8, …` (each one is the sum of the two before it).

A `FibPair` stores two consecutive Fibonacci numbers: the current one, `cur`,
and the next one, `nxt`. To go one step further, the new current number is the
old next one, and the new next number is the sum of the two. Starting from the
pair `⟨0, 1⟩`:

```lean
⟨0, 1⟩  →  ⟨1, 1⟩  →  ⟨1, 2⟩  →  ⟨2, 3⟩  →  ⟨3, 5⟩  →  …
```

Think about what the functions must do:

* the *new* pair is built from the *old* one: both new fields are computed from
  the old fields;
* the fields come in the order they are declared, and the fields you leave out
  take their default value;
* a function may name some inputs before the colon and take the last one apart
  by cases after it, as in
  `def FibPair.iter (p : FibPair) : ℕ → FibPair | 0 => … | n + 1 => …`;
* `Run` *extends* `FibPair`: the parent comes first in the constructor, and
  `{ r with steps := … }` copies the fields you do not mention.

## Your task

Declare `FibPair` (with defaults, see the comment) and `Run`, then write the
functions. Each comment has an example.
-/
namespace L47

-- fields `cur` and `nxt`, in this order, natural numbers;
-- the default of `cur` is 0 and the default of `nxt` is 1
structure FibPair where
  -- your fields here

-- the Lucas numbers `2, 1, 3, 4, 7, 11, …` start from the pair ⟨2, 1⟩
-- (change only what differs from the defaults)
def lucas : FibPair := sorry

-- one step further      (advance ⟨0, 1⟩ is ⟨1, 1⟩, advance ⟨1, 2⟩ is ⟨2, 3⟩)
def FibPair.advance (p : FibPair) : FibPair := sorry

-- `n` steps further     (iter ⟨0, 1⟩ 10 is ⟨55, 89⟩)
-- Use the cases `0` and `n + 1` and the function `advance`.
def FibPair.iter (p : FibPair) : ℕ → FibPair
  | 0 => sorry
  | n + 1 => sorry

-- a pair together with the number of steps taken so far, in this order
structure Run extends FibPair where
  -- your field here

-- the run `k` steps later: the pair moves `k` steps and the count grows by `k`
--   (advanceBy ⟨⟨0, 1⟩, 3⟩ 10 has cur 55 and steps 13)
def Run.advanceBy (r : Run) (k : ℕ) : Run := sorry

end L47
