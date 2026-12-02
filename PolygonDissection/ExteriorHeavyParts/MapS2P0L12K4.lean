import PolygonDissection.ExteriorBanSignatures
import PolygonDissection.ExteriorCoverRoutes
import PolygonDissection.ExteriorHeavyParts.S2P0L12Data
import PolygonDissection.ExteriorLeafTransportCheck
namespace PolygonDissection.ExteriorPortWords.Search.MapS2P0L12K4
set_option maxHeartbeats 0
set_option maxRecDepth 100000
private def data : Renamed.Data := ⟨#[0,5,4,3,2,1,6,7,8,9,10,11,12,13,14,15,16],⟨#[5,4,3,2,1,0,6,7,8,9,10,11,12,13,14,15,16,17],#[5,4,3,2,1,0,6,7,8,9,10,11,12,13,14,15,16,17],#[true,true,true,true,true,true,false,false,false,false,false,false,false,false,false,false,false,false]⟩,#[(2,false),(1,false),(0,false),(3,false),(4,false),(5,false),(6,false),(7,false),(8,false),(9,false),(10,false)],#[.half,.anchor,(.cut 1),(.cut 3),(.cut 5),(.cut 7),(.cut 9),(.cut 11),(.cut 13)]⟩
private def used : List Nat := [0,1,2,3,4,5,7,8,9,10,11,12,13,14,15,16]
def map : FixedMap HeavyS2P0L12.record.model HeavyS2P0L12.record.model where
  data := data
  used := used
  geom := Renamed.localGeometry_of_leaves (by decide +kernel)
  rules := Renamed.banRows_of_signatures (by decide +kernel)
  endsOK := by decide +kernel
end PolygonDissection.ExteriorPortWords.Search.MapS2P0L12K4
