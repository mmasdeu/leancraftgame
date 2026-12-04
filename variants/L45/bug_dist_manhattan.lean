structure Point where
  x : ℕ
  y : ℕ

structure Run extends Point where
  steps : ℕ

namespace Point

def add (p q : Point) : Point := ⟨p.x + q.x, p.y + q.y⟩

def dist2 (p q : Point) : ℕ := (max p.x q.x - min p.x q.x) + (max p.y q.y - min p.y q.y)

def moveRight (p : Point) (n : ℕ) : Point := { p with x := p.x + n }

end Point

def Run.move (r : Run) (k : ℕ) : Run := { r with x := r.x + k, steps := r.steps + k }
