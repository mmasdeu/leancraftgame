/-
# Infinitely many primes

*"The AI proved the infinitude of primes!" Lean accepts the proof. Noor's question: does
the **statement** say what the announcement claims? This level is your audit.*

Euclid's theorem, as Mathlib states it:

```lean
theorem Nat.exists_infinite_primes (n : ℕ) : ∃ p, n ≤ p ∧ Nat.Prime p
```

For every bound `n` there's a prime at least `n`. That's "infinitely many" in quantifiers.

## How to audit

1. **Read the statement out loud**, quantifier by quantifier.
2. **Check definitions at the borders**: `0`, `1`, `2`.
3. **Try toy worlds.** Swap "prime" for a made-up notion where you know the answer. If the
   statement holds with only finitely many "primes", it doesn't say "infinitely many".

The Prover's statement works for any notion `P`, which makes step 3 easy:

```lean
def IsPrime (p : ℕ) : Prop := ∀ d, d ∣ p → d = 1 ∨ d = p
def AIClaim (P : ℕ → Prop) : Prop := ∀ n, ∃ p, P p ∧ p ≠ n
theorem ai_primes : AIClaim IsPrime := …     -- Lean accepts the proof
```

Compare `IsPrime` with `Nat.Prime` (see {{level:divisibility}}) at the borders `0` and `1`.

The referee settles a toy world by checking numbers one by one, so give it a short rule
built from `=`, `≤`, `%`, `∧`, `∨`, such as `fun p => p % 3 = 1 ∧ 10 ≤ p`. A rule such as
"a prime below 100" needs far more work and may come back ❓. A ❓ is never a ❌, but the
level clears only when every test shows ✅.

## Your task

1. `Unbounded P`: an honest "infinitely many numbers satisfy `P`".
2. `smallWorld`: a toy "prime", using only numbers between 2 and 100, where the Prover's
   claim holds but there are only finitely many "primes".
3. `fakePrime`: a number the Prover's `IsPrime` accepts but `Nat.Prime` rejects.
4. State Euclid as Mathlib does (`euclid`), and its variant for primes `p` with
   `p % 4 = 3` (`euclid_mod4`: for every `n` a prime `p ≥ n` with `p % 4 = 3`). The referee
   compares a chain of `∧` in the order written, so write it "bound, prime, remainder".
5. Answer the question.

:::more Three ways to say "infinitely many"
For `P : ℕ → Prop` these say the same thing, and Mathlib uses all three:

```lean
∀ n, ∃ p, n ≤ p ∧ P p              -- unbounded, as in Nat.exists_infinite_primes
{p | P p}.Infinite                  -- the set is infinite
∃ᶠ p in Filter.atTop, P p           -- "frequently", in the language of filters
```

`Nat.frequently_atTop_iff_infinite` turns the third into the second. Filters come in
{{level:filters}}.
:::

:::more Mathlib's Euclid
`Nat.exists_infinite_primes` is the unbounded form, and `Nat.infinite_setOfPred_prime :
{p | Nat.Prime p}.Infinite` the set form. In older code the second is called
`Nat.infinite_setOf_prime`. The pinned Mathlib still accepts that name but marks it
deprecated: a rename like this is why an AI's proof can cite a lemma that no longer exists
under that name.
:::
-/
namespace L23

def IsPrime (p : ℕ) : Prop := ∀ d, d ∣ p → d = 1 ∨ d = p

def AIClaim (P : ℕ → Prop) : Prop := ∀ n, ∃ p, P p ∧ p ≠ n

def Unbounded (P : ℕ → Prop) : Prop := sorry

def smallWorld : ℕ → Prop := sorry

def fakePrime : ℕ := sorry

statement euclid : sorry

statement euclid_mod4 : sorry

def q1 : Bool := sorry

end L23
