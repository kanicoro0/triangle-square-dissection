import PolygonDissection.ExteriorBanSignatures
import PolygonDissection.ExteriorFamilyAction
import PolygonDissection.ExteriorHeavyParts.S2P0L147Data
import PolygonDissection.ExteriorLeafTransportCheck
namespace PolygonDissection.ExteriorPortWords.Search.SelfS2P0L147G1x2x4x8
set_option maxHeartbeats 0
set_option maxRecDepth 100000
private def used : List Nat := [0,1,2,3,4,5,7,8,9,10,11,12,13,14,15,16,17]
private def d1 : Renamed.Data := ⟨#[0,1,2,3,4,5,6,7,8,9,10,11,12,14,13,15,17,16],⟨#[0,1,2,3,4,5,6,7,8,9,10,11,15,16,17,12,13,14],#[0,1,2,3,4,5,6,7,8,9,10,11,15,16,17,12,13,14],#[false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false]⟩,#[(0,false),(1,false),(2,false),(3,false),(4,false),(5,false),(6,false),(8,false),(7,false),(9,false),(10,false)],#[.half,.anchor,(.cut 1),(.cut 3),(.cut 9),(.cut 11),(.cut 5),(.cut 7),(.cut 13)]⟩
private def pull1 : PartitionPull HeavyS2P0L147.record.model HeavyS2P0L147.record.model where
  data := d1
  used := used
  geom := Renamed.localGeometry_of_leaves (by decide +kernel)
  rules := Renamed.banRows_of_signatures (by decide +kernel)
  endsOK := by decide +kernel
  bounds := by decide +kernel
  usedBounds := by decide +kernel
  endpoints := by decide +kernel
def act1 : FamilyAction HeavyS2P0L147.record.model :=
  FamilyAction.ofGraph pull1 (w:=#[0,1,2,3,4,5,6,7,8,9,10,11,12,14,13,15,17,16]) (by decide +kernel) (by decide +kernel) (by decide +kernel)
private def d2 : Renamed.Data := ⟨#[0,1,2,3,4,5,6,9,8,7,12,11,10,13,14,15,16,17],⟨#[0,1,2,3,4,5,7,6,11,10,9,8,12,13,14,15,16,17],#[0,1,2,3,4,5,7,6,11,10,9,8,12,13,14,15,16,17],#[false,false,false,false,false,false,true,true,true,true,true,true,false,false,false,false,false,false]⟩,#[(0,false),(1,false),(2,false),(3,false),(6,false),(5,false),(4,false),(7,false),(8,false),(9,false),(10,false)],#[.half,.anchor,(.cut 1),(.cut 3),(.cut 5),(.cut 7),(.cut 9),(.cut 11),(.cut 13)]⟩
private def pull2 : PartitionPull HeavyS2P0L147.record.model HeavyS2P0L147.record.model where
  data := d2
  used := used
  geom := Renamed.localGeometry_of_leaves (by decide +kernel)
  rules := Renamed.banRows_of_signatures (by decide +kernel)
  endsOK := by decide +kernel
  bounds := by decide +kernel
  usedBounds := by decide +kernel
  endpoints := by decide +kernel
def act2 : FamilyAction HeavyS2P0L147.record.model :=
  FamilyAction.ofGraph pull2 (w:=#[0,1,2,3,4,5,6,9,8,7,12,11,10,13,14,15,16,17]) (by decide +kernel) (by decide +kernel) (by decide +kernel)
private def d4 : Renamed.Data := ⟨#[0,1,2,3,4,5,6,10,11,12,7,8,9,13,14,15,16,17],⟨#[0,1,2,3,4,5,9,10,11,6,7,8,12,13,14,15,16,17],#[0,1,2,3,4,5,9,10,11,6,7,8,12,13,14,15,16,17],#[false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false]⟩,#[(0,false),(1,false),(2,false),(5,false),(6,false),(3,false),(4,false),(7,false),(8,false),(9,false),(10,false)],#[.half,.anchor,(.cut 1),(.cut 3),(.cut 5),(.cut 7),(.cut 9),(.cut 11),(.cut 13)]⟩
private def pull4 : PartitionPull HeavyS2P0L147.record.model HeavyS2P0L147.record.model where
  data := d4
  used := used
  geom := Renamed.localGeometry_of_leaves (by decide +kernel)
  rules := Renamed.banRows_of_signatures (by decide +kernel)
  endsOK := by decide +kernel
  bounds := by decide +kernel
  usedBounds := by decide +kernel
  endpoints := by decide +kernel
def act4 : FamilyAction HeavyS2P0L147.record.model :=
  FamilyAction.ofGraph pull4 (w:=#[0,1,2,3,4,5,6,10,11,12,7,8,9,13,14,15,16,17]) (by decide +kernel) (by decide +kernel) (by decide +kernel)
private def d8 : Renamed.Data := ⟨#[0,5,4,3,2,1,6,7,8,9,10,11,12,13,14,15,16,17],⟨#[5,4,3,2,1,0,6,7,8,9,10,11,12,13,14,15,16,17],#[5,4,3,2,1,0,6,7,8,9,10,11,12,13,14,15,16,17],#[true,true,true,true,true,true,false,false,false,false,false,false,false,false,false,false,false,false]⟩,#[(2,false),(1,false),(0,false),(3,false),(4,false),(5,false),(6,false),(7,false),(8,false),(9,false),(10,false)],#[.half,.anchor,(.cut 1),(.cut 3),(.cut 5),(.cut 7),(.cut 9),(.cut 11),(.cut 13)]⟩
private def pull8 : PartitionPull HeavyS2P0L147.record.model HeavyS2P0L147.record.model where
  data := d8
  used := used
  geom := Renamed.localGeometry_of_leaves (by decide +kernel)
  rules := Renamed.banRows_of_signatures (by decide +kernel)
  endsOK := by decide +kernel
  bounds := by decide +kernel
  usedBounds := by decide +kernel
  endpoints := by decide +kernel
def act8 : FamilyAction HeavyS2P0L147.record.model :=
  FamilyAction.ofGraph pull8 (w:=#[0,5,4,3,2,1,6,7,8,9,10,11,12,13,14,15,16,17]) (by decide +kernel) (by decide +kernel) (by decide +kernel)
end PolygonDissection.ExteriorPortWords.Search.SelfS2P0L147G1x2x4x8
#print axioms PolygonDissection.ExteriorPortWords.Search.SelfS2P0L147G1x2x4x8.act8
