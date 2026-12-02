import PolygonDissection.ExteriorHeavyParts.Swap2P0L158
import PolygonDissection.ExteriorReplays.Run2P1L168
import PolygonDissection.ExteriorReplayParts.Run2P0L158.Data
namespace PolygonDissection.ExteriorPortWords.Search.Run2P0L158
theorem excluded {r : Record} (hr : r∈records) {m b}
    (idx : lookup 2 r.profile r.layout=some m) (hb : b∈bansFor m) : ¬Candidate m b := by
  obtain rfl : r=record := List.mem_singleton.mp hr
  apply Swap2P0L158.transfer _ m idx b hb
  intro t atT rule h
  exact Run2P1L168.excluded (r:=HeavyA.record) (by simp [Run2P1L168.records]) atT h
end PolygonDissection.ExteriorPortWords.Search.Run2P0L158
#print axioms PolygonDissection.ExteriorPortWords.Search.Run2P0L158.excluded
