/-
# Challenge: combining conditions

Three definitions, each with a trap or two. Combine what
you know: `∧`, `∨`, `¬`, `=`, `≠`, `<`, `≤`, `%`, and parentheses wherever
you are unsure (remember: `∧` binds tighter than `∨`).

* **Between**: `Between a b c` says that `b` lies between `a` and `c`, ends
  included, whichever of `a` and `c` is the larger. So `Between 1 2 3` is true
  and `Between 1 5 3` is false. Think: how many orders are there?
* **Triangles**: three lengths `a b c` (natural numbers) are the sides of a
  triangle when each side is **strictly** shorter than the other two put
  together. A "flat triangle" with sides 1, 2, 3 does not count. Do not use
  subtraction.
* **Exactly one even**: of the three numbers `a b c`, exactly one is even.
  (Not "at least one", and not "all of them".)

The tests are hidden: think about the edge cases before you run.
-/
namespace L10

-- b lies between a and c, in either order      (Between 1 2 3 is true, Between 1 5 3 is false)
def Between (a b c : Nat) : Prop := sorry

-- a, b, c are the sides of a (non-flat) triangle      (IsTriangle 3 4 5 is true)
def IsTriangle (a b c : Nat) : Prop := sorry

-- exactly one of a, b, c is even       (ExactlyOneEven 2 3 5 is true, ExactlyOneEven 2 4 5 is false)
def ExactlyOneEven (a b c : Nat) : Prop := sorry

end L10
