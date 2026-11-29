/-
# Divisibility, primes, dot notation

*A new project. The Prover says it proved there are infinitely many primes, and you'll
audit that claim in {{level:infinitely-many-primes}}. First the team needs divisibility,
stated exactly, junk values included.*

```lean
a ∣ b            -- a divides b (type \|): ∃ c, b = a * c
Nat.gcd a b      -- the greatest common divisor, a number: Nat.gcd 12 8 = 4
Nat.Coprime a b  -- Nat.gcd a b = 1
Nat.Prime p      -- p is prime
```

`a ∣ b` is a proposition, read straight from its definition. `Nat.gcd a b` is a number,
defined by Euclid's algorithm.

## Dot notation

Since `p : ℕ`, Lean reads `p.Prime` as `Nat.Prime p`: it looks up `Prime` in the namespace
`Nat`, the name of `p`'s type. This works on any expression in brackets, as in
`(p + 2).Prime`. The same rule applies to proofs. A proof's "type" is the statement it
proves, so the namespace comes from the head of that statement. Two Mathlib theorems:

```lean
theorem Nat.Prime.two_le {p : ℕ} (hp : p.Prime) : 2 ≤ p
theorem Nat.Coprime.dvd_of_dvd_mul_left {k m n : ℕ} (H1 : Nat.Coprime k m) (H2 : k ∣ m * n) : k ∣ n
```

The second says: if `k` is coprime to `m` and divides `m * n`, it divides `n`. The
coprimality is needed: `4 ∣ 2 * 2` but `4 ∤ 2`. Given `H1 : Nat.Coprime k m`, you can write
it `H1.dvd_of_dvd_mul_left H2`.

## Two kinds of prime

`Nat.Prime p` is the prime numbers you know. Mathlib also has `Prime x` (no namespace), for
any commutative ring or monoid: `x` is not `0`, not a unit, and `x ∣ a * b` implies
`x ∣ a` or `x ∣ b`. On ℕ the two agree. On ℤ only `Prime` makes sense.

## Junk values

On ℕ, `a / 0 = 0` (see {{level:junk-values}}). So a formula with a division has *some*
value at zero, not an error. Work it out before you run.

:::more How Mathlib defines a prime
`#print Nat.Prime` shows `fun p => Irreducible p`: a natural number is prime when it is
irreducible in the monoid ℕ (not a unit, and not a product of two non-units). The
"only divisors are 1 and p" form is a theorem, not the definition:

```lean
Nat.Prime.eq_one_or_self_of_dvd : Nat.Prime p → ∀ m, m ∣ p → m = 1 ∨ m = p
Nat.prime_iff : Nat.Prime p ↔ Prime p     -- the two kinds of prime agree on ℕ
```

So when an AI statement defines its own `IsPrime`, compare it with these, not with your
memory of a textbook. For a concrete number, `norm_num` or `decide` proves
`Nat.Prime 97`.
:::

:::more Divisibility is a proposition, `%` is a number
`a ∣ b` unfolds to `∃ c, b = a * c`, which says nothing about computing. Lean links it to
the remainder by a theorem, `Nat.dvd_iff_mod_eq_zero : m ∣ n ↔ n % m = 0`. The theorem
holds even at `m = 0`, thanks to the convention `n % 0 = n`: so `0 ∣ n` exactly when
`n = 0`, and `0 ∣ 0` is true (take `c = 0`). `Nat.Coprime m n` is reducible to
`Nat.gcd m n = 1`, so lemmas about `gcd` apply to it directly. For integers, `Int.gcd`
returns a natural number.
:::

## Your task

1. `TwinPrime p`: `p` and `p + 2` are both prime.
2. `PrimitiveTriple a b c`: `(a, b, c)` is a primitive Pythagorean triple:
   `a² + b² = c²`, and the three numbers have no common factor greater than 1.
3. `lcm' a b`: the least common multiple, by the formula `a b / gcd(a, b)`.
4. Answer the three questions.
-/
namespace L20

def TwinPrime (p : ℕ) : Prop := sorry

def PrimitiveTriple (a b c : ℕ) : Prop := sorry

def lcm' (a b : ℕ) : ℕ := sorry

def q1 : Fin 4 := sorry
def q2 : Fin 4 := sorry
def q3 : Bool := sorry

end L20
