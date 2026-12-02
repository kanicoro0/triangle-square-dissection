import PolygonDissection.ExteriorBanSignatures
import PolygonDissection.ExteriorCoverRoutes
import PolygonDissection.ExteriorHeavyParts.S2P0L12Data
import PolygonDissection.ExteriorLeafTransportCheck
namespace PolygonDissection.ExteriorPortWords.Search.MapS2P0L12K2
set_option maxHeartbeats 0
set_option maxRecDepth 100000
private def data : Renamed.Data := ⟨#[0,1,2,3,4,5,6,10,11,12,7,8,9,14,13,16,15],⟨#[0,1,2,3,4,5,9,10,11,6,7,8,15,16,17,12,13,14],#[0,1,2,3,4,5,9,10,11,6,7,8,15,16,17,12,13,14],#[false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false]⟩,#[(0,false),(1,false),(2,false),(5,false),(6,false),(3,false),(4,false),(8,false),(7,false),(9,false),(10,false)],#[.half,.anchor,(.cut 1),(.cut 3),(.cut 9),(.cut 11),(.cut 5),(.cut 7),(.cut 13)]⟩
private def used : List Nat := [0,1,2,3,4,5,7,8,9,10,11,12,13,14,15,16]
def map : FixedMap HeavyS2P0L12.record.model HeavyS2P0L12.record.model where
  data := data
  used := used
  geom := Renamed.localGeometry_of_leaves (by decide +kernel)
  rules := Renamed.banRows_of_signatures (by decide +kernel)
  endsOK := by decide +kernel
end PolygonDissection.ExteriorPortWords.Search.MapS2P0L12K2
