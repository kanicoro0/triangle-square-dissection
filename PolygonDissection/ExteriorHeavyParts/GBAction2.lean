import PolygonDissection.ExteriorFamilyAction
import PolygonDissection.ExteriorHeavyParts.PullB2
namespace PolygonDissection.ExteriorPortWords.Search.GBAction2
set_option maxHeartbeats 0
set_option maxRecDepth 100000
private def inverse : Renamed.Sites := #[0,1,2,3,4,5,6,7,8,9,10,11,12,13,15,14,16,17]
def act : FamilyAction HeavyB.record.model :=
  FamilyAction.ofGraph PullB2.spec (w:=inverse) (by decide +kernel) (by decide +kernel) (by decide +kernel)
end PolygonDissection.ExteriorPortWords.Search.GBAction2
