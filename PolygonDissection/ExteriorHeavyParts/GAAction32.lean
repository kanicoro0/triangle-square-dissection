import PolygonDissection.ExteriorFamilyAction
import PolygonDissection.ExteriorHeavyParts.PullA32
namespace PolygonDissection.ExteriorPortWords.Search.GAAction32
set_option maxHeartbeats 0
set_option maxRecDepth 100000
private def inverse : Renamed.Sites := #[4,5,0,1,2,3,6,7,8,9,10,11,12,13,14,15,16,17,18]
def act : FamilyAction HeavyA.record.model :=
  FamilyAction.ofGraph PullA32.spec (w:=inverse) (by decide +kernel) (by decide +kernel) (by decide +kernel)
end PolygonDissection.ExteriorPortWords.Search.GAAction32
