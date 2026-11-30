statement add_sq' {R : Type*} [CommSemiring R] (a b : R) : (a + b) ^ 2 = a ^ 2 + 2 * a * b + b ^ 2
statement mul_inv_rev' {G : Type*} [Group G] (a b : G) : (a * b)⁻¹ = b⁻¹ * a⁻¹
statement max_cases' {α : Type*} [LinearOrder α] (a b : α) : max a b = a ∨ max a b = b
statement add_div' {K : Type*} [Field K] [LinearOrder K] (a b c : K) : (a + b) / c = a / c + b / c
def q1 : Bool := false
def q2 : Bool := true
def q3 : Bool := false
