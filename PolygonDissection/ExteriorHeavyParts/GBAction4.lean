import PolygonDissection.ExteriorFamilyAction
import PolygonDissection.ExteriorHeavyParts.PullB4
namespace PolygonDissection.ExteriorPortWords.Search.GBAction4
set_option maxHeartbeats 0
set_option maxRecDepth 100000
private def inverse : Renamed.Sites := #[0,1,2,3,4,5,6,9,8,7,12,11,10,13,14,15,16,17]
def act : FamilyAction HeavyB.record.model :=
  FamilyAction.ofGraph PullB4.spec (w:=inverse) (by decide +kernel) (by decide +kernel) (by decide +kernel)
end PolygonDissection.ExteriorPortWords.Search.GBAction4
