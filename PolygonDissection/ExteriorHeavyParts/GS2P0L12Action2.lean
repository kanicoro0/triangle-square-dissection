import PolygonDissection.ExteriorFamilyAction
import PolygonDissection.ExteriorHeavyParts.PullS2P0L12K2
namespace PolygonDissection.ExteriorPortWords.Search.GS2P0L12Action2
set_option maxHeartbeats 0
set_option maxRecDepth 100000
private def inverse : Renamed.Sites := #[0,1,2,3,4,5,6,10,11,12,7,8,9,14,13,16,15]
def act : FamilyAction HeavyS2P0L12.record.model :=
  FamilyAction.ofGraph PullS2P0L12K2.spec (w:=inverse) (by decide +kernel) (by decide +kernel) (by decide +kernel)
end PolygonDissection.ExteriorPortWords.Search.GS2P0L12Action2
