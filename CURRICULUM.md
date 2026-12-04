# Curriculum

The game assumes no knowledge of Lean. Each level adds one idea, shows a
worked example in its lesson text, and then asks the player to write similar
definitions. The early worlds teach syntax. The middle worlds teach the
idiosyncrasies of Lean and Mathlib that make a definition compile but mean
the wrong thing: truncated subtraction, casts, junk values such as `x / 0 = 0`,
the hidden `→` and `∧` in bounded quantifiers, and the library's own names and
classes. The last worlds are the real subject of the game: writing, reading
and auditing definitions.

Reading is not left to the end, though. **Most worlds end with a "Spot the bug"
level**: a colleague's definitions compile but are wrong, and the player proves it
with a counterexample, which the referee checks against the right answer. Before it,
the early worlds have a **Challenge** level: a harder writing task with traps, for
players who found the lessons easy. These
levels revisit the world's traps from the other side: having learned not to write
`∃ n, n > 0 → f n = 0`, the player must now recognise it in someone else's code and
produce the function that exposes it. The Predicate world goes one step further: in
"Be the referee" the player writes the test suite, and hidden *mutants* (wrong
definitions) must each fail one of the player's tests.

## The map of worlds (Home)

The **Home** tab shows the worlds as a graph (`web/static/worlds.json`: for each world its
`name`, `blurb` and `needs`, the worlds that lead to it). A world opens once every world it
needs is complete (all its levels cleared); inside a world the levels can be played in any
order. A world in which the player already cleared a level stays open (progress made before the
map existed), "Unlock every world" on the page opens everything, and a link `?level=…` always
works. `check_levels.py --static` checks that every world is listed once, that every
prerequisite exists and that the graph has no cycle.

```
Basics → Statements → Numbers ──────────→ Structure Syntax → Structure ─┬→ Classes
                    └→ Quantifiers → Predicate ─→ Analysis (also Numbers) │   (also Library)
                                  └→ Library (also Numbers) → Finite Sums
Faithfulness needs Predicate + Library;  Topology needs Library + Structure
```

## How a level is played

Three mechanics keep the player reasoning about meaning, instead of turning a list of
tests green by trial and error. They are set per level in `level.json`.

* **Predict first** (`predict`). Before the first run, the player says whether a few
  statements, such as `LateBig (fun n => if n < 5 then 0 else 9)`, should be true or
  false. The answers lock in and are marked at once; those tests then stay visible.
  A probe is chosen where the trap of the level lies, so a wrong prediction points at
  a misunderstanding *before* any code is written, and a right prediction with a ❌
  says "you know the answer; your definition does not say it yet".
* **Hidden tests** (`public`). Only the predicted tests, and those listed in `public`,
  are shown from the start; every other test is hidden until it fails or comes back
  ❓, and all are shown once the level is cleared. A hidden failure still shows the
  input that broke the definition, so the evidence is never withheld, but the player
  cannot read the whole battery in advance and code against it. The Basics world and
  the "Spot the bug" levels set `"public": "all"`: their tests are the task itself.
  In those levels every test is a claim about the player's counterexample that must be
  true ("your two numbers do not multiply to 1"), so that no test reads as "should fail".
* **Gated, stepped hints** (`hintsAfter`, `steps`). A hint unlocks after
  `hintsAfter` failed runs (2 by default, 1 in the Basics world). A hint may have
  `steps` before it, usually a question; each further failed run unlocks the next
  step, and the hint itself, which often gives the answer, comes last. Only a ❌ (or ⚠️)
  makes a run a failed run and shows a hint: a ❓ is not a verdict against the
  player's definition, and a hint written for a failure would claim something the
  referee did not prove.

A cleared level earns up to three stars: one for clearing it, one for not opening a
hint, and one for predicting every statement right (or, in a level without
predictions, for clearing it without a failed run). `python3 check_levels.py --static`
checks that every `predict` and `public` entry names a test of the level.

Before level 1 comes a **Welcome page** (`LeanCraftGame/Intro.md`, the first tab in the
browser), which a first-time visitor sees on arrival. It is written for someone who has
never seen Lean: what Lean is, the difference between a definition and a theorem, why a
definition can be accepted and still be wrong (the referee exists to catch that), how a
level works (editor, **Run tests**, ✅ ❌ ❓, hints, `sorry`), five things to know about
reading Lean, how to type the symbols, and a map of the worlds ahead. Returning players
resume where they left off.

The number is the position in the browser, and also the name of the directory
(`LeanCraftGame/L<n>`, `variants/L<n>`); `LEVELS` in `web/server.py` lists the
directories in that order. Inserting a level means renumbering the ones after it.

| # | Dir | World | Level | Skill |
|---|---|---|---|---|
| 1 | L1 | Basics | Definitions and functions | syntax |
| 2 | L3 | Basics | Making choices | syntax |
| 3 | L4 | Basics | Recursion | syntax |
| 4 | L5 | Basics | Challenge: counting | writing |
| 5 | L6 | Basics | Spot the bug | reading |
| 6 | L7 | Statements | True or false? | syntax |
| 7 | L8 | Statements | And, or, not | syntax |
| 8 | L11 | Statements | Spot the bug: connectives | reading |
| 9 | L12 | Numbers | Integers and casts | syntax |
| 10 | L13 | Numbers | Division by zero | writing |
| 11 | L15 | Numbers | Spot the bug: numbers | reading |
| 12 | L16 | Quantifiers | For all | syntax |
| 13 | L18 | Quantifiers | There exists | syntax |
| 14 | L19 | Quantifiers | Quantifiers in order | syntax |
| 15 | L20 | Quantifiers | If … then, and bounded quantifiers | syntax |
| 16 | L22 | Quantifiers | Spot the bug: quantifiers | reading |
| 17 | L23 | Predicate | Going to infinity | writing |
| 18 | L24 | Predicate | Bounded, monotone, injective | writing |
| 19 | L26 | Predicate | Sequences that come back | writing |
| 20 | L27 | Predicate | Be the referee | testing |
| 21 | L28 | Library | Sets | syntax |
| 22 | L29 | Library | Mathlib's names, for any type | writing |
| 23 | L31 | Library | Divisibility and gcd | writing |
| 24 | L32 | Library | Relations | writing |
| 25 | L33 | Library | Spot the bug: the library | reading |
| 26 | L34 | Finite Sums | Sums | syntax |
| 27 | L35 | Finite Sums | Filters, counting and closed forms | writing |
| 28 | L38 | Finite Sums | Spot the bug: sums | reading |
| 29 | L39 | Analysis | Limits | writing |
| 30 | L40 | Analysis | Continuity, Cauchy, subsequences | writing |
| 31 | L43 | Analysis | Spot the bug: limits | reading |
| 32 | L44 | Structure Syntax | Declaring a structure | syntax |
| 33 | L45 | Structure Syntax | Functions, updates and extends | writing |
| 34 | L48 | Structure Syntax | Spot the bug: structures | reading |
| 35 | L49 | Structure | Axioms, relations and models | writing |
| 36 | L51 | Structure | Metric spaces | writing |
| 37 | L52 | Structure | A colleague's groups | reading |
| 38 | L53 | Classes | Classes and instances | syntax |
| 39 | L54 | Classes | Standard instances | writing |
| 40 | L55 | Classes | Instances that depend on instances | writing |
| 41 | L57 | Classes | Spot the bug: classes | reading |
| 42 | L58 | Faithfulness | The AI proved the infinitude of primes! | auditing |
| 43 | L59 | Faithfulness | The AI proved the Collatz conjecture! | auditing |
| 44 | L60 | Faithfulness | The AI proved Goldbach! | auditing |
| T1 | T1 | Topology | Sets and families | writing |
| T2 | T4 | Topology | The definition of a topology | writing |
| T3 | T5 | Topology | Standard examples of topologies | writing |
| T4 | T6 | Topology | Closed sets and closure | writing |
| T5 | T7 | Topology | Bases and generated topologies | writing |
| T6 | T8 | Topology | Continuous maps | writing |
| T7 | T9 | Topology | Bijective need not mean homeomorphic | reading |
| T8 | T10 | Topology | Subspace and product | writing |
| T9 | T12 | Topology | Compactness | writing |
| T10 | T13 | Topology | Connectedness | writing |
| T11 | T14 | Topology | Separation axioms | writing |
| T12 | T15 | Topology | Neighbourhoods, filters and convergence | writing |

