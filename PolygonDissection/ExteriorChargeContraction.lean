import PolygonDissection.ExteriorGuardedCover
import PolygonDissection.ExteriorFiberDescent
import PolygonDissection.ExteriorFirstTransport

namespace PolygonDissection.ExteriorPortWords.Search
open Renamed SiteFixed

/-- Collapse a single pair of sites in the same original block. The fixed
map verifies endpoint legality. The fiber weights conserve charge and
Euler excess and preserve the entire ordered list of cuts. -/
theorem PartitionPull.closed_of_contraction {m n} (d : PartitionPull m n) (owner : Sites)
    (weights : FiberWeights n m d.data.sites) (size : owner.size=n.vertices.size)
    (width : m.leaves.length=n.leaves.length)
    (bound : (List.range n.vertices.size).all (fun i => decide (site owner i<m.vertices.size))=true)
    {u t : Nat} (sectionTest : (List.range d.data.sites.size).all (fun i => decide
      (site d.data.sites i<owner.size ∧
        (site owner (site d.data.sites i)=i ∨ (i=u ∧ site owner (site d.data.sites i)=t))))=true)
    (closed : ∀ ban∈bansFor n, ¬Candidate n ban) {prior : List Block}
    (found : prior.any (fun c => c.bits.testBit u && c.bits.testBit t)=true) :
    CoverBook.AtBlocks m prior := by
  intro bs co sub ban hb ps pa len law
  obtain ⟨b,mem,test⟩ := List.any_eq_true.mp found
  obtain ⟨hi,hj⟩ := Bool.and_eq_true_iff.mp test
  have sat := saturated_of_shared co (sub mem) hi hj
  have back {c : Block} (adm : blockAt m c.bits=some c) (h : c.bits.testBit u=c.bits.testBit t) :=
    pull_back_one_pair (m:=m) (n:=n) (s:=d.data.sites) (v:=owner) weights.size sectionTest adm h
  obtain ⟨cs,valid,rows⟩ := d.cover_of_guard owner size
    (fun i hi => of_decide_eq_true (List.all_eq_true.mp bound i (List.mem_range.mpr hi))) width
    (fun _ adm h => back adm h)
    (fun _ adm h => weights.descend adm size (back adm h)) co sat
  apply fixed_all d.geom d.rules (fixedTest_of_rows d.geom d.endsOK rows) _ ban hb ps pa len law
  exact fun c hc qs pairs metric sites => closed c hc ⟨cs,qs,valid,pairs,metric,sites⟩

end PolygonDissection.ExteriorPortWords.Search
#print axioms PolygonDissection.ExteriorPortWords.Search.PartitionPull.closed_of_contraction
