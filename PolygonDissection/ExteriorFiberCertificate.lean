import PolygonDissection.ExteriorFiberWeights
import PolygonDissection.ExteriorIndexedArrow

namespace PolygonDissection.ExteriorPortWords.Search
open Renamed SiteFixed

def fiberTest (m n : Model) (owner : Sites) (fibers : Array (List Nat)) :=
  (List.range m.vertices.size).all fun i =>
    (fibers[i]!).all (fun j => decide (j<owner.size ∧ site owner j=i)) &&
    decide (((fibers[i]!).map (fun j => n.vertices[j]!.charge)).sum=m.vertices[i]!.charge ∧
      ((fibers[i]!).map (fun j => (n.vertices[j]!.degree:Int)-2)).sum=(m.vertices[i]!.degree:Int)-2)

def fiberWeightsOfTest {m n : Model} {owner : Sites} {fibers : Array (List Nat)}
    (size : owner.size=n.vertices.size)
    (whole : ((List.range m.vertices.size).flatMap (fun i => fibers[i]!)).Perm (List.range n.vertices.size))
    (test : fiberTest m n owner fibers=true)
    (bounds : n.leaves.all (fun e => decide (e.start<owner.size ∧ e.finish<owner.size))=true)
    (edges : n.leaves.map (fun e => (site owner e.start,site owner e.finish))=m.leaves.map (fun e => (e.start,e.finish))) :
    FiberWeights m n owner where
  fibers := fibers
  size := size
  whole := whole
  bounds := bounds
  edges := edges
  members i hi j hj := of_decide_eq_true (List.all_eq_true.mp
    (Bool.and_eq_true_iff.mp (List.all_eq_true.mp test i (List.mem_range.mpr hi))).1 j hj)
  charges i hi := (of_decide_eq_true (Bool.and_eq_true_iff.mp (List.all_eq_true.mp test i (List.mem_range.mpr hi))).2).1
  excess i hi := (of_decide_eq_true (Bool.and_eq_true_iff.mp (List.all_eq_true.mp test i (List.mem_range.mpr hi))).2).2

def expansionOfWeights {m n v} (d : PartitionPull m n) (w : FiberWeights m n v)
    (sourceSize : d.data.sites.size=m.vertices.size) (fuel : m.vertices.size≤n.vertices.size)
    (width : m.leaves.length=n.leaves.length)
    (bound : (List.range n.vertices.size).all (fun i => decide (site v i<m.vertices.size))=true)
    (sectionTest : (List.range m.vertices.size).all (fun i => decide
      (site d.data.sites i<n.vertices.size ∧ site v (site d.data.sites i)=i))=true) : CoverExpansion m n where
  toPartitionPull := d
  owner := v
  sourceSize := sourceSize
  targetSize := w.size
  fuel := fuel
  width := width
  ownerBound i hi := of_decide_eq_true (List.all_eq_true.mp bound i (List.mem_range.mpr hi))
  sectionAt i hi := of_decide_eq_true (List.all_eq_true.mp sectionTest i (List.mem_range.mpr hi))
  admitted _ ad := w.admitted (fun i hi => by
    obtain ⟨h,r⟩ := of_decide_eq_true (List.all_eq_true.mp sectionTest i (List.mem_range.mpr hi))
    exact ⟨_,w.size.symm ▸ h,r⟩) ad

def CoverExpansion.arrow {f : Nat} {src dst : Nat × Nat} {m n : Model} (d : CoverExpansion m n)
    (atSrc : lookup f src.1 src.2=some m) (atDst : lookup f dst.1 dst.2=some n) : ExclusionArrow f :=
  ⟨src,dst,by
    intro closed t atT b hb
    obtain rfl := Option.some.inj (atSrc.symm.trans atT)
    exact d.excludes (closed _ atDst) hb⟩

end PolygonDissection.ExteriorPortWords.Search
#print axioms PolygonDissection.ExteriorPortWords.Search.CoverExpansion.arrow