Symbols are introduced when they are first needed, each with its plain-ASCII
spelling where Lean has one. The **∀ Symbols** drawer in the browser lists all
of them with the keys to type them, and has a typing drill.

---

---

## Basics World: values and functions

### 1. Definitions and functions (L1) · syntax

* **Teaches:** `def name : Type := value`; the types `Nat` and `String`; using a
  defined name in another definition; parameters `(n : Nat)` and the output type;
  applying a function with `f x` (no brackets or commas; brackets only group);
  `+ - * / %`; natural-number division drops the remainder and subtraction stops at 0;
  `sorry` as a placeholder; `--` comments; how to run the tests and read ✅/❌.
  (The `namespace … end` lines that wrap every level's code are added by the game and
  never shown, so they are not taught.)
* **Worked example:** `year : Nat := 2025` and `double (n : Nat) : Nat := 2 * n`.
* **Task:** `answer : Nat` (42), `language : String` ("Lean"), `half` (rounded down),
  `lastDigit` (base ten, `n % 10`), `untilAnswer n` (how far `n` is below `answer`, 0 if
  not below: uses `answer` and truncated subtraction). All tests are public.
* **Tests catch:** a wrong value, wrong capitalisation of the text, rounding up in
  `half 7`, `n / 10` for the last digit, and `n - answer` for `answer - n`
  (`untilAnswer 40`, and `untilAnswer 50`, the truncated-subtraction case).

### 2. Making choices (L3) · syntax

* **Teaches:** several parameters `(a b : Nat)`; `if … then … else …` (both
  branches, same type); the comparisons `= ≠ < ≤ > ≥`; that `=` is a
  statement and not an assignment. First use of `≤` and `\le`.
* **Worked example:** `biggest`.
* **Task:** `clamp lo hi x` (needs an `if` inside an `else`: `if … then … else if …
  then … else …`), `absDiff` (distance between two numbers, either order), `collatz`
  (one Collatz step: halve an even number, otherwise `3n + 1`).
* **Tests catch:** `a - b` for `absDiff`, which is 0 when `a < b`; a `clamp` with
  the lower or the upper case missing, or the two swapped; the wrong branch in `collatz`.

### 3. Recursion (L4) · syntax

* **Teaches:** definitions by cases, `| 0 => … | n + 1 => …`; the function
  type `Nat → Nat` before the cases; `_` as a wildcard; recursive calls on a
  smaller input; why the pattern is `n + 1` and never `n - 1`; termination;
  `match n with` as an alternative.
* **Worked example:** `factorial`.
* **Task:** fill in the cases of `sumTo`, `pow2` and `fib`.
* **Tests catch:** wrong base cases (`sumTo 0 = 1`, `pow2 0 = 0`) and wrong
  steps (`sumTo n + n`, `fib (n + 1) + fib (n + 1)`).

### 4. Challenge: counting (L5) · writing

* **Teaches:** turning a word problem into base cases and recursion: two-input pattern matching, several recursive calls, `if` inside a case.
* **Task:** define `stairs n` (ways to climb n steps, 1 or 2 at a time), `choose n k` (Pascal's rule) and `countEven n` (even numbers among 0..n). The templates give only the type, in the format `def stairs : Nat → Nat | n => sorry`, so the player writes the cases. Predictions: `stairs 0 = 1`, `choose 3 5 = 0`, `countEven 0 = 1`.
* **Tests catch:** `stairs 0 = 0`, wrong recurrence, `choose` base cases in the wrong order or missing (`choose 0 k = 1`), the extra `+ 1`, `countEven` forgetting that 0 is even.

### 5. Spot the bug (L6) · reading

* **Teaches:** reading code instead of writing it; a counterexample as evidence;
  hunting systematically (every branch of an `if`, every "except" in the
  specification).
* **Task:** the colleague's `middle` (a median that is wrong when the largest
  number comes first or second) and `countBetween lo hi` (`hi - lo + 1`, which
  forgets that the interval is empty when `hi < lo`). Give three numbers (`ma mb mc`)
  and two numbers (`lo hi`) on which they are wrong.
* **Tests catch:** an input in sorted order (`1 2 3`), on which `middle` happens to
  be right, and a proper interval (`3 7`) or one with equal ends (`4 4`), on which
  `countBetween` happens to be right.

---

## Statements World: `Prop` and the connectives

### 6. True or false? (L7) · syntax

* **Teaches:** `Prop`, a statement that is true or false; a *predicate* is a
  function returning `Prop`; no `if`, `true` or `false` in the body; naming
  predicates with a capital; the off-by-one trap `<` versus `≤`.
* **Worked example:** `IsBig`.
* **Task:** `IsEven`, `IsSmall` (below 10), `GoesInto a b`.
* **Tests catch:** `n % 2 = 1`, `n ≤ 10` (boundary value 10), swapped `a` and `b`.

### 7. And, or, not (L8) · syntax

