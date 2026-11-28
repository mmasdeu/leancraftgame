/-
# Metric spaces

*`Tendsto s atTop (𝓝 a)` is your `ConvergesTo` with `dist` in place of `|s n - a|`. To
use it on other spaces, the library first has to say what a distance is. Sam's first
draft of the axioms let `dist a b = a - b` through.*

A **metric space** is a type `X` with a distance `dist : X → X → ℝ`. Mathlib's axioms:

```lean
variable {X : Type*} [MetricSpace X] (a b c : X)
#check (dist a b : ℝ)
#check (dist_nonneg : 0 ≤ dist a b)
#check (dist_eq_zero : dist a b = 0 ↔ a = b)
#check (dist_comm a b : dist a b = dist b a)
#check (dist_triangle a b c : dist a c ≤ dist a b + dist b c)
```

On `ℝ`, `dist x y` is `|x - y|`. Mathlib also gives a `dist` to many other types, as an
instance: ℕ, ℤ and ℚ (through ℝ), products, functions on a finite type. When you read
`dist x y`, find the instance it comes from: it is not always the one you'd pick.

:::more What `MetricSpace` stores
`MetricSpace X` is a structure with more than `dist`: it also stores a topology, a
uniformity and a bornology (the bounded sets), with proofs that they come from `dist`.
This "forgetful inheritance" makes sure that the topology you get from the metric is the
same object as the one Lean finds by instance search, so lemmas about open sets apply
without conversion. You never fill these fields by hand: `MetricSpace.ofDistTopology`
and similar constructors do it.
:::

:::more Weaker and stronger variants
`PseudoMetricSpace X` drops `dist a b = 0 → a = b`, so distinct points may be at
distance 0 (seminorms give these). `EMetricSpace X` allows infinite distances:
`edist a b : ℝ≥0∞`. Every metric space is both, and lemmas are stated for the weakest
class that works, so `#check @dist_triangle` shows `[PseudoMetricSpace α]`.
:::

:::more The metric on a product
The formula of the instance on `X × Y` is `Prod.dist_eq`, and the one on `Fin n → ℝ` is
`dist_pi_def`: `#check` them. The Euclidean distance lives on a separate type,
`EuclideanSpace ℝ (Fin n)`, which has the same points. Since all these distances give the
same topology, Mathlib chose for the product the one that is easiest to work with.
:::

## Your task

1. Write the axioms yourself as fields of `Metric'`, one field per axiom after `dist`,
   each with its own `∀`. The distance takes values in `ℤ`, so that the referee can test
   it on four points. Real metrics must satisfy your axioms, and each impostor must break
   one.
2. Answer the questions below the lesson.
-/
import Mathlib.Topology.MetricSpace.Pseudo.Constructions
import Mathlib.Topology.Instances.Nat

namespace L38

structure Metric' (α : Type) where
  dist : α → α → ℤ
  -- your axioms here

def q1 : Fin 4 := sorry
def q2 : Fin 3 := sorry

end L38
