statement add_sq' {S : Type*} [CommSemiring S] (x y : S) : (x + y) ^ 2 = x ^ 2 + 2 * x * y + y ^ 2
statement mul_inv_rev' {G : Type*} [Group G] (g h : G) : (g * h)⁻¹ = h⁻¹ * g⁻¹
statement max_cases' {L : Type*} [LinearOrder L] (x y : L) : max x y = y ∨ max x y = x
statement add_div' {F : Type*} [Field F] (x y z : F) : (x + y) / z = x / z + y / z
def q1 : Bool := false
def q2 : Bool := true
def q3 : Bool := false
