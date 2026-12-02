import PolygonDissection.ExteriorFamilyAction
import PolygonDissection.ExteriorHeavyParts.PullS2P0L183K16
namespace PolygonDissection.ExteriorPortWords.Search.GS2P0L183Action16
set_option maxHeartbeats 0
set_option maxRecDepth 100000
private def inverse : Renamed.Sites := #[4,5,0,1,2,3,6,7,8,9,10,11,12,13,14,15,16]
def act : FamilyAction HeavyS2P0L183.record.model :=
  FamilyAction.ofGraph PullS2P0L183K16.spec (w:=inverse) (by decide +kernel) (by decide +kernel) (by decide +kernel)
end PolygonDissection.ExteriorPortWords.Search.GS2P0L183Action16
