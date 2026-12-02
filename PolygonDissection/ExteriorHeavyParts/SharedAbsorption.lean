import PolygonDissection.ExteriorGuardedCover
import PolygonDissection.ExteriorFiberDescent
import PolygonDissection.ExteriorFirstTransport
import PolygonDissection.ExteriorHeavyParts.PullAB6

namespace PolygonDissection.ExteriorPortWords.Search.HeavyA
open Renamed SiteFixed
private abbrev m := record.model
private abbrev n := HeavyB.record.model
private abbrev sigma := PullAB6.spec.data.sites
private def owner : Sites := #[0,1,2,3,4,5,6,7,8,9,10,11,12,13,15,16,17,18]
private def fibers : Array (List Nat) :=
  #[[0],[1],[2],[3],[4],[5],[6],[7],[8],[9],[10],[11,14],[12],[13],[15],[16],[17],[18]]
private def weights : FiberWeights n m sigma :=
  fiberWeightsOfTest (fibers:=fibers) (by decide +kernel) (by decide +kernel)
    (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- The source pairing and its metric can be reused for the same cover whenever
the untouched charge and its receiving port lie in the specified block. -/
theorem closed_of_shared (closed : ∀ ban∈bansFor n, ¬Candidate n ban)
    {prior : List Block} (found : prior.any (fun c => c.bits.testBit 14 && c.bits.testBit 11)=true) :
    CoverBook.AtBlocks m prior := by
  intro bs co sub ban hb ps pa len law
  obtain ⟨b,mem,test⟩ := List.any_eq_true.mp found
  obtain ⟨hi,hj⟩ := Bool.and_eq_true_iff.mp test
  have sat := saturated_of_shared co (sub mem) hi hj
  have back {c : Block} (adm : blockAt m c.bits=some c) (h : c.bits.testBit 14=c.bits.testBit 11) :=
    pull_back_one_pair (m:=m) (n:=n) (s:=sigma) (v:=owner) (by decide +kernel)
      (by decide +kernel) adm h
  have bound : (List.range n.vertices.size).all (fun i => decide (site owner i<m.vertices.size))=true := by decide +kernel
  obtain ⟨cs,valid,rows⟩ := PullAB6.spec.cover_of_guard owner (by decide)
    (fun i hi => of_decide_eq_true (List.all_eq_true.mp bound i (List.mem_range.mpr hi))) (by decide)
    (fun _ adm h => back adm h)
    (fun _ adm h => weights.descend adm (by decide) (back adm h)) co sat
  apply fixed_all PullAB6.spec.geom PullAB6.spec.rules (fixedTest_of_rows PullAB6.spec.geom PullAB6.spec.endsOK rows) _ ban hb ps pa len law
  exact fun c hc qs pairs metric sites => closed c hc ⟨cs,qs,valid,pairs,metric,sites⟩

end PolygonDissection.ExteriorPortWords.Search.HeavyA
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyA.closed_of_shared
