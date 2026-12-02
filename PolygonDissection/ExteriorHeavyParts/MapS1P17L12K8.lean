import PolygonDissection.ExteriorBanSignatures
import PolygonDissection.ExteriorCoverRoutes
import PolygonDissection.ExteriorHeavyParts.S1P17L12Data
import PolygonDissection.ExteriorLeafTransportCheck
namespace PolygonDissection.ExteriorPortWords.Search.MapS1P17L12K8
set_option maxHeartbeats 0
set_option maxRecDepth 100000
private def data : Renamed.Data := ⟨#[2,3,4,5,0,1,6,7,8,9,10,11,12,13,14,15],⟨#[2,3,4,5,0,1,6,7,8,9,10,11,12,13,14,15],#[4,5,0,1,2,3,6,7,8,9,10,11,12,13,14,15],#[false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false]⟩,#[(1,false),(2,false),(0,false),(3,false),(4,false),(5,false),(6,false),(7,false),(8,false),(9,false)],#[.half,.anchor,(.cut 1),(.cut 3),(.cut 5)]⟩
private def used : List Nat := [0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15]
def map : FixedMap HeavyS1P17L12.record.model HeavyS1P17L12.record.model where
  data := data
  used := used
  geom := Renamed.localGeometry_of_leaves (by decide +kernel)
  rules := Renamed.banRows_of_signatures (by decide +kernel)
  endsOK := by decide +kernel
end PolygonDissection.ExteriorPortWords.Search.MapS1P17L12K8
