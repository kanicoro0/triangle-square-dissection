import PolygonDissection.ExteriorReplayParts.Run2P0L0.OddWeights0
import PolygonDissection.ExteriorReplayParts.Run2P0L0.OddWeights8

namespace PolygonDissection.ExteriorPortWords.Search.Run2P0L0
set_option maxRecDepth 100000
set_option maxHeartbeats 0

theorem prepared (i : Fin pool.size) : OddDual.checked record.model pool[i]=true := by
  have all : entries.all (OddDual.checked record.model)=true := by
    simp only [entries, List.all_cons, List.all_nil, Bool.true_and, pre0, pre1, pre2, pre3, pre4, pre5, pre6, pre7, pre8, pre9, pre10, pre11, pre12, pre13, pre14]
  apply List.all_eq_true.mp all
  exact List.getElem_mem (l:=entries) i.isLt

end PolygonDissection.ExteriorPortWords.Search.Run2P0L0
