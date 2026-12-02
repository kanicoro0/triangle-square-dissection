import PolygonDissection.ExteriorRunModels

namespace PolygonDissection.ExteriorPortWords.Search

/-- Kernel computation with just the finite run-model dependencies. These
three expressions are definitionally the layout gate used by geometry. -/
private def sameEndsB (a b : Leaf) :=
  (a.start==b.start && a.finish==b.finish) || (a.start==b.finish && a.finish==b.start)

private def uniqueLeaves (m : Model) := (List.range m.leaves.length).all fun j =>
  (List.range j).all fun i => !sameEndsB m.leaves[i]! m.leaves[j]!

def finiteLayoutGate (n i : Nat) (retained : List Nat) :=
  match (recorded n)[i]? with
  | none => true
  | some p => (modelList p).zipIdx.all fun (m,k) =>
      retained.contains k || !(m.vertices.size>12 && uniqueLeaves m)

end PolygonDissection.ExteriorPortWords.Search
