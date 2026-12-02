import PolygonDissection.ExteriorFamilyAction
import PolygonDissection.ExteriorHeavyParts.PullS1P17L12K2
namespace PolygonDissection.ExteriorPortWords.Search.GS1P17L12Action2
set_option maxHeartbeats 0
set_option maxRecDepth 100000
private def inverse : Renamed.Sites := #[0,1,2,3,4,5,6,13,12,11,10,9,8,7,14,15]
def act : FamilyAction HeavyS1P17L12.record.model :=
  FamilyAction.ofGraph PullS1P17L12K2.spec (w:=inverse) (by decide +kernel) (by decide +kernel) (by decide +kernel)
end PolygonDissection.ExteriorPortWords.Search.GS1P17L12Action2
