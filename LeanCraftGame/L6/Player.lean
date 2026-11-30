/-
# Finding lemmas

*The AI's AM-GM file cites a dozen Mathlib lemmas by name. Noor's rule: before you trust a
name, find the lemma yourself and read what it says. Mathlib has more than 200 000 of them,
so you need to know how they are named.*

## How Mathlib names a lemma

A name reads the statement aloud, with symbols as words: `le` is `≤`, `lt` is `<`, `dvd`
is `∣`, `pos` is `0 <`, `nonneg` is `0 ≤`, `ne_zero` is `≠ 0`, `sq` is `^ 2`, `abs` is
`|·|`. Then:

* The **conclusion comes first**, and the hypotheses follow `_of_`, in order:
  `Nat.pos_of_ne_zero : n ≠ 0 → 0 < n`.
* `_iff_` (or a trailing `_iff`) marks an `↔`; `comm`, `assoc`, `antisymm` name the law.
* A **namespace** prefix says what the lemma is about: `Nat.`, `Real.`, `Finset.`. A lemma
  about a predicate lives in its namespace: `Nat.Prime.eq_one_or_self_of_dvd` starts from
  `p.Prime` (the dot notation `hp.eq_one_or_self_of_dvd` finds it from `hp : p.Prime`).
* Suffixes: `₀` for the version with a zero in a group-like setting (`le_div_iff₀`), `'` for
  a variant of the unprimed lemma, `_left` and `_right` for which side changes.

## Checking a guess

Guess a name, then ask Lean: `#check @Nat.pos_of_ne_zero` prints its full statement, and
an unknown name gives `unknown identifier`. Lean can also search for you. Write the fact as
an `example` and ask:

```lean
example (n : ℕ) (h : n ≠ 0) : 0 < n := by exact?
```

`exact?` replies `Try this: exact Nat.zero_lt_of_ne_zero h`: another lemma with the same
statement (Mathlib often has several). It is a search tool, and it only finds lemmas that
say what you wrote.

## Your task

Find a Mathlib lemma for each fact. Each answer line is `alias fact1 := sorryAx`: replace
`sorryAx` (Lean's name for a `sorry`) by the lemma's name. `alias` gives a lemma a second
name, so `fact1` then says what the lemma says, and the referee checks that this is the
fact asked for. The variables are natural numbers in facts 1 and 2, reals in 3 to 5.

1. If `a ∣ b` and `b ∣ a`, then `a = b`.
2. A prime number is at least 2.
3. If `a < b` and `b ≤ c`, then `a < c`.
4. If `0 < c`, then `a / c ≤ b` if and only if `a ≤ b * c`.
5. `|a - b| = |b - a|`.

Then answer the questions below the lesson.

:::more Naming conventions in full
Types and `Prop`-valued definitions are written in `UpperCamelCase` (`Nat.Prime`,
`Function.Injective`), lemmas in `snake_case`, and a lemma about `Nat.Prime` turns the
name into `prime` (`Nat.prime_two`). Inequalities are named with `le` and `lt`, never `ge`
and `gt`. A long name is a long sentence, read from the left: `pow_le_pow_left₀` says
`a ^ n ≤ b ^ n`, changing the left side of `^` (the base).
:::

:::more Search tools
In a file: `exact?` (closes the goal with one lemma), `apply?` (lemmas whose conclusion
fits), `rw?` (equations to rewrite with). On the web: Loogle (loogle.lean-lang.org)
searches by constants and patterns, such as `Nat.Prime, 2 ≤ _` or `?a * ?b = ?b * ?a`;
LeanSearch takes a sentence in English; the Mathlib documentation lists every
declaration with its signature, under the file where it lives.
:::

:::more Renamed and invented names
Mathlib renames lemmas often. The old name usually stays for a few months as a
*deprecated alias* (Lean then warns, naming the new one), and is then deleted. An AI
trained on older code cites old names: `div_le_iff` was the name of fact 4 before
`div_le_iff₀`, and is gone from the pinned Mathlib. An AI also invents plausible names that
never existed. Either way `#check` says `unknown identifier`, and you search for the fact,
not the name.
:::
-/
namespace L6

alias fact1 := sorryAx
alias fact2 := sorryAx
alias fact3 := sorryAx
alias fact4 := sorryAx
alias fact5 := sorryAx

def q1 : Fin 4 := sorry
def q2 : Fin 4 := sorry

end L6
