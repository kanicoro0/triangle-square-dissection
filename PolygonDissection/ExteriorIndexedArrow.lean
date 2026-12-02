import PolygonDissection.ExteriorGraphTransport

namespace PolygonDissection.ExteriorPortWords.Search

abbrev IndexedExclusion (n : Nat) (k : Nat × Nat) : Prop :=
  ∀ m, lookup n k.1 k.2=some m → ∀ b∈bansFor m, ¬Candidate m b

/-- A checked implication can be saved even while its destination is an
open independent model. Both triples refer to the original catalog. -/
structure ExclusionArrow (n : Nat) where
  src : Nat × Nat
  dst : Nat × Nat
  pull : IndexedExclusion n dst → IndexedExclusion n src

def Renamed.graphArrow {n : Nat} {src dst : Nat × Nat} {m t : Model} {d : Renamed.Data} {w : Renamed.Sites}
    (srcEq : lookup n src.1 src.2=some m) (dstEq : lookup n dst.1 dst.2=some t)
    (size : d.sites.size=m.vertices.size) (endsOK : (SiteFixed.ends m).all (fun i => decide (i<d.sites.size))=true)
    (inv : Renamed.inverseTest m.vertices.size t.vertices.size d.sites w=true)
    (graph : Renamed.graphTest m t d=true) (geom : Renamed.localGeometry m t d=true)
    (rules : Renamed.banRows m t d=true) : ExclusionArrow n :=
  ⟨src,dst,by
    intro solved u atU b hb
    obtain rfl := Option.some.inj (srcEq.symm.trans atU)
    exact Renamed.checked_graph size endsOK inv graph geom rules hb (solved t dstEq)⟩

end PolygonDissection.ExteriorPortWords.Search
#print axioms PolygonDissection.ExteriorPortWords.Search.Renamed.graphArrow
