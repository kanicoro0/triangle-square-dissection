import PolygonDissection.ExteriorReplayParts.Run0P152L0.Data

namespace PolygonDissection.ExteriorPortWords.Search.Run0P152L0
open WeightMasks
set_option maxRecDepth 100000
set_option maxHeartbeats 0

theorem excluded {r : Record} (hr : r ∈ records) {m b}
    (hm : lookup 0 r.profile r.layout=some m) (_ : b∈bansFor m) : ¬Candidate m b := by
  obtain rfl : r=record := List.mem_singleton.mp hr
  obtain rfl := Option.some.inj (model_eq.symm.trans hm)
  have empty : coversCheck record.model []=true := by decide +kernel
  rintro ⟨bs,_,co,_⟩
  exact List.not_mem_nil (listed empty co)

end PolygonDissection.ExteriorPortWords.Search.Run0P152L0
#print axioms PolygonDissection.ExteriorPortWords.Search.Run0P152L0.excluded
