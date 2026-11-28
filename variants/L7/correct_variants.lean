statement amgm {a b : ℝ} (hb : b ≥ 0) (ha : a ≥ 0) : Real.sqrt (b * a) ≤ (b + a) / 2
statement bernoulli : ∀ (x : ℝ) (n : ℕ), x ≥ -1 → 1 + x * n ≤ (x + 1) ^ n
statement abs_lt' (x y : ℝ) : |x| < y ↔ x < y ∧ -y < x
statement abs_add_lt (a b : ℝ) (h : 0 > b * a) : |a + b| < |a| + |b|