* **Teaches:** `∧` (`\and`, or `/\`), `∨` (`\or`, or `\/`), `¬` (`\not`, or `Not p`);
  there is no `lo ≤ n ≤ hi`, write two comparisons; binding strength `¬`, then `∧`, then
  `∨`, then `→`; parentheses; a definition may use earlier ones (`Outside` as
  `¬ InRange lo hi n`).
* **Worked example:** `InRange lo hi n`.
* **Task:** `CommonDivisor a b d` (d divides both), `Outside lo hi n` (strictly outside
  the interval), `NotTiny` (neither 0 nor 1), `ExactlyOneEven a b c`. Predictions:
  `CommonDivisor 12 18 1`, `Outside 10 20 20`, `ExactlyOneEven 3 6 5`.
* **Tests catch:** `∨` instead of `∧` (`CommonDivisor 12 18 4`), swapped divisibility,
  `∧` for `∨` or `≤` for `<` in `Outside` (the ends are not outside), the De Morgan slip
  (`¬ (n < lo) ∨ ¬ (hi < n)`), `n ≠ 0 ∨ n ≠ 1` (always true) and `¬ n = 0 ∨ n = 1`
  (`¬` binds only the left side), and for "exactly one": "at least one even", a missing
  case, a cyclic version that forgets the third number.

### 8. Spot the bug: connectives (L11) · reading

* **Teaches:** that a predicate can be wrong in two directions, too weak (accepts
  too much) or too strong (rejects too much); binding strengths again.
* **Task:** the colleague's `IsTwoDigit` (`10 ≤ n ∨ n ≤ 99`, `∨` for `∧`: accepts
  everything), `IsBit` (`n = 0 ∧ n = 1`, `∧` for `∨`: rejects everything) and `BothOdd`
  (`¬ a % 2 = 0 ∧ b % 2 = 0`, where `¬` only covers the left side). Give an input
  on the wrong side of each.
* **Tests catch:** a genuine two-digit number for `IsTwoDigit`, a number that is
  in fact a bit, two odd numbers.

---

## Numbers World: types of numbers and their traps

### 9. Integers and casts (L12) · syntax

* **Teaches:** `ℤ` and `ℕ` (`\Z`, `\N`); type ascription `(3 : ℤ)`; casts
  `(n : ℤ)`, displayed `↑n`; *where* the cast goes matters,
  `((a - b : ℕ) : ℤ)` subtracts in ℕ first; `(a - b : ℤ)` casts the leaves;
  dot notation `x.natAbs` for `Int.natAbs x`; the junk value
  `(-3 : ℤ).toNat = 0`.
* **Task:** `diff (a b : ℕ) : ℤ`, `distance (a b : ℤ) : ℕ`, `belowZero (x : ℤ) : ℕ`
  (how far below zero, 0 if not negative).
* **Tests catch:** the late cast (`diff 3 5 = 0`), `.toNat` instead of
  `.natAbs` (`distance (-4) 3 = 0`), `belowZero` returning the absolute value or the
  wrong sign (`belowZero 5`, `belowZero (-3) = 0`).

### 10. Division by zero (L13) · writing

* **Teaches:** `ℚ` (`\Q`); in Lean every function is total, so `x / 0` has a
  value, and Mathlib chose `0`; the other junk values (`3 - 5`, `7 / 0`,
  `Real.sqrt (-1)`, `0⁻¹`); stating definitions by multiplying instead of
  dividing, or with the hypothesis that rules out zero; `a + b / 2` is
  `a + (b / 2)`; when the junk value is the wanted answer, `(a : ℚ) / b` casts
  before dividing, while `((a / b : ℕ) : ℚ)` divides in `ℕ` first.
* **Worked example:** `IsHalf x y := 2 * y = x`.
* **Task:** `average`, `IsReciprocal x y`, `HasSlope x₁ y₁ x₂ y₂ m`, `ratio a b : ℚ`
  (a fraction, not rounded down; 0 if `b = 0`). Predictions: `HasSlope 1 1 3 0 (-1 / 2)`
  is true, `IsReciprocal 0 0` is false, `ratio 7 2 = 7 / 2` is true.
* **Tests catch:** `y = 1 / x` (makes 0 its own reciprocal), the slope as a
  quotient (gives a vertical line slope 0), the multiplied form without
  `x₁ ≠ x₂` (accepts any slope through a single point), the missing
  parentheses in `a + b / 2`, and the cast placed after the `ℕ` division in `ratio`.

### 11. Spot the bug: numbers (L15) · reading

* **Teaches:** that junk-value bugs agree with the intended meaning on most inputs,
  so random checks miss them; asking "where is the junk value?".
* **Task:** the colleague's `IsPredecessor` (`a = b - 1`, truncated subtraction),
  `OnLine` (`y = (x * x - 1) / (x - 1)`, meant to be the line `y = x + 1`) and `half`
  (`n / 2` in ℕ, then cast). Give inputs on which each is wrong.
* **Tests catch:** two numbers that really are consecutive for `IsPredecessor`, a point
  on the line (or a point rejected) for `OnLine`, and an even `n` for `half`, where the
  ℕ division happens to be exact. The junk values are at `b = 0` and `x = 1`.

---

## Quantifiers World: statements about sequences

### 12. For all (L16) · syntax

* **Teaches:** a sequence is a function `u : Nat → Nat`; the arrow `→` (`\to`,
  or `->`); `fun n => …`; `∀ n, P n` (`\forall`, or `forall`) and its comma.
* **Worked example:** `AllBig`.
* **Task:** `AlwaysBelow u B`, `AllEven u`.
* **Tests catch:** `∃` for `∀`, the bound the wrong way round, odd for even.

### 13. There exists (L18) · syntax

* **Teaches:** `∃ n, P n` (`\exists`, or `exists`); `∀` and `∃` are
  opposites; two properties of the *same* element go inside one `∃` joined by `∧`.
* **Worked example:** `HasBig`.
* **Task:** `HasZero`, `HasEvenBig` (one term both even and at least 10).
* **Tests catch:** `∀` for `∃`, and `(∃ n, even) ∧ (∃ n, big)`, which is
  caught by a sequence with an even term and a big term but none both.

### 14. Quantifiers in order (L19) · syntax

* **Teaches:** quantifiers are read left to right and the order matters;
  `∀ m, ∃ n, …` lets `n` depend on `m`, `∃ n, ∀ m, …` does not.
* **Worked example:** `NoLargest u := ∀ n, ∃ m, u n < u m`.
* **Task:** `HitsEverything f` (every number is a value of `f`), `Unbounded u`.
* **Tests catch:** the swapped order (rejects the identity sequence), and
  `∃ M, ∀ n, M ≤ u n` for `Unbounded` (it means "bounded below", so it accepts
  the constant sequence 7 and 0, 1, 0, 1, …).

### 15. If … then, and bounded quantifiers (L20) · syntax

* **Teaches:** `p → q` as "if p then q" (true when `p` is false); Mathlib's
  shorthand `∀ n ≥ N, P n`, `∀ n < k, P n`, `∃ n > 0, P n`, and with a
  `Finset ℕ` `∀ x ∈ s, P x`, `∃ x ∈ s, P x`; that the bound becomes `→` under
  `∀` and `∧` under `∃`; why `∀` over an empty range is true and why the
  hand-written `∃ n, n > 0 → P n` is true for every `P` (take `n = 0`).
* **Worked example:** `AllBig s := ∀ x ∈ s, 10 ≤ x`.
* **Task:** `HasPositiveRoot f`, `EventuallyConstant u`, `PositiveBelow u k`,
  `HasEvenMember s`.
* **Tests catch:** `∃ n, n > 0 → f n = 0` and `∃ n, f n = 0` (accept the
  identity, whose only root is 0); `u n = 0` for the constant; `∀ N, ∃ n ≥ N`
  ("infinitely often", accepts 0, 1, 0, 1, …); `∃ c` inside the `∀`; `n ≤ k`
  for `n < k`; `∧` for `→` and `∃` for `∀` in `PositiveBelow` (vacuous `k = 0`);
  `∃ x, x ∈ s → …` (true for every `s`) and `∀ x ∈ s` for `HasEvenMember`.

### 16. Spot the bug: quantifiers (L22) · reading

* **Teaches:** translating a quantified statement literally before judging it;
  counterexamples that are functions (`fun n => …`).
* **Task:** the colleague's `HasPositiveRoot` (`∃ n, n > 0 → …`, true for every `f`),
  `EventuallyZero` ("infinitely often") and `Unbounded` (`∃ M, ∀ n, M ≤ u n`, which
  says "bounded below"). Give a function that each accepts wrongly.
* **Tests catch:** a function with a positive root, a sequence that is eventually 0,
  an unbounded sequence; and, for `EventuallyZero`, a sequence the colleague's
  definition rejects.

---

## Predicate World: the first real definition

### 17. Going to infinity (L23) · writing

* **Builds on:** `∀ ∃ ∀` from "Quantifiers in order", and the bounded quantifiers and the
  `∧`/`→` lesson from "If … then, and bounded quantifiers".
* **Task:** `TendsToInfinity (u : ℕ → ℕ) : Prop`.
* **Test sequences** are chosen so that each classic mistake fails a specific,
  readable test:
  * unbounded only (`∀ M, ∃ n, M ≤ u n`) fails on 0, 0, 2, 0, 4, …;
  * strictly increasing fails on `n / 2` and on 0, 4, 2, 6, …;
  * the quantifier swap fails on `u n = n`, and the downstream lemmas then
    pass only vacuously;
  * monotone and unbounded fails on 0, 4, 2, 6, 4, 8, ….
* **Also tests** three downstream lemmas a user of the definition needs.

### 18. Bounded, monotone, injective (L24) · writing

* **Teaches:** four definitions about functions, each with a plausible wrong
  version: two-sided bounds on `ℤ` with `|u n|` and `∃ M, ∀ n` (not
  `∀ n, ∃ M`); monotone over *all* pairs `m ≤ n`; injectivity as
  `f a = f b → a = b` (direction of the arrow); surjectivity as
  `∀ y, ∃ x, f x = y` (order of the quantifiers).
* **Worked example:** `Constant u := ∀ m n, u m = u n`.
* **Task:** `Bounded u`, `NonDecreasing u` (for `u : ℕ → ℤ`), `Injective f`,
  `Surjective f` (for `f : ℕ → ℕ`). Predictions: `Bounded (-n)` is false,
  `NonDecreasing (n / 2)` is true, `Injective (n - 1)` is false.
* **Tests catch:** one-sided `Bounded` (accepts `-n`); `∀ n, ∃ M` (accepts `n`);
  `NonDecreasing` without hypothesis, reversed, strict, or only from some point on
  (`0, 1, 2, 0, 0, …`); `a = b → f a = f b`; `f a ≠ f b → a ≠ b`;
  `∀ a, ∃ b, …` for `Injective`; `∀ x, ∃ y` and `∃ x, ∀ y` for `Surjective`;
  a `0 < y →` hypothesis (misses 0 in `n - 1`); examples `n + 1`, `n - 1`
  (truncated subtraction), `n % 3`, `2 * n`, a constant and a pair-swapping
  function.

### 19. Sequences that come back (L26) · writing

* **Teaches:** "Eventually" (`∃ N, ∀ n ≥ N`) versus "infinitely often" (`∀ N, ∃ n ≥ N`) versus "at least once" (`∃ n`), and their negations; recurrence to the starting value `u 0`.
* **Task:** Define `EventuallyEqual u a`, `InfinitelyOften u a`, `OnlyFinitelyOften u a` (negation with `¬` pushed in) and `Recurrent u` (`u n = u 0` infinitely often).
* **Tests catch:** swapped quantifiers (both ways); `∃ n, u n = a` (once); an `EventuallyEqual` that ignores `a`; `Recurrent` using `0` instead of `u 0` (`1, 0, 0, …`); recurrence "once" (`7,7,7,7,7,0,…`); `OnlyFinitelyOften` as `∀ n, u n ≠ a` or as `∀ N, ∃ n ≥ N, u n ≠ a`; examples `n % 2`, `n % 3`, `n`, a constant, `if n < 5 then 7 else 0`, `if n % 2 = 0 then 0 else n`.

### 20. Be the referee (L27) · testing

* **Teaches:** choosing tests. A good probe sits on the boundary of the notion: a
  sequence that tends to infinity *without* a property people confuse with it
  (monotone, strictly increasing, at least `n`), or one that does not, *despite* such
  a property (unbounded, eventually positive). This is how every test battery of
  the game was made.
* **Task:** two sequences that tend to infinity and two that do not. The labels must
  be honest (four public tests). Six hidden mutants, wrong definitions of
  `TendsToInfinity`, must each get one of the four sequences wrong
  (`#expect_caught`): quantifiers swapped, merely unbounded, strictly increasing,
  monotone and unbounded, at least the identity, eventually positive. A mutant that
  survives is revealed with its definition.
* **Tests catch:** an "obvious" suite (`n`, `2n`, `0`, `n % 2`) catches only the
  swapped quantifiers, and five mutants survive; a dishonest label fails its label test. Catching all six needs every slot:
  `n / 2`, `0, 4, 2, 6, …`, `0, 0, 2, 0, 4, …` and a constant.

---

## Library World: speaking Mathlib

### 21. Sets (L28) · syntax

* **Teaches:** `Set ℕ`; set-builder notation `{n | P n}`; `∈`, `∉`, `⊆`, `∅`
  (`\in`, `\notin`, `\sub`, `\empty`); bounded quantifiers over sets,
  `∀ x ∈ s` and `∃ x ∈ s`; in Mathlib a set *is* a predicate.
* **Worked example:** `evens`.
* **Task:** `multiplesOf k`, `BoundedSet s`.
* **Tests catch:** `{n | k % n = 0}` (the divisors, not the multiples), and
  `∀ n ∈ s, ∃ B, n ≤ B` (always true: accepts 5, 6, 7, …).

### 22. Mathlib's names, for any type (L29) · writing

* **Teaches:** reusing library notions (`Even`, `Nat.Prime`, `∣`, `Function.Injective`, `Monotone`); divides `∣` (`\|`) is not the keyboard `|`, and reads "d divides a"; namespaces and dot notation (`p.Prime`); near-misses such as `Prime` versus `Nat.Prime`; library definitions may be stated differently (`Even n` is `∃ r, n = r + r`); stating a definition for any type: implicit arguments `{α : Type*}`, instance arguments `[Preorder α]`, the error *failed to synthesize*, choosing the weakest class, `[LinearOrder α]` to *compute* `if a ≤ b` (decidability).
* **Worked example:** `EvenBelow {α : Type*} [Preorder α] (u : ℕ → α) (B : α) := ∀ n, Even n → u n ≤ B`.
* **Task:** `TwinPrime p`, `CommonDivisor d a b` (Mathlib's notions), then generalise `Between` and `largest` from ℕ to every (linearly) ordered type. The tests use ℕ, ℤ and ℚ, and the level's checks reject definitions still stuck on ℕ or asking only for `Preorder` in `largest`.
* **Tests catch:** `∨` in `TwinPrime`, `a ∣ d` (divisibility the wrong way round), strict inequalities in `Between`, `largest` returning the smaller value.

### 23. Divisibility and gcd (L31) · writing

* **Teaches:** building number theory from `∣`, quantifiers and `≤`: coprimality, the algebraist's gcd (common divisor that every common divisor divides), primes and squarefree numbers, with the corner cases 0 and 1 (`n ∣ 0` always, `0 ∣ n` only for `n = 0`).
* **Task:** define `Coprime'`, `IsGcd`, `IsPrime'`, `Squarefree'` (`CommonDiv` given), without Mathlib's `Nat.gcd`/`Nat.Prime`.
* **Tests catch:** a gcd that is only a common divisor (`IsGcd 12 18 3`), the reversed `d ∣ e`, the schoolbook "largest" version (fails at `IsGcd 0 0 0`), 1 accepted as prime, primes defined by a vacuous bounded clause (0 and 1), coprime as "neither divides the other", squarefree accepting 0 or rejecting everything with a divisor.

### 24. Relations (L32) · writing

* **Teaches:** the laws of a relation `r : ℕ → ℕ → Prop` (reflexive, symmetric, transitive, antisymmetric) and their bundles (equivalence relation, partial order); vacuous truth of "if … then …" laws; antisymmetry concludes `a = b`.
* **Task:** define `Reflexive'`, `Symmetric'`, `Transitive'`, `Antisymmetric'`, `IsEquivalence'`, `IsPartialOrder'`, tested on `≤`, `<`, `∣`, same remainder mod 3, `≠`, the empty and the full relation.
* **Tests catch:** reflexivity written as an implication (empty relation), a trivially true symmetry, transitivity with a side condition `a ≠ c`, antisymmetry confused with asymmetry or lacking the `a = b` conclusion, bundles that forget reflexivity (the empty relation passes).

### 25. Spot the bug: the library (L33) · reading

* **Teaches:** that library notions have fixed meanings and argument orders, and a
  definition using them can still say the wrong thing.
* **Task:** the colleague's `CommonDivisor` (`a ∣ d ∧ b ∣ d`, a common multiple),
  `TwinPrime` (`∨` for `∧`) and `multiplesOf` (`{n | k % n = 0}`, the divisors).
  Give an input that each accepts wrongly.
* **Tests catch:** a genuine common divisor, a genuine twin prime, a genuine multiple.

---

## Finite Sums World: adding up over finite sets

### 26. Sums (L34) · syntax

* **Teaches:** the big-operator notation `∑ i ∈ Finset.range n, f i` (typed `\sum`, `\in`), `Finset` as a finite set that can be added up, `Finset.range n = {0..n-1}` (the off-by-one trap), `Finset.Icc a b` (both ends) and `Finset.Ico a b` (right end excluded), the empty sum is 0, the formula after the comma reaches over `*` but stops at `+` and `-` (brackets needed for `2 * i + 1`).
* **Task:** one worked sum (`sumOfDoubles`) and four to write: `squares` (1² + … + n²), `oddSum` (first n odd numbers), `sumBelow`, `sumBetween a b` (Ico). Tests are public.
* **Tests catch:** `range` where `Icc 1 n` is needed (`squares 4`), `Icc` where `Ico` is needed (`sumBetween 4 4`), `2 * i - 1` over `range n` (first term truncated), `range (b - a)` instead of a shifted set, empty and reversed ranges.

### 27. Filters, counting and closed forms (L35) · writing

* **Teaches:** `Finset.filter` (with `fun i => …`) and `.card`; a sum over a filtered set; `∏` and the empty product `1`; closed forms checked against the sum, with the order of operations in ℕ division (`n * (n + 1) / 2` is not `n * ((n + 1) / 2)`); casting to `ℚ` before dividing; negative terms in `ℤ` and how `-` and `^` combine.
* **Worked example:** `sumOdds` (a sum over a filter) and `triFormula n := n * (n + 1) / 2`.
* **Task:** `numDivisors n`, `cubeFormula n` (the closed form of 1³ + … + n³), `meanSquare n` (in ℚ), `altSum n` (in ℤ).
* **Tests catch:** `range (n + 1)` counting 0 as a divisor, `Ico 1 n` missing `n`, `n * (n + 1) / 2 ^ 2` and `n * ((n + 1) / 2)` inside the square, `n - 1` in the closed form, division in ℕ before the cast to ℚ, a mean over `Icc 1 n`, `-1 ^ i` (every term negative), a flipped sign, and an `Icc 1 n` that shifts the terms.

### 28. Spot the bug: sums (L38) · reading

* **Teaches:** auditing sums by writing out the set and testing small inputs; both ends of a range; a bug that shows only at one input (the junk value `0 ∣ 0`); casts placed after an ℕ division; a bug (squaring the sum instead of the terms) that needs two nonzero terms to show.
* **Task:** give `tn`, `dn`, `mn`, `en` on which the colleague's `triangle` (range vs Icc), `numDivisors` (`range (n + 1)` counts 0, wrong only at 0), `meanBelow` (ℕ division, then cast) and `evenSquares` (square outside the sum) are wrong.
* **Tests catch:** inputs on which the colleague's code still agrees with the right one (`tn = 0`, `dn ≥ 1`, an `mn` for which the division is exact, small `en`).

---

## Analysis World: real numbers

### 29. Limits (L39) · writing

* **Teaches:** `ℝ` (`\R`); real sequences `ℕ → ℝ`; the absolute value `|x|`;
  casts `(n : ℝ)`; `ε` (`\e`) and `∀ ε > 0`; the ε–N definition of a limit.
* **Worked example:** `BoundedSeq u := ∃ M, ∀ n, |u n| ≤ M`.
* **Task:** `ConvergesTo u a`.
* **Tests catch:** a missing `ε > 0` (no sequence converges, not even a
  constant one), and `∃ n` instead of `∀ n ≥ N` (accepts 0, 1, 0, 1, … as
  converging to 0).
* **Not caught:** `∃ N, ∀ ε > 0, …` (one `N` for every `ε`). Telling it apart
  needs a sequence such as `1 / (n + 1)`, and proving that it converges needs
  the Archimedean property, which the referee cannot find.

### 30. Continuity, Cauchy, subsequences (L40) · writing

* **Teaches:** three ε-sentences beside the `ε`-`N` limit: continuity as `∀ ε > 0, ∃ δ, (0 < δ ∧ ∀ x, |x - a| < δ → |f x - f a| < ε)` split into `IsDeltaFor` and `ContAt` (δ after ε, strict inequalities, distance from `a`, `f x` against `f a`); the Cauchy condition with two `∀` indices both `≥ N`; subsequences through a strictly increasing `φ : ℕ → ℕ` and the composite `fun n => u (φ n)`.
* **Worked example:** `ConvergesTo` (already done, from "Limits").
* **Task:** the player writes `IsDeltaFor`, `ContAt`, `IsCauchy` and `IsSubseqLimit`.
* **Tests catch:** `δ` allowed to be 0, `≤` instead of `<` on either side (δ = 1 too big; jump of exactly ε), `|x|` instead of `|x - a|`, `|f x - a|` instead of `|f x - f a|`, missing `ε > 0` in `ContAt` and in `IsCauchy`, `∃ δ` before `∀ ε`, `∃ n` or a free `n` instead of `∀ n ≥ N` (`0, 1, 2, …` accepted; `1, 0, 0, …` rejected), `u` instead of `u ∘ φ` converging, `φ` not strictly increasing (`φ n = 0`) or only weakly (`φ n = n / 2`).

### 31. Spot the bug: limits (L43) · reading

* **Teaches:** working out *which way* a definition is wrong (too strong or too
  weak) before looking for a counterexample.
* **Task:** Alice forgot `ε > 0` (too strong: no sequence converges), Bob wrote
  `∃ n` instead of `∀ n ≥ N` (too weak). Give a convergent sequence that Alice
  rejects and a divergent one that Bob accepts.
* **Tests catch:** a sequence that does not converge to the given limit, a
  convergent sequence for Bob, and one that never comes close.

---

## Structure Syntax World: declaring and using structures

### 32. Declaring a structure (L44) · syntax

* **Teaches:** `structure P where` with fields `name : type`; the three ways to build a value (`P.mk a b`, `⟨a, b⟩`, `{ x := a, y := b }`); reading fields with `p.x` and `Point.x p`; the order of fields.
* **Task:** `Point` is given; declare `Rectangle` (`width`, `height`) and `Fraction` (`num`, `den`); build `origin`, `p34`, `wide`, `threeQuarters`; write `perimeter` and `swapPoint` by reading fields.
* **Tests catch:** fields declared in the wrong order (`Rectangle.mk 7 2` has width 7; `Fraction` likewise), values built in the wrong order, `2 * w + h` instead of `2 * (w + h)`, `swapPoint` that does not swap.

### 33. Functions, updates and extends (L45) · writing

* **Teaches:** `namespace Point … end Point` and dot notation (`p.add q`), structures as results (fields in declared order), `{ p with y := e }` (unmentioned fields are copied, the new value may use the old), `structure Point3 extends Point where z : ℕ` (parent first in `mk`, inherited fields read and updated directly), truncated subtraction in ℕ. (Defaults and parameterised structures are no longer taught here; `Pair α` reappears in L55.)
* **Worked example:** `Point.add`, then `Point.up` with `with`, then `Point3 extends Point`.
* **Task:** `Point` and `Run extends Point` (field `steps`) are given. Write `Point.add`, `Point.dist2` (squared distance in ℕ), `Point.moveRight` (with `with`) and `Run.move` (x and steps grow by `k`, y stays: `with` on an inherited and an own field). Predictions: `dist2 ⟨7, 2⟩ ⟨2, 7⟩ = 50`, `Run.move` by 4 gives `steps = 4` (false, 11), keeps `y = 3`.
* **Tests catch:** swapped coordinates in `add`; `dist2` with truncated subtraction (⟨1, 1⟩ ⟨4, 5⟩, mixed signs ⟨4, 1⟩ ⟨1, 5⟩), only one coordinate, or the Manhattan distance; `moveRight` that sets `x := n`, moves `y`, or resets `y`; `Run.move` that sets `steps := k`, forgets the count, forgets to move, or rebuilds the point with `y = 0`.

### 34. Spot the bug: structures (L48) · reading

* **Teaches:** reading structure code critically: a `with` update reading the wrong field, a `with` that copies a field that must be reset, `⟨ , , ⟩` with fields in the wrong places, a field-by-field comparison where a lexicographic one was specified.
* **Task:** four colleague functions on `Version` (`bumpPatch`, `bumpMinor`, `setPatch`, `newer`); give counterexample inputs for each.
* **Tests catch:** counterexamples that do not actually separate the colleague's code from the right one (equal minor/patch, patch 0, etc.). Claim-style tests, `public: "all"`.

---

## Structure World: bundling data and axioms

### 35. Axioms, relations and models (L49) · writing

* **Teaches:** a field whose type is a statement is an *axiom* (`Even'` example); a structure on any type `(α : Type)` whose data is a relation `lt : α → α → Prop`; writing axioms with `∀`, `→`, `¬`; how the referee uses *models* (data that should, or should not, satisfy the axioms); irreflexive is not reflexive.
* **Worked example:** `Even'` (an axiom `val % 2 = 0`), then `Equivalence' (α : Type)` with `rel` and `refl : ∀ a, rel a a`.
* **Task:** `Interval` (`lo`, `hi`, axiom `lo ≤ hi`) and `StrictOrder' α` (`lt`, `irrefl : ∀ a, ¬ lt a a`, `trans`). Accepted: `<`, `>`, the always-false relation, `a % 2 < b % 2`. Rejected: `≤`, `=`, always-true, `≠`, "differ by exactly 1". Predictions: `Interval [5, 5]`, `≤` is not a strict order, the always-false relation is a strict order.
* **Tests catch:** a missing axiom; `<` for `≤` (rejects `[5, 5]`) or the reverse inequality in `Interval`; `lt a a` instead of `¬ lt a a` (rejects `<`); missing irreflexivity (`≤`, `=`, always-true slip in); missing or wrongly ordered transitivity (`≠`, "differ by 1" slip in). Asymmetry `lt a b → ¬ lt b a` is also accepted as the first axiom.

### 36. Metric spaces (L51) · writing

* **Teaches:** axioms of a distance `dist : α → α → ℤ` with an `↔` axiom (`dist a b = 0 ↔ a = b`), non-negativity (a real axiom because the target is ℤ), symmetry and the triangle inequality; which junk each direction/axiom excludes.
* **Task:** complete `Metric'` with `eq_zero`, `nonneg`, `symm`, `triangle`. Accepted models on four points: `|x-y|`, discrete metric, `2|x-y|`, truncated-difference distance. Rejected: `x-y`, `(x-y)^2`, zero distance, `x+y`, `max x y`, parity pseudo-distance, one-way (asymmetric) distance, constant 1, `-|x-y|`.
* **Tests catch:** (non-negativity is in fact a consequence of the other three axioms, so a player may leave it out: `0 = dist a a ≤ dist a b + dist b a = 2 dist a b`; a nice discussion) only `a = b → dist a b = 0` (zero distance, parity slip in); only `dist a b = 0 → a = b` (x+y, max, constant 1 slip in); missing symmetry (x-y, one-way); missing/reversed triangle inequality ((x-y)^2).

### 37. A colleague's groups (L52) · reading

* A colleague's `Group'` has associativity, a **left** identity and a
  **right** inverse. It compiles and every group is an instance, but it is
  not the theory of groups.
* **Part A, break it:** give a junk model on `Bool` that satisfies the
  colleague's axioms but is not a group (answer: `a * b = b`).
* **Part B, fix it:** write `Group₂`. It is checked against a zoo of models:
  ℤ, `Bool` under xor, ℤ/3 and the non-commutative S₃ must be models; `a * b = b`
  (three carriers), (ℕ, +) and (`Bool`, and) must each break some axiom.
  Adding `mul_comm` "to be safe" fails on S₃, and the report names it.

---

## Classes World: one notation, many types

### 38. Classes and instances (L53) · syntax

* **Teaches:** `class C (α : Type) where field : …`, `instance : C T where field := …` (optionally named), calling `Size.size x`, instance resolution ("failed to synthesize"), `inferInstance`, a function with an instance argument `[Size α]`.
* **Task:** write three instances of a given class `Size`: `String` (length), `List ℕ` (number of entries), a player-visible structure `Rect` (area).
* **Tests catch:** list size taken as the sum instead of the length (`[7]`, `[10, 20]`), the area replaced by sum or perimeter (`Rect.mk 0 5`, `1 × 9` against `3 × 3`), a constant size for strings.

### 39. Standard instances (L54) · writing

* **Teaches:** the classes behind notation: `Add`, `Neg`, `Sub`, `Zero` (numeral `0`), and the general `HAdd α β γ`; anonymous constructor `⟨a, b⟩`; `deriving DecidableEq`; instances using each other.
* **Task:** give the structure `Vec` (two integers) the instances `Add`, `Zero`, `Neg`, `Sub`, and `HAdd Vec ℤ Vec` (shift both coordinates).
* **Tests catch:** `sub` with its arguments reversed, `neg` changing one coordinate, `zero` not the origin, shift of one coordinate, mixed-up coordinates in `add`; a deleted instance (checks); consistency (`v + -v = 0`, `v - v = 0`).

### 40. Instances that depend on instances (L55) · writing

* **Teaches:** conditional instances `instance {α} [Add α] : Add (Pair α)`, chaining of instance search (`Pair (Pair ℕ)`, `Pair (ℕ × ℕ)`, `List (Pair String)`), why a function needs `[Size α]` in its signature, `class … extends …`.
* **Task:** complete `Add (Pair α)`, `Size (Pair α)`, `Size (List α)`, `largest [Size α] (xs : List α)` and `heavy [Weighted α] (a : α)`.
* **Tests catch:** list size as length, size of only the first component, `largest` as sum or first entry, `heavy` using the wrong fields, swapped coordinates, an instance specialised to `ℕ` (checks), nesting.

### 41. Spot the bug: classes (L57) · reading

* **Teaches:** reading instance code critically: `+` that is not associative, an instance that ignores part of its input, two instances (`Ord`, `Max`) that Lean never checks agree.
* **Task:** give counterexamples: three numbers with `(a + b) + c ≠ a + (b + c)` for averaging marks, a list whose colleague-`Size` is not its sum, two versions where `max` returns a lower one according to `compare`.
* **Tests catch:** equal numbers (associative by luck), a list whose ignored entries are all 0, versions where `max` and `compare` agree.

---

## Faithfulness World: auditing a formal statement

### 42. The AI proved the infinitude of primes! (L58) · auditing

* **Teaches:** the audit checklist (read the formula in words, find the missing
  ingredient, cheapest witness, check definitions on 0/1/2, toy worlds); that a
  true, compiling proof says nothing about faithfulness; that
  `∀ n, ∃ p, P p ∧ p ≠ n` means only "at least two", while "infinitely many"
  needs `n < p`.
* **Task:** the AI proves `∀ n, ∃ p, IsPrime p ∧ p ≠ n` (with an `IsPrime` that
  forgot `2 ≤ p`). The player writes `Unbounded P` (the faithful statement,
  for any `P`), a finite counterexample world `smallWorld` (numbers in 2..100,
  at least two of them), and `fakePrime` (a number the AI's `IsPrime` accepts
  but `Nat.Prime` rejects: 1).
* **Tests catch:** `p ≠ n` instead of `n < p` (the world "2 and 3"), `P p → n < p`
  (vacuous in the empty world), `∃ p, ∀ n` (all numbers), worlds with one number
  (AI's claim false), infinite worlds, worlds containing 0 or 1, and the fake prime
  0 (which the AI's `IsPrime` rejects) or a real prime.

### 43. The AI proved the Collatz conjecture! (L59) · auditing

* **Teaches:** the "cheapest witness" failure (`∃ k, o n k ≤ n` holds at `k = 0`),
  `=` vs `≤` (junk value 0 satisfies `≤ 1`), junk values (`0 / 2 = 0`, `0 - k = 0`:
  the start 0 is stuck, so "positive" is a real hypothesis), `∀ n ∃ k` vs
  `∃ k ∀ n`; auditing by replacing the process with toy processes.
* **Task:** the AI's `AIClaim o := ∀ n, ∃ k, o n k ≤ n` is proved by `k = 0`.
  The player writes `Collatz o` (from every positive `n`, some `o n k = 1`), a
  lazy process `lazyWorld` where the AI's claim holds but the real one fails, and
  a start `stuckStart` (0) that the AI's `step` leaves fixed.
* **Tests catch:** `≤ n` (counting up), `≤ 1` (falls to 0), missing `0 < n`
  (counting down), swapped quantifiers (process "stays n until step n, then 1"),
  a non-process or non-failing `lazyWorld`, and `stuckStart` = 1 or 2.

### 44. The AI proved Goldbach! (L60) · auditing

* An "AI" formalises Goldbach as
  `∀ n, 2 < n → n % 2 = 0 → ∃ p q, IsPrime p ∧ IsPrime q → p + q = n` and
  proves it in one line. (`→` binds weaker than `∧`, so `p = 0` is a witness.)
* **Task:** `GoldbachFor (P : ℕ → Prop)`, Goldbach relative to an arbitrary
  notion of "prime". You cannot test a statement nobody can prove, but you can
  test it in toy worlds where you know the answer:

  | World | Expected | Catches |
  |---|---|---|
  | everything is prime | true | hypotheses written as conjuncts |
  | primes = odd numbers | true | forgetting "even" |
  | primes = numbers ≥ 2 | true | `2 ≤ n` instead of `2 < n` |
  | nothing is prime | false | the AI's precedence bug |
  | only 2 is prime | false | the AI's precedence bug |
  | real primes | open | "proved an open problem: probably vacuous" |

---

## Topology World: a first course in topology (twelve levels)

A second course that reuses the habits of the first. It starts from sets and the
`∀`, `∃`, `→`, `∧` of the Quantifiers world, builds a topology from its three axioms,
and ends with compactness, connectedness and convergence. Every level is a *writing*
level in which the traps are mathematical: a definition that compiles and is false for
a topology on two points, a continuous bijection that is not a homeomorphism, a basis
that is not closed under intersection. T9 ("Bijective need not mean homeomorphic") is the
*reading* level of the world: the player refutes a colleague's claim with witnesses.

Because the referee cannot invent a set to witness a claim, the hard facts about a
definition (a family that is not closed under unions, `{0}` is not open in the
cofinite topology) are *signature checks*: Lean proofs that accept the right definition
and reject the wrong ones with a message. The hidden tests carry the concrete claims that do
settle, on small spaces (`Bool`, `Fin 3`, the discrete, indiscrete and Sierpiński
topologies), and the predictions. The prefixed IDs (`T1`, `T4`–`T10`, `T12`–`T15`; merged levels leave gaps) are the directory names,
the URL segments and the players' saved-progress keys; the levels come after L60.
`docs/topology-curriculum.md` is the contract for the exercises.

### T1. Sets and families (T1) · writing
* **Teaches:** `∩`, `∪`, images `f '' s` and preimages `f ⁻¹' t`, a family of sets `C : Set (Set α)`, `D ⊆ C`,
  `⋃₀ D` and `⋂₀ D` with the conventions `⋃₀ ∅ = ∅` and `⋂₀ ∅ = univ`, and "closed under an operation". (Basic `∈`, `⊆`,
  `∅` and set-builder notation come from the Library world's "Sets" level, relations from "Relations".)
* **Worked example:** `ClosedUnderSubsets C`.
* **Task:** `IsCover s C` (every point of `s` lies in some member), `ClosedUnderUnions C` (over every subfamily,
  the empty one too), `ClosedUnderBinaryIntersections C` (pairs only), and a `counterexampleMap : Bool → Bool` for which the image
  of an intersection differs from the intersection of the images. Predictions: `{0, 1}` is covered by `{{0}, {1}}`; the empty
  family is closed under unions (it is not: `∅` is missing); it is closed under binary intersections.
* **Tests catch:** a cover that needs one member for all points, `⋃₀ C = s`, or "some point"; unions of pairs or of nonempty
  subfamilies only; binary intersections written with `∪` or as arbitrary intersections; an injective map (the identity or the swap) as
  the counterexample.

### T2. The definition of a topology (T4) · writing
* **Teaches:** a topology as a structure (data `IsOpen` and three axioms): `univ` is open, any union of open sets is open (`⋃₀ C`), the intersection of two open sets is open; `∅` follows from the empty union; why arbitrary intersections cannot be an axiom (`⋂ (-1/n, 1/n) = {0}`).
* **Worked example:** `structure MyCover (α) where Members : Set (Set α); covers : ∀ x, ∃ U ∈ Members, x ∈ U`.
* **Task:** complete the three axiom fields of `MyTopology`.
* **Tests catch:** over-strong axioms reject real topologies (discrete on `ℕ`, `{∅, univ}` and `{∅, {true}, univ}` on `Bool` must be accepted); `{∅}`, the empty family, and `{{true}, {false}}` (no `univ`, no `∅`) must be rejected. The other slips (`∪` for `∩`, binary instead of arbitrary unions, an unconditional union axiom, arbitrary intersections, `IsOpen ∅` instead of `IsOpen univ`) are rejected by the signature checks, since the referee cannot invent witness sets.

### T3. Standard examples of topologies (T5) · writing
* **Teaches:** the four ready-made constructions `discrete α`, `indiscrete α`, `particularPoint p`, `cofinite α` and what `τ.IsOpen s` says in each; Sierpiński space as the particular-point topology at `true`.
* **Worked example:** `discreteOnFin3 : MyTopology (Fin 3) := discrete (Fin 3)`.
* **Task:** build `discreteOnNat`, `indiscreteOnNat`, `sierpinskiSpace`, `particularPointAtZero`, `cofiniteOnNat` from verbal descriptions.
* **Tests catch:** discrete and indiscrete swapped; Sierpiński as discrete, indiscrete, or at `false` instead of `true`; the particular point `1` instead of `0`; cofinite replaced by discrete, indiscrete or particular-point (the signature check shows `{0}` is not open in the cofinite topology on `ℕ`, which the referee cannot refute). The library name `sierpinski` is accepted as well.

### T4. Closed sets and closure (T6) · writing
* **Teaches:** closed = open complement (and that closed is not "not open"); interior as the union of all open subsets; closure as the intersection of all closed supersets; `⋂₀` (`\I0`) as the twin of `⋃₀`; set-builder families such as `{U | τ.IsOpen U ∧ x ∈ U}`; dense (closure is everything) and clopen.
* **Worked example:** `OpenAround τ x` (the open sets around a point) and `Cell τ x := ⋂₀ OpenAround τ x` (in Sierpiński space `Cell sierpinski true = {true}`, `Cell sierpinski false = univ`).
* **Task:** `MyClosed`, `MyInterior`, `MyClosure`, `Dense`, `Clopen`. Predictions: the closure of `{true}` in Sierpiński space is everything; `{true}` is closed there (false); the interior of `{false}` is empty; `{true}` is dense in the discrete topology (false).
* **Tests catch:** closed defined as open or as not open (`{true}` in Sierpiński, discrete and indiscrete `Bool`, `∅` and `univ`); closure by a union (everything) or without `s ⊆ C` (always empty) or over open sets; interior by an intersection or over closed sets; `Dense` as "nonempty" (`{false}` is not dense in Sierpiński space, `{true}` is not dense in the discrete topology); clopen as "open or closed" or as just "open".

### T5. Bases and generated topologies (T7) · writing
* **Teaches:** a basis covers and refines intersections (`x ∈ U ∩ V` has `W` with `x ∈ W ⊆ U ∩ V`), `U ∩ V` need not be a member; a basis is not a topology; the generated opens (every point of `s` has a member of `B` inside `s`, so `∅` is open); a basis need not be closed under intersection, so a "closed under ∩" test is too strict.
* **Worked example:** `FinerThan B C := ∀ U ∈ B, ∃ V ∈ C, U ⊆ V`.
* **Task:** `CoversBy`, `IntersectionRefines`, `GeneratedOpen`; then read a colleague's `NaiveBasis` (covers and closed under `∩`) and give two members `firstCell`, `secondCell` of `cells = {{0,1,2},{1,2,3},{1},{2}}` whose intersection is not a member. Predictions: `cells` refine intersections; `{{0,1},{1,2}}` does not; `{1,2}` is open in the topology generated by `cells`; `{0,1}` is not.
* **Tests catch:** a covering test that is vacuous or only "nonempty"; refinement demanded as `U ∩ V ∈ B` (rejects `cells`), only inside `U`, without the point `x` (rejects `{{true},{false}}`, whose members do not overlap); generated opens as "is a member" (`{1,2}`), without `U ⊆ s` (`{0}`), without `x ∈ U` (`{0,1}`), or nonempty only (`∅`); witnesses that are not members or whose intersection is a member.

### T6. Continuous maps (T8) · writing
* **Teaches:** continuity as inverse images of open sets of the target; `f ⁻¹' s` against `f '' s`; open maps; that neither property implies the other.
* **Worked example:** `Pullbacks τt f := {t | ∃ s, τt.IsOpen s ∧ t = f ⁻¹' s}`.
* **Task:** `MyContinuous`, `MyOpenMap`, and two maps on `Bool`: `continuousNotOpen` (continuous from `discrete Bool` to Sierpiński, not open) and `openNotContinuous` (open from Sierpiński to `discrete Bool`, not continuous). Predictions: the identity `discrete → sierpinski` is continuous (true) and open (false); the identity `sierpinski → discrete` is continuous (false) and open (true).
* **Tests catch:** continuity written with direct images, with `∃`, or with no hypothesis on `s`; open map written with preimages or with `∃`; the identity in the wrong direction between discrete, indiscrete and Sierpiński space; the swap of Sierpiński space; constant maps (continuous, not open); a constant `true` map offered as non-open or as non-continuous.

### T7. Bijective need not mean homeomorphic (T9) · reading
* **Teaches:** a homeomorphism is a map with an inverse, both inverse laws and continuity in both directions (`Function.LeftInverse`, `Function.RightInverse`); a continuous bijection is not enough.
* **Worked example:** the swap `not` of Sierpiński space is bijective and its own inverse, but not even continuous.
* **Task:** complete the four fields of `MyHomeomorph`; then refute a colleague's `ColleagueHomeo` (continuous bijection) by giving two topologies on `Bool`, a continuous `badMap` and its inverse `badInv`, which is not continuous. Predictions: four `#expect_model`/`#expect_not_model` claims about `not` and `id` between discrete, indiscrete and Sierpiński `Bool`.
* **Tests catch:** a missing or duplicated inverse law (a map from a one-point space into `Bool`), swapped or duplicated continuity fields (identity from discrete to indiscrete and back), vacuous fields (swap of Sierpiński space); in the counterexample, a map that is not continuous, an inverse that is continuous (a homeomorphism), or maps that are not inverse to each other.

### T8. Subspace and product (T10) · writing
* **Teaches:** the subspace topology (`s` is open in `A` when `s = A ∩ U` for an open `U`) and the product topology as
  `induced fst ⊓ induced snd`; that open in `A` is not open in the whole space; finite boxes in a product of any index type.
* **Worked example:** `pullbackTopology f τ := TopologicalSpace.induced f τ`.
* **Task:** `SubspaceOpen τ A s`, `subspaceTopology τ A` (via `induced Subtype.val`), `productTopology`, and `FiniteBox S U`
  (coordinates outside `S` are free, `S = ∅` restricts nothing, each coordinate has its own set). Predictions: `{1}` is open in
  the subspace `{1, 2}` of the particular-point topology on `Fin 3` (true) but not in `{0, 1}`; the all-`false` function is in the
  box over `∅`.
* **Tests catch:** relative openness as ambient openness, as `s ⊆ U`, or by comparing traces only; a discrete product or one that
  looks at the first coordinate only; `∃` instead of `∀` in a box, one set for every coordinate, a box that restricts every
  coordinate. Product topologies for which a projection is not continuous are rejected by signature checks.

### T9. Compactness (T12) · writing
* **Teaches:** open covers, finite subcovers (`Finset`, `↑F ⊆ C`, `⋃₀ ↑F = univ`), compactness as "every open cover has a finite subcover"; the infinite discrete `ℕ` is not compact.
* **Worked example:** the cover `{{true}, {false}, univ}` of discrete `Bool` with the finite subcovers `{univ}` and `{{true}, {false}}`.
* **Task:** define `MyCompact` and `singletonCover` (the one-point sets `{n}` of `ℕ`).
* **Tests catch:** definitions that are too weak (`True`, an unrestricted or non-finite subfamily, a subfamily not inside `C`) or too strong ("some member is already `univ`"); a cover with `∅`, supersets or pairs; the check proves in Lean that the cover has no finite subcover, i.e. `¬ MyCompact (discrete ℕ)`.

### T10. Connectedness (T13) · writing
* **Teaches:** separations, connectedness as the absence of a separation, clopen sets, and that disconnected means "has a nontrivial clopen set".
* **Worked example:** `Fin 3` with opens `∅`, `{0}`, `{1, 2}`, `univ`: `{0}` and `{1, 2}` form a separation and `{0}` is clopen.
* **Task:** define `MyConnected` and `HasNontrivialClopen`.
* **Tests catch:** a forgotten condition (disjointness, cover, openness), `∧` instead of `∨` in the conclusion; a clopen definition missing `U ≠ ∅`, `U ≠ univ` or the open complement; one-point, indiscrete and Sierpiński spaces are connected, discrete `Bool` is not, and the two definitions must be equivalent (checked by a Lean proof).

### T11. Separation axioms (T14) · writing
* **Teaches:** T0, T1 and Hausdorff as three strengths of "open sets tell two different points apart"; the vacuous case of a one-point space; strictness of the implications.
* **Worked example:** the chain topology `∅`, `{0}`, `{0, 1}`, `univ` on `Fin 3` is T0 but not T1.
* **Task:** define `MyT0`, `MyT1`, `MyHausdorff`.
* **Tests catch:** T0 requiring both directions, T1 equal to T0 (Sierpiński), missing openness or distinctness, Hausdorff without disjointness or equal to T1; indiscrete spaces fail every axiom, discrete spaces are T1; checks: Sierpiński is T0, the cofinite topology on `ℕ` is T1 but not Hausdorff.

### T12. Neighbourhoods, filters and convergence (T15) · writing
* **Teaches:** a neighbourhood contains an open set around the point (and need not be open); convergence as eventual membership in every neighbourhood; Mathlib's `nhds` and `Tendsto u atTop (nhds x)`; limits in non-Hausdorff spaces are not unique.
* **Worked example:** "eventually in a set": `n` is eventually in `{m | 10 ≤ m}`, `n % 3` is eventually in `{0, 1, 2}` but not in `{0}`.
* **Task:** define `IsNeighbourhood`, `MyConverges`, `MathlibConverges`, `NeighbourhoodFilter`, and a sequence `dualLimitSequence` in Sierpiński space converging to both `true` and `false`.
* **Tests catch:** "contains `x`" instead of "contains an open set around `x`" (indiscrete `{3, 4}`, Sierpiński `{false}`); `∃ n` or `∀ n` instead of eventually; an alternating or constant-`false` dual limit; checks: discrete convergence is eventual equality, and limits are unique in a Hausdorff space (a Lean proof using both definitions).

## How the skills build

The numbers are the positions shown in the game (the directory ids are in the table above).

| Skill from … | is used in … |
|---|---|
| `def`, types, application, `%` (1) | everything |
| `if` and comparisons (2) | 5 onwards; decidability in 22 |
| recursion (3) | 4 ("Challenge: counting") |
| reading code, counterexamples (5) | 8, 11, 16, 25, 28, 31, 34, 37 (part A), 41, 42–44 |
| `Prop` and predicates (6) | 7 onwards |
| `∧ ∨ ¬`, precedence (7) | 8, 10, 15, 16, 22, 25, 44 |
| casts and junk values (9–10) | 11, 29 (`(n : ℝ)`), 44 |
| `∀`, function arguments (12) | 13–20, 29, 31, 44 |
| `→` versus `∧` (15) | 16, 17, 44 (the Goldbach bug) |
| `∃` and quantifier order (13–14) | 16, 17, 20, 21, 29, 31, 44 |
| bounded quantifiers (15) | 16, 17, 21, 29, 31 |
| choosing tests (20) | 44 (toy worlds are tests for a statement) |
| sets (21) | 22 (`Between` in any `Preorder`), 25, T1 |
| library names, dot notation (22) | 9 introduces dot notation; 25, 37 |
| classes `[Preorder α]` (22) | 38 (structures are the next step towards classes) |
| `∑`, `Finset.range`, `Finset.filter` (26–28) | (not used later yet) |
| `structure`, `⟨ ⟩`, `{ v with … }` (32–34) | 35–37, 38–41 (instances are built with them) |
| `class` and `instance` (38–41) | 42–44 (what a formalisation hides in `+` and `max`) |
| `structure` and axioms (35) | 36–37, T2 (the axioms of a topology) |
| quantifiers, sets (12–15, 21) | T1–T12 (every topology definition) |
| counterexample witnesses (5, 16) | T1, T5, T7, T8 |
| `Tendsto` and limits (29) | T12 (`nhds` and neighbourhoods) |

## Not covered yet

These parts of Lean and Mathlib still have no level:

* **Mathlib's algebraic hierarchy:** `Group G` with `*`, `1`, `⁻¹` notation, as
  opposed to a plain structure like the one in "A colleague's groups".
* **`Bool` versus `Prop`:** `==` versus `=`, `decide`, and the automatic
  coercion between them.
* **`noncomputable`,** `Classical`, and definitions that cannot be evaluated.
* **Other data types:** `Option`, and `List` and `Fin n` beyond the little the later
  worlds use of them.
