import PolygonDissection.ExteriorFamilyAction
import PolygonDissection.ExteriorHeavyParts.PullA1
namespace PolygonDissection.ExteriorPortWords.Search.GAAction1
set_option maxHeartbeats 0
set_option maxRecDepth 100000
private def inverse : Renamed.Sites := #[0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,18,17]
def act : FamilyAction HeavyA.record.model :=
  FamilyAction.ofGraph PullA1.spec (w:=inverse) (by decide +kernel) (by decide +kernel) (by decide +kernel)
end PolygonDissection.ExteriorPortWords.Search.GAAction1
