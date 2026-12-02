import Mathlib.Data.Int.Basic
import Lean.Elab.Tactic.Omega

/-! A contradiction from the raw Euler surplus and two orbit-marked
angular inventories. The layout has no edge pairing, ordinary vertices,
face ordering or reference to the classification certificate. -/
namespace PolygonDissection.SharedFrameSurplus

structure Interior where
  convex : Nat
  flat : Nat
  reflex : Nat

def Interior.count (p : Interior) : Nat := p.convex + p.flat + p.reflex
def Interior.cc (p : Interior) : Nat := 3*p.convex + 2*p.flat + p.reflex

/-- 'single' and 'double' count noncorner boundary points with one or
two internal ports. Original square corners are counted separately. -/
structure Ports where
  single : Nat
  double : Nat

theorem incompatible (t s : Interior) (p q : Ports) (sole split triple : Nat)
    (triSides : 3 ≤ p.single + p.double)
    (triSurplus : p.single + 2*p.double + t.count = 4)
    (sqSurplus : split + 2*triple + q.single + 2*q.double + s.count = 4)
    (sqCorners : sole + split + triple = 4) (sqInterior : s.count ≤ 2)
    (cc : 3 + 2*p.single + 3*p.double + t.cc =
      sole + 2*split + 3*triple + 2*q.single + 3*q.double + s.cc)
    (right : (sole:ℤ) - s.reflex ≤ p.double + t.convex + 2*t.flat + t.reflex)
    (joint : (3:ℤ) - 2*p.double - 3*t.convex - 4*t.flat - 2*t.reflex ≤
      -2*(sole:ℤ) + triple + q.double + s.convex + 3*s.reflex) : False := by
  unfold Interior.count Interior.cc at *
  omega

end PolygonDissection.SharedFrameSurplus
#print axioms PolygonDissection.SharedFrameSurplus.incompatible
