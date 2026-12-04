structure Point where
  x : ℕ
  y : ℕ

structure Run extends Point where
  steps : ℕ

namespace Point

def add (p q : Point) : Point := { x := p.x + q.x, y := p.y + q.y }

def dist2 (p q : Point) : ℕ := (max p.x q.x - min p.x q.x)^2 + (if p.y ≤ q.y then (q.y - p.y)^2 else (p.y - q.y)^2)

def moveRight (p : Point) (n : ℕ) : Point := ⟨p.x + n, p.y⟩

end Point

def Run.move (r : Run) (k : ℕ) : Run := ⟨⟨r.x + k, r.y⟩, r.steps + k⟩
