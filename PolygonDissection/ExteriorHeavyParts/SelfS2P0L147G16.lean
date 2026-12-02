import PolygonDissection.ExteriorBanSignatures
import PolygonDissection.ExteriorFamilyAction
import PolygonDissection.ExteriorHeavyParts.S2P0L147Data
import PolygonDissection.ExteriorLeafTransportCheck
namespace PolygonDissection.ExteriorPortWords.Search.SelfS2P0L147G16
set_option maxHeartbeats 0
set_option maxRecDepth 100000
private def used : List Nat := [0,1,2,3,4,5,7,8,9,10,11,12,13,14,15,16,17]
private def d16 : Renamed.Data := ⟨#[2,3,4,5,0,1,6,7,8,9,10,11,12,13,14,15,16,17],⟨#[2,3,4,5,0,1,6,7,8,9,10,11,12,13,14,15,16,17],#[4,5,0,1,2,3,6,7,8,9,10,11,12,13,14,15,16,17],#[false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false]⟩,#[(1,false),(2,false),(0,false),(3,false),(4,false),(5,false),(6,false),(7,false),(8,false),(9,false),(10,false)],#[.half,.anchor,(.cut 1),(.cut 3),(.cut 5),(.cut 7),(.cut 9),(.cut 11),(.cut 13)]⟩
private def pull16 : PartitionPull HeavyS2P0L147.record.model HeavyS2P0L147.record.model where
  data := d16
  used := used
  geom := Renamed.localGeometry_of_leaves (by decide +kernel)
  rules := Renamed.banRows_of_signatures (by decide +kernel)
  endsOK := by decide +kernel
  bounds := by decide +kernel
  usedBounds := by decide +kernel
  endpoints := by decide +kernel
def act16 : FamilyAction HeavyS2P0L147.record.model :=
  FamilyAction.ofGraph pull16 (w:=#[4,5,0,1,2,3,6,7,8,9,10,11,12,13,14,15,16,17]) (by decide +kernel) (by decide +kernel) (by decide +kernel)
end PolygonDissection.ExteriorPortWords.Search.SelfS2P0L147G16
#print axioms PolygonDissection.ExteriorPortWords.Search.SelfS2P0L147G16.act16
