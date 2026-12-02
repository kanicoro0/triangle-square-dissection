import PolygonDissection.ExteriorHeavyParts.S2P2L3C0To15
import PolygonDissection.ExteriorHeavyParts.S2P2L3C16To31
import PolygonDissection.ExteriorHeavyParts.S2P2L3C32To47
import PolygonDissection.ExteriorHeavyParts.S2P2L3C48To63
import PolygonDissection.ExteriorHeavyParts.S2P2L3C64To65
import PolygonDissection.ExteriorReplayParts.Run2P2L3.Data
namespace PolygonDissection.ExteriorPortWords.Search.Run2P2L3
def census : List (List Block) := HeavyS2P2L3.C0To15.covers ++ HeavyS2P2L3.C16To31.covers ++ HeavyS2P2L3.C32To47.covers ++ HeavyS2P2L3.C48To63.covers ++ HeavyS2P2L3.C64To65.covers ++ []
end PolygonDissection.ExteriorPortWords.Search.Run2P2L3
