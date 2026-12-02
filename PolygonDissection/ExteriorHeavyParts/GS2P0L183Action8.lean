import PolygonDissection.ExteriorFamilyAction
import PolygonDissection.ExteriorHeavyParts.PullS2P0L183K8
namespace PolygonDissection.ExteriorPortWords.Search.GS2P0L183Action8
set_option maxHeartbeats 0
set_option maxRecDepth 100000
private def inverse : Renamed.Sites := #[0,5,4,3,2,1,6,7,8,9,10,11,12,13,14,15,16]
def act : FamilyAction HeavyS2P0L183.record.model :=
  FamilyAction.ofGraph PullS2P0L183K8.spec (w:=inverse) (by decide +kernel) (by decide +kernel) (by decide +kernel)
end PolygonDissection.ExteriorPortWords.Search.GS2P0L183Action8
