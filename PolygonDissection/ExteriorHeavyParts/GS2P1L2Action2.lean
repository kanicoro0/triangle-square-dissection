import PolygonDissection.ExteriorFamilyAction
import PolygonDissection.ExteriorHeavyParts.PullS2P1L2K2
namespace PolygonDissection.ExteriorPortWords.Search.GS2P1L2Action2
set_option maxHeartbeats 0
set_option maxRecDepth 100000
private def inverse : Renamed.Sites := #[4,3,2,1,0,5,6,7,8,9,10,11,12,13,14,15]
def act : FamilyAction HeavyS2P1L2.record.model :=
  FamilyAction.ofGraph PullS2P1L2K2.spec (w:=inverse) (by decide +kernel) (by decide +kernel) (by decide +kernel)
end PolygonDissection.ExteriorPortWords.Search.GS2P1L2Action2
