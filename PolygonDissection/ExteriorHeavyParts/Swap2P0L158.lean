import PolygonDissection.ExteriorHeavyParts.Swap2P0L158Guard
import PolygonDissection.ExteriorHeavyParts.Swap2P0L158At13
import PolygonDissection.ExteriorHeavyParts.Swap2P0L158At14
namespace PolygonDissection.ExteriorPortWords.Search.Swap2P0L158
set_option maxHeartbeats 0
open Renamed SiteFixed
theorem transfer (target : IndexedExclusion 2 (1,168)) : IndexedExclusion 2 (0,158) := by
  intro m idx rule hb h
  obtain rfl := Option.some.inj (HeavyS2P0L158.model_eq.symm.trans idx)
  obtain ⟨bs,ps,co,pa,metric,law⟩ := h
  obtain ⟨xs,perm,F,_⟩ := actual_partition co
  have used : (unionMask xs).testBit 6=true := by rw [F.union_eq]; decide
  obtain ⟨b,mem,hit6⟩ := (union_hit xs 6).mp used
  rcases Swap2P0L158Guard.forced (F.admitted _ mem) hit6 with h13|h14
  · exact Swap2P0L158At13.reject target co (saturated_of_shared co (perm.mem_iff.mpr mem) hit6 h13) hb pa metric law
  · exact Swap2P0L158At14.reject target co (saturated_of_shared co (perm.mem_iff.mpr mem) hit6 h14) hb pa metric law
end PolygonDissection.ExteriorPortWords.Search.Swap2P0L158
#print axioms PolygonDissection.ExteriorPortWords.Search.Swap2P0L158.transfer
