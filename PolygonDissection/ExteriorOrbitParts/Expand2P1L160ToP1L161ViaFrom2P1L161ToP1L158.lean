import PolygonDissection.ExteriorOrbitParts.Expand2P1L160ToP1L161
import PolygonDissection.ExteriorOrbitParts.From2P1L161ToP1L158
namespace PolygonDissection.ExteriorPortWords.Search.Expand2P1L160ToP1L161ViaFrom2P1L161ToP1L158
set_option maxRecDepth 100000
set_option maxHeartbeats 0
def arrow : ExclusionArrow 2 := ⟨(1,160),(1,158),fun h => Expand2P1L160ToP1L161.transfer (From2P1L161ToP1L158.transfer h)⟩
end PolygonDissection.ExteriorPortWords.Search.Expand2P1L160ToP1L161ViaFrom2P1L161ToP1L158
