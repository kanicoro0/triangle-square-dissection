import PolygonDissection.ExteriorReplayParts.Run1P13L10.Data

namespace PolygonDissection.ExteriorPortWords.Search.Run1P13L10
open WeightMasks
set_option maxRecDepth 100000
set_option maxHeartbeats 0

theorem excluded {r : Record} (hr : r ∈ records) {m b}
    (hm : lookup 1 r.profile r.layout=some m) (_ : b∈bansFor m) : ¬Candidate m b := by
  obtain rfl : r=record := List.mem_singleton.mp hr
  obtain rfl := Option.some.inj (model_eq.symm.trans hm)
  have empty : coversCheck record.model []=true := by decide +kernel
  rintro ⟨bs,_,co,_⟩
  exact List.not_mem_nil (listed empty co)

end PolygonDissection.ExteriorPortWords.Search.Run1P13L10
#print axioms PolygonDissection.ExteriorPortWords.Search.Run1P13L10.excluded
