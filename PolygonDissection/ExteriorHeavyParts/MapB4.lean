import PolygonDissection.ExteriorCoverRoutes
import PolygonDissection.ExteriorHeavyParts.BData
namespace PolygonDissection.ExteriorPortWords.Search.MapB4
set_option maxHeartbeats 0
set_option maxRecDepth 100000
private def data : Renamed.Data := ⟨#[0,1,2,3,4,5,6,9,8,7,12,11,10,13,14,15,16,17],⟨#[0,1,2,3,4,5,7,6,11,10,9,8,12,13,14,15,16,17],#[0,1,2,3,4,5,7,6,11,10,9,8,12,13,14,15,16,17],#[false,false,false,false,false,false,true,true,true,true,true,true,false,false,false,false,false,false]⟩,#[(0,false),(1,false),(2,false),(3,false),(6,false),(5,false),(4,false),(7,false),(8,false),(9,false),(10,false)],#[.half,.anchor,(.cut 1),(.cut 3),(.cut 5),(.cut 7),(.cut 9),(.cut 11),(.cut 13)]⟩
private def used : List Nat := [0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17]
def map : FixedMap HeavyB.record.model HeavyB.record.model where
  data := data
  used := used
  geom := by decide +kernel
  rules := by decide +kernel
  endsOK := by decide +kernel
end PolygonDissection.ExteriorPortWords.Search.MapB4
