/-
# Reading error messages

*Sam's file from last night is full of red. Noor reads the messages before the code: "Lean
says exactly what it couldn't do. Half the time it also says what you meant."*

An error is shown at the place Lean gave up. Fix the first one first: later errors are
often consequences of it. A **warning** such as "declaration uses `sorry`" is not an error,
the file still compiles.

## The messages you'll meet most

* **Type mismatch.** Lean prints the term, the type it has, and the type that was
  expected. Lean inserts casts upwards on its own (`ℕ → ℤ → ℚ → ℝ`), never downwards: a
  real is never turned into a natural number without you saying how.
* **Unknown identifier** or **Unknown constant.** The name doesn't exist. Names are
  case-sensitive, and an AI often writes a name that is almost right.
* **Function expected.** Something that is not a function was applied to an argument.
  Recall that `f x` is application: two names side by side apply the first to the second.
* **failed to synthesize instance of type class `C T`.** The operation or structure `C`
  isn't defined for the type `T`. For example, `HAdd ℕ ℕ ℕ` is "`+` on ℕ".
* **Missing cases.** A definition by cases (`| 0 => …`) doesn't cover every input. Lean
  lists an input that no case handles.
* **don't know how to synthesize implicit argument** (or **placeholder**). Something has to
  be filled in, often a type, and nothing in the code says what. Lean shows the hole as
  `?m.3`.

## The error you don't get

Outside Mathlib, Lean has an option `autoImplicit`, on by default (and on in this game). It
turns an unknown name in a theorem's signature into a new implicit argument, of whatever
type makes the statement typecheck. So a typo gives no error at all. `#check @thm` shows
the arguments Lean added.

## Six snippets

Each file starts with `import Mathlib`.

**A.**
```lean
def g (x : ℝ) : ℕ := x + 1
```
```
error: Type mismatch
  x + 1
has type
  ℝ
but is expected to have type
  ℕ
```

**B.**
```lean
theorem two_le (p : ℕ) (hp : Nat.prime p) : 2 ≤ p := by sorry
```
```
error: Unknown constant `Nat.prime`
```

**C.**
```lean
example (f : ℕ → ℕ) (x y : ℕ) : f (x y) = f (y x) := by sorry
```
```
error: Function expected at
  x
but this term has type
  ℕ
Note: Expected a function because this term is being applied to the argument
  y
```

**D.**
```lean
def noRoots := []
```
```
error: don't know how to synthesize implicit argument `α`
  @List.nil ?m.3
```

**E.** Lean accepts this one, with only the warning "declaration uses `sorry`".
```lean
theorem conv_unique (a : ℕ → ℝ) (L ε : ℝ) (hε : 0 < ε') :
    ∃ N : ℕ, ∀ n ≥ N, |a n - L| < ε := by sorry
```

**F.**
```lean
theorem cast_pos (n : ℕ) (x : ℝ) (h : n = x) : 0 ≤ x := by sorry
```

## Your task

Answer the questions about the snippets. Then repair `recip` and `fib`, at the bottom of
the editor: read their errors first. Keep their names and the meaning in their comments.

:::more `autoImplicit` and Mathlib
Mathlib sets `autoImplicit` to `false` for its own files, so there an unknown name is
always an error. Many projects outside Mathlib, and many AI-written files, leave it on.
Before trusting such a file, put `set_option autoImplicit false` at the top, or check the
signatures with `#check @thm`. With the option off, a typo gets the message "Unknown
identifier", with a note that it could not be treated as an implicit variable.
:::

:::more Reading "Type mismatch"
The message has three parts: the term (`x + 1`), the type Lean worked out for it (`ℝ`),
and the type the context required (`ℕ`). The context is whatever surrounds the term: a
declared result type, the argument type of a function, the other side of an `=`. When
the term looks right, the mistake is usually in the context: a result type, or a variable
declared in the wrong type.
:::

:::more `?m.12` and metavariables
While elaborating, Lean leaves holes for what it hasn't worked out yet: implicit
arguments, types of numerals, the `_` you write yourself. These holes are
*metavariables*, printed `?m.12` or `?α`. Unification fills them from the surrounding
types. An error about synthesizing a placeholder means a hole was still empty at the end.
Giving a type ascription, `([] : List ℝ)`, or naming an implicit argument, `(α := ℝ)`,
fills it.
:::
-/
namespace L4

def q1 : Fin 4 := sorry
def q2 : Fin 4 := sorry
def q3 : Fin 4 := sorry
def q4 : Fin 4 := sorry
def q5 : Fin 4 := sorry
def q6 : Bool := sorry

-- 1/n as a real number (Lean's convention gives 1/0 = 0)
def recip (n : ℕ) := n⁻¹

-- the Fibonacci numbers 0, 1, 1, 2, 3, 5, 8, …
def fib : ℕ → ℕ
  | 0 => 0
  | n + 2 => fib n + fib (n + 1)

end L4
