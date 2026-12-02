import PolygonDissection.ExteriorFamilyAction
import PolygonDissection.ExteriorHeavyParts.PullS2P0L183K4
namespace PolygonDissection.ExteriorPortWords.Search.GS2P0L183Action4
set_option maxHeartbeats 0
set_option maxRecDepth 100000
private def inverse : Renamed.Sites := #[0,1,2,3,4,5,6,10,11,12,7,8,9,13,14,15,16]
def act : FamilyAction HeavyS2P0L183.record.model :=
  FamilyAction.ofGraph PullS2P0L183K4.spec (w:=inverse) (by decide +kernel) (by decide +kernel) (by decide +kernel)
end PolygonDissection.ExteriorPortWords.Search.GS2P0L183Action4
