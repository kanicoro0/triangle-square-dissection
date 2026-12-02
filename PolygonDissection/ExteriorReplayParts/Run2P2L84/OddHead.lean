import PolygonDissection.ExteriorReplayParts.Run2P2L84.OddWeights0
import PolygonDissection.ExteriorReplayParts.Run2P2L84.OddWeights8
import PolygonDissection.ExteriorReplayParts.Run2P2L84.OddWeights16
import PolygonDissection.ExteriorReplayParts.Run2P2L84.OddWeights24
import PolygonDissection.ExteriorReplayParts.Run2P2L84.OddWeights32
import PolygonDissection.ExteriorReplayParts.Run2P2L84.OddWeights40
import PolygonDissection.ExteriorReplayParts.Run2P2L84.OddWeights48

namespace PolygonDissection.ExteriorPortWords.Search.Run2P2L84
set_option maxRecDepth 100000
set_option maxHeartbeats 0

theorem prepared (i : Fin pool.size) : OddDual.checked record.model pool[i]=true := by
  have all : entries.all (OddDual.checked record.model)=true := by
    simp only [entries, List.all_cons, List.all_nil, Bool.true_and, pre0, pre1, pre2, pre3, pre4, pre5, pre6, pre7, pre8, pre9, pre10, pre11, pre12, pre13, pre14, pre15, pre16, pre17, pre18, pre19, pre20, pre21, pre22, pre23, pre24, pre25, pre26, pre27, pre28, pre29, pre30, pre31, pre32, pre33, pre34, pre35, pre36, pre37, pre38, pre39, pre40, pre41, pre42, pre43, pre44, pre45, pre46, pre47, pre48, pre49, pre50]
  apply List.all_eq_true.mp all
  exact List.getElem_mem (l:=entries) i.isLt

end PolygonDissection.ExteriorPortWords.Search.Run2P2L84
