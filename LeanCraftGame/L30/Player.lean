/-
# Instance arguments in the wild

*Sam states a fact about `ZMod p`, the integers modulo a prime `p`, and Lean refuses it.
Sam did assume that `p` is prime. Noor: Lean has to *find* that assumption, and it only
looks in one place.*

```lean
statement samDiv (p : ℕ) (hp : p.Prime) (a b : ZMod p) (hb : b ≠ 0) : a / b * b = a
-- failed to synthesize instance of type class
--   HDiv (ZMod p) (ZMod p) ?m
```

## How Lean finds instances

When a term needs a class, here `HDiv` for `/`, Lean runs **instance search**: it tries the
declared instances, and the ones they lead to through `extends` (a `Field` gives a
`CommRing`, which gives a `Ring`, …), until one fits. Two ways to ask Lean directly:

```lean
#synth Field ℚ                         -- prints the instance it finds: Rat.instField
example : Field ℚ := inferInstance      -- compiles exactly when the search succeeds
```

The search looks only at instances and at the instance arguments `[…]` in scope. It never
looks at ordinary hypotheses like `hp`, and it doesn't prove theorems.

## Hypotheses as instances: `Fact`

`ZMod n` is a commutative ring for every `n`, but a field only when `n` is prime. Mathlib
declares that instance with an instance argument:

```lean
instance ZMod.instField (p : ℕ) [Fact p.Prime] : Field (ZMod p)
```

`Fact P` is a class with a single field, a proof of the proposition `P`. Wrapping a
hypothesis in `Fact` turns it into something instance search can see. So a statement about
the field `ZMod p` takes `[Fact p.Prime]` where a paper says "let `p` be prime". This is how
Mathlib's own lemmas read:

```lean
ZMod.pow_card : ∀ {p : ℕ} [Fact (Nat.Prime p)] (x : ZMod p), x ^ p = x
```

## Your task

1. `divMul`: for a prime `p` and `a, b ∈ ZMod p` with `b ≠ 0`, `(a / b) · b = a`.
2. `fermat`, Fermat's little theorem in `ZMod p`: for a prime `p`, every nonzero `a ∈ ZMod p`
   has `a^(p−1) = 1`.
3. For each snippet in the questions, does instance search succeed? Predict first, then
   check in the editor with `example : … := inferInstance`.

:::more `Fact p.Prime`
`Fact P` is declared `class Fact (p : Prop) : Prop` with one field, `out : p`. In a
statement, write `[Fact p.Prime]`. In a proof that only has `hp : p.Prime`, the line
`haveI := Fact.mk hp` puts the instance in scope. A few instances exist outright:
`Nat.fact_prime_two` and `Nat.fact_prime_three`, so `Field (ZMod 2)` needs nothing.
:::

:::more Asking Lean
`#synth C` prints the instance Lean finds for the class `C`, or fails with the same
`failed to synthesize` error as your code. `inferInstance` is the term "whatever instance
search finds", and `inferInstanceAs C` does the same at a given type. To watch the search
step by step, put `set_option trace.Meta.synthInstance true in` before a command.
:::

:::more Search details
Some class arguments are *out-params*: Lean computes them instead of matching them. In
`HDiv α β γ` the result type `γ` is one, which is why the error above shows `?m`.
*Default instances* settle a type when nothing else does: a bare numeral `2` becomes a
natural number because `instOfNatNat` is a default instance for `OfNat`.
:::
-/
import Mathlib.Tactic
import Mathlib.Data.ZMod.Basic
import Mathlib.FieldTheory.Finite.Basic
import Mathlib.Data.Complex.Basic

namespace L30

-- for a prime p and a, b ∈ ZMod p with b ≠ 0: (a / b) * b = a
statement divMul : sorry

-- Fermat's little theorem in ZMod p
statement fermat : sorry

-- Question 1: Field (ZMod 7)
def q1 : Bool := sorry
-- Question 2: Fintype (ZMod 12)
def q2 : Bool := sorry
-- Question 3: LinearOrder ℂ
def q3 : Bool := sorry
-- Question 4: Inv ℕ
def q4 : Bool := sorry
-- Question 5: Fintype (Fin 3 → Bool)
def q5 : Bool := sorry
-- Question 6: DecidableEq ℝ
def q6 : Bool := sorry

end L30
