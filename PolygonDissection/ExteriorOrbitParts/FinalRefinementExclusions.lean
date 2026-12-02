import PolygonDissection.ExteriorOrbitParts.Refine2P2L20ToP1L38
import PolygonDissection.ExteriorOrbitParts.Refine2P2L87ToP1L161
import PolygonDissection.ExteriorOrbitParts.GroupArrows307c7db44ee576e4
import PolygonDissection.ExteriorReplays.Run2P1L38
import PolygonDissection.ExteriorReplays.Run2P1L158

namespace PolygonDissection.ExteriorPortWords.Search.FinalRefinementExclusions

theorem key20 : IndexedExclusion 2 (2, 20) := by
  apply Refine2P2L20ToP1L38.transfer
  intro m hm b hb
  exact Run2P1L38.excluded (r := Run2P1L38.records[0]'(by decide)) List.mem_cons_self hm hb

theorem key87 : IndexedExclusion 2 (2, 87) := by
  apply Refine2P2L87ToP1L161.transfer
  apply GroupArrows307c7db44ee576e4.From2P1L161ToP1L158.transfer
  intro m hm b hb
  exact Run2P1L158.excluded (r := Run2P1L158.records[0]'(by decide)) List.mem_cons_self hm hb

end PolygonDissection.ExteriorPortWords.Search.FinalRefinementExclusions
#print axioms PolygonDissection.ExteriorPortWords.Search.FinalRefinementExclusions.key20
#print axioms PolygonDissection.ExteriorPortWords.Search.FinalRefinementExclusions.key87
