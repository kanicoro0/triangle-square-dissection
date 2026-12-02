import PolygonDissection.ExteriorFamilyAction
import PolygonDissection.ExteriorHeavyParts.PullA8
namespace PolygonDissection.ExteriorPortWords.Search.GAAction8
set_option maxHeartbeats 0
set_option maxRecDepth 100000
private def inverse : Renamed.Sites := #[0,1,2,3,4,5,6,10,11,12,7,8,9,13,14,15,16,17,18]
def act : FamilyAction HeavyA.record.model :=
  FamilyAction.ofGraph PullA8.spec (w:=inverse) (by decide +kernel) (by decide +kernel) (by decide +kernel)
end PolygonDissection.ExteriorPortWords.Search.GAAction8
