statement amgm (a b : ℝ) (ha : 0 ≤ a) (hb : 0 ≤ b) : √(a * b) ≤ (a + b) / 2
statement bernoulli (x : ℝ) (n : ℕ) (hx : -1 ≤ x) : (1 + x) ^ n ≥ 1 + n * x
statement abs_lt' (x y : ℝ) : |x| < y ↔ -y < x ∧ x < y
statement abs_add_lt (a b : ℝ) (ha : a < 0) (hb : 0 < b) : |a + b| < |a| + |b|
