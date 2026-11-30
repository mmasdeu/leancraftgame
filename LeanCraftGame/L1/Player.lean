/-
# Reading a Lean file

*Your first morning at the Annex. Noor hands you a short file: "The Prover proves whatever
we write down, so we must write the right thing. That starts with reading."*

You won't write proofs in this game. A hidden *referee* does that. Your job is to read
Lean and to write what you mean.

## A first file

The numbers on the left are line numbers, not part of the file.

```lean
 1  import Mathlib
 2
 3  noncomputable section
 4
 5  variable (a b : ℝ)
 6
 7  -- The arithmetic mean of two real numbers.
 8  def am (x y : ℝ) : ℝ := (x + y) / 2
 9
10  #check am 2 4
11
12  theorem am_comm : am a b = am b a := by
13    unfold am; ring
14
15  example : am 2 4 = 3 := by
16    norm_num [am]
17
18  theorem am_le_max : am a b ≤ max a b := by
19    sorry
20
21  theorem am_le_max' : am a b ≤ max a b := am_le_max a b
22
23  theorem two_pos' : (0 : ℝ) < 2 := by norm_num
24
25  end
```

* `import` loads a library, here Mathlib, Lean's library of mathematics. Every file
  starts with its imports.
* `noncomputable section` … `end` lets Lean accept definitions it can't run as a program.
  Real numbers are not finite objects, so most definitions over `ℝ` need it. The game adds
  it for you.
* `variable (a b : ℝ)` declares `a` and `b` for the rest of the file. A theorem that uses
  them in its statement gets them as arguments.
* `--` starts a **comment**. Lean ignores it.
* `def` makes a definition. `am (x y : ℝ) : ℝ` reads "`am` takes two reals `x` and `y`
  and returns a real". The value comes after `:=`.
* `ℝ` is the reals and `ℕ` the natural numbers. Type them as `\R` and `\N`, and `≤` as
  `\le`. `max a b` is the larger of `a` and `b`.
* `#check e` shows the **type** of `e`. `#eval e` computes its **value**, for numbers in
  `ℕ`, `ℤ` or `ℚ` (not `ℝ`, which can't be computed exactly).
* `theorem name : statement := proof` states a fact, proves it and names it for later use.
  A proof is either a term, as on line 21 (`am_le_max a b` is `am_le_max` applied to `a`
  and `b`), or comes after `by` as *tactics*: commands that tell Lean how to build the
  proof. You won't write any, so ignore their names.
* `example` is a theorem with no name. Lean checks it and moves on.
* `abbrev` (not in this file) is a `def` that Lean unfolds more eagerly.
* `sorry` stands in for a missing proof. Lean accepts the file with a warning
  ("declaration uses `sorry`"), but nothing is proved.

## Is it proved?

A file that compiles may still prove nothing. `#print axioms thm` lists the axioms that the
proof of `thm` rests on. Three of them (`propext`, `Classical.choice`, `Quot.sound`) are
ordinary mathematics. A `sorry` shows up as `sorryAx`: if that is in the list, the theorem
is not proved.

## Your task

Answer the questions below the lesson. Clicking a choice writes it into the code:
`def q1 : Fin 4 := 2` means choice (2) of question 1, and a true/false question takes
`true` or `false` (lowercase). **Run tests** checks your answers. You can also type
`#check` or `#print axioms` in the editor to try things.

:::more theorem, lemma, example, abbrev
* `lemma` is Mathlib's synonym for `theorem`. Both name a proved proposition.
* `example` checks a proof and keeps nothing, so it is used for tests and illustrations.
* `def` and `abbrev` both name a value. `abbrev` marks it as reducible: instance search and
  `simp` see through it. The game's `statement foo … : P`, which you'll meet in the
  Statements world, is an `abbrev` for a proposition.
:::

:::more What `sorry` really is
`sorry` elaborates to the axiom `sorryAx`, which can prove anything. `#print axioms` follows
every theorem a proof uses, so anything that depends on a `sorry`, even through ten other
lemmas, lists `sorryAx`. On this file:

```lean
#print axioms am_le_max'
-- 'am_le_max'' depends on axioms: [propext, sorryAx, Classical.choice, Quot.sound]
```

A proof by `native_decide` shows an extra axiom with `native_decide` in its name: it trusts
the compiler, not only the kernel. Mathlib does not accept it.
:::

:::more `Type u_1` in `#check`
Sometimes `#check` prints `Type u_1` or `Type*`. The `u_1` is a *universe level*: types
live in a hierarchy `Type 0`, `Type 1`, … so that there is no "type of all types" (which
would give a paradox, as the set of all sets does). `Type*` in a signature means "a type in
some universe". You can read past them.
:::
-/
namespace L1

def q1 : Fin 4 := sorry
def q2 : Fin 4 := sorry
def q3 : Fin 4 := sorry
def q4 : Bool := sorry
def q5 : Bool := sorry

end L1
