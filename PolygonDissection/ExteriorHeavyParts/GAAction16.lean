import PolygonDissection.ExteriorFamilyAction
import PolygonDissection.ExteriorHeavyParts.PullA16
namespace PolygonDissection.ExteriorPortWords.Search.GAAction16
set_option maxHeartbeats 0
set_option maxRecDepth 100000
private def inverse : Renamed.Sites := #[0,5,4,3,2,1,6,7,8,9,10,11,12,13,14,15,16,17,18]
def act : FamilyAction HeavyA.record.model :=
  FamilyAction.ofGraph PullA16.spec (w:=inverse) (by decide +kernel) (by decide +kernel) (by decide +kernel)
end PolygonDissection.ExteriorPortWords.Search.GAAction16
