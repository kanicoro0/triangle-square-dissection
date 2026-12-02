import PolygonDissection.ExteriorFamilyAction
import PolygonDissection.ExteriorHeavyParts.PullA2
namespace PolygonDissection.ExteriorPortWords.Search.GAAction2
set_option maxHeartbeats 0
set_option maxRecDepth 100000
private def inverse : Renamed.Sites := #[0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,16,15,17,18]
def act : FamilyAction HeavyA.record.model :=
  FamilyAction.ofGraph PullA2.spec (w:=inverse) (by decide +kernel) (by decide +kernel) (by decide +kernel)
end PolygonDissection.ExteriorPortWords.Search.GAAction2
