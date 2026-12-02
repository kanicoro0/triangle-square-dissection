import PolygonDissection.ExteriorBanSignatures
import PolygonDissection.ExteriorIndexedArrow
import PolygonDissection.ExteriorLeafTransportCheck
namespace PolygonDissection.ExteriorPortWords.Search.GroupArrowsac3148970f19a484
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def destination : Record :=
  ⟨0,5,⟨#[⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,3,-6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,2,9⟩,⟨true,2,9⟩,⟨true,2,6⟩,⟨true,2,0⟩],[⟨0,1,0,0,false⟩,⟨1,2,0,0,false⟩,⟨2,3,0,1,false⟩,⟨3,4,0,1,false⟩,⟨4,5,0,2,false⟩,⟨5,0,0,2,false⟩,⟨7,8,1,3,false⟩,⟨8,9,1,3,false⟩,⟨9,10,1,4,false⟩,⟨10,11,1,5,false⟩,⟨11,7,1,6,false⟩,⟨10,13,2,7,false⟩,⟨12,10,2,7,true⟩,⟨13,12,2,7,true⟩],3⟩,
   []⟩
theorem lookup_dst : lookup 1 0 5=some destination.model := by decide +kernel
end PolygonDissection.ExteriorPortWords.Search.GroupArrowsac3148970f19a484

namespace PolygonDissection.ExteriorPortWords.Search.GroupArrowsac3148970f19a484.From1P0L8ToP0L5
open Renamed
set_option maxRecDepth 100000
set_option maxHeartbeats 0

private def sourceRecord : Record :=
  ⟨0,8,⟨#[⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,3,-6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,2,9⟩,⟨true,2,9⟩,⟨true,2,6⟩,⟨true,2,0⟩],[⟨0,1,0,0,false⟩,⟨1,2,0,0,false⟩,⟨2,3,0,1,false⟩,⟨3,4,0,1,false⟩,⟨4,5,0,2,false⟩,⟨5,0,0,2,false⟩,⟨7,8,1,3,false⟩,⟨8,9,1,3,false⟩,⟨9,10,1,4,false⟩,⟨10,11,1,5,false⟩,⟨11,7,1,6,false⟩,⟨11,13,2,7,false⟩,⟨12,11,2,7,true⟩,⟨13,12,2,7,true⟩],3⟩,
   []⟩
private def data : Renamed.Data := ⟨#[0,1,2,3,4,5,6,9,8,7,11,10,12,13],⟨#[0,1,2,3,4,5,7,6,10,9,8,11,12,13],#[0,1,2,3,4,5,7,6,10,9,8,11,12,13],#[false,false,false,false,false,false,true,true,true,true,true,false,false,false]⟩,#[(0,false),(1,false),(2,false),(3,false),(6,false),(5,false),(4,false),(7,false),(8,false),(9,false)],#[.half,.anchor,(.cut 1),(.cut 3),(.cut 5)]⟩
private def inverse : Sites := #[0,1,2,3,4,5,6,9,8,7,11,10,12,13]

def arrow : ExclusionArrow 1 :=
  Renamed.graphArrow (src:=(0,8)) (dst:=(0,5)) (m:=sourceRecord.model)
    (t:=GroupArrowsac3148970f19a484.destination.model) (d:=data) (w:=inverse)
    (by decide +kernel) GroupArrowsac3148970f19a484.lookup_dst (by decide +kernel) (by decide +kernel)
    (by decide +kernel) (by decide +kernel) (Renamed.localGeometry_of_leaves (by decide +kernel)) (Renamed.banRows_of_signatures (by decide +kernel))

theorem transfer : IndexedExclusion 1 (0,5) → IndexedExclusion 1 (0,8) := arrow.pull

end PolygonDissection.ExteriorPortWords.Search.GroupArrowsac3148970f19a484.From1P0L8ToP0L5
#print axioms PolygonDissection.ExteriorPortWords.Search.GroupArrowsac3148970f19a484.From1P0L8ToP0L5.transfer

namespace PolygonDissection.ExteriorPortWords.Search.GroupArrowsac3148970f19a484.From1P0L11ToP0L5
open Renamed
set_option maxRecDepth 100000
set_option maxHeartbeats 0

private def sourceRecord : Record :=
  ⟨0,11,⟨#[⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,3,-6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,2,9⟩,⟨true,2,9⟩,⟨true,2,6⟩,⟨true,2,0⟩],[⟨0,1,0,0,false⟩,⟨1,2,0,0,false⟩,⟨2,3,0,1,false⟩,⟨3,4,0,1,false⟩,⟨4,5,0,2,false⟩,⟨5,0,0,2,false⟩,⟨7,8,1,3,false⟩,⟨8,9,1,3,false⟩,⟨9,10,1,4,false⟩,⟨10,11,1,5,false⟩,⟨11,7,1,6,false⟩,⟨13,11,2,7,false⟩,⟨12,13,2,7,true⟩,⟨11,12,2,7,true⟩],3⟩,
   []⟩
private def data : Renamed.Data := ⟨#[0,1,2,3,4,5,6,9,8,7,11,10,12,13],⟨#[0,1,2,3,4,5,7,6,10,9,8,11,13,12],#[0,1,2,3,4,5,7,6,10,9,8,11,13,12],#[false,false,false,false,false,false,true,true,true,true,true,true,true,true]⟩,#[(0,false),(1,false),(2,false),(3,false),(6,false),(5,false),(4,false),(7,false),(8,false),(9,false)],#[.half,.anchor,(.cut 1),(.cut 3),(.cut 5)]⟩
private def inverse : Sites := #[0,1,2,3,4,5,6,9,8,7,11,10,12,13]

def arrow : ExclusionArrow 1 :=
  Renamed.graphArrow (src:=(0,11)) (dst:=(0,5)) (m:=sourceRecord.model)
    (t:=GroupArrowsac3148970f19a484.destination.model) (d:=data) (w:=inverse)
    (by decide +kernel) GroupArrowsac3148970f19a484.lookup_dst (by decide +kernel) (by decide +kernel)
    (by decide +kernel) (by decide +kernel) (Renamed.localGeometry_of_leaves (by decide +kernel)) (Renamed.banRows_of_signatures (by decide +kernel))

theorem transfer : IndexedExclusion 1 (0,5) → IndexedExclusion 1 (0,11) := arrow.pull

end PolygonDissection.ExteriorPortWords.Search.GroupArrowsac3148970f19a484.From1P0L11ToP0L5
#print axioms PolygonDissection.ExteriorPortWords.Search.GroupArrowsac3148970f19a484.From1P0L11ToP0L5.transfer
