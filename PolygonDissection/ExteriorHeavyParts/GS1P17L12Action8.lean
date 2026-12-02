import PolygonDissection.ExteriorFamilyAction
import PolygonDissection.ExteriorHeavyParts.PullS1P17L12K8
namespace PolygonDissection.ExteriorPortWords.Search.GS1P17L12Action8
set_option maxHeartbeats 0
set_option maxRecDepth 100000
private def inverse : Renamed.Sites := #[4,5,0,1,2,3,6,7,8,9,10,11,12,13,14,15]
def act : FamilyAction HeavyS1P17L12.record.model :=
  FamilyAction.ofGraph PullS1P17L12K8.spec (w:=inverse) (by decide +kernel) (by decide +kernel) (by decide +kernel)
end PolygonDissection.ExteriorPortWords.Search.GS1P17L12Action8
