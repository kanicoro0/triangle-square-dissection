import PolygonDissection.ExteriorFamilyAction
import PolygonDissection.ExteriorHeavyParts.PullS2P1L2K1
namespace PolygonDissection.ExteriorPortWords.Search.GS2P1L2Action1
set_option maxHeartbeats 0
set_option maxRecDepth 100000
private def inverse : Renamed.Sites := #[0,1,2,3,4,5,6,9,8,7,12,11,10,13,14,15]
def act : FamilyAction HeavyS2P1L2.record.model :=
  FamilyAction.ofGraph PullS2P1L2K1.spec (w:=inverse) (by decide +kernel) (by decide +kernel) (by decide +kernel)
end PolygonDissection.ExteriorPortWords.Search.GS2P1L2Action1
