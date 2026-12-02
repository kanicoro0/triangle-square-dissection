import PolygonDissection.ExteriorBanSignatures
import PolygonDissection.ExteriorIndexedArrow
import PolygonDissection.ExteriorLeafTransportCheck
namespace PolygonDissection.ExteriorPortWords.Search.GroupArrowscfe8c54456faa019
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def destination : Record :=
  ⟨22,1,⟨#[⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,3,6⟩],[⟨0,1,0,0,false⟩,⟨1,2,0,0,false⟩,⟨2,3,0,0,false⟩,⟨3,4,0,1,false⟩,⟨4,5,0,1,false⟩,⟨5,6,0,2,false⟩,⟨6,0,0,2,false⟩,⟨7,8,1,3,false⟩,⟨8,9,1,3,false⟩,⟨9,10,1,4,false⟩,⟨10,11,1,5,false⟩,⟨11,12,1,5,false⟩,⟨12,7,1,6,false⟩,⟨8,14,2,7,false⟩,⟨13,8,2,7,true⟩,⟨14,13,2,7,true⟩],3⟩,
   []⟩
theorem lookup_dst : lookup 1 22 1=some destination.model := by decide +kernel
end PolygonDissection.ExteriorPortWords.Search.GroupArrowscfe8c54456faa019

namespace PolygonDissection.ExteriorPortWords.Search.GroupArrowscfe8c54456faa019.From1P22L4ToP22L1
open Renamed
set_option maxRecDepth 100000
set_option maxHeartbeats 0

private def sourceRecord : Record :=
  ⟨22,4,⟨#[⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,3,6⟩],[⟨0,1,0,0,false⟩,⟨1,2,0,0,false⟩,⟨2,3,0,0,false⟩,⟨3,4,0,1,false⟩,⟨4,5,0,1,false⟩,⟨5,6,0,2,false⟩,⟨6,0,0,2,false⟩,⟨7,8,1,3,false⟩,⟨8,9,1,3,false⟩,⟨9,10,1,4,false⟩,⟨10,11,1,5,false⟩,⟨11,12,1,5,false⟩,⟨12,7,1,6,false⟩,⟨11,14,2,7,false⟩,⟨13,11,2,7,true⟩,⟨14,13,2,7,true⟩],3⟩,
   []⟩
private def data : Renamed.Data := ⟨#[0,1,2,3,4,5,6,10,11,12,7,8,9,13,14],⟨#[0,1,2,3,4,5,6,10,11,12,7,8,9,13,14,15],#[0,1,2,3,4,5,6,10,11,12,7,8,9,13,14,15],#[false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false]⟩,#[(0,false),(1,false),(2,false),(5,false),(6,false),(3,false),(4,false),(7,false),(8,false),(9,false)],#[.half,.anchor,(.cut 1),(.cut 3),(.cut 5)]⟩
private def inverse : Sites := #[0,1,2,3,4,5,6,10,11,12,7,8,9,13,14]

def arrow : ExclusionArrow 1 :=
  Renamed.graphArrow (src:=(22,4)) (dst:=(22,1)) (m:=sourceRecord.model)
    (t:=GroupArrowscfe8c54456faa019.destination.model) (d:=data) (w:=inverse)
    (by decide +kernel) GroupArrowscfe8c54456faa019.lookup_dst (by decide +kernel) (by decide +kernel)
    (by decide +kernel) (by decide +kernel) (Renamed.localGeometry_of_leaves (by decide +kernel)) (Renamed.banRows_of_signatures (by decide +kernel))

theorem transfer : IndexedExclusion 1 (22,1) → IndexedExclusion 1 (22,4) := arrow.pull

end PolygonDissection.ExteriorPortWords.Search.GroupArrowscfe8c54456faa019.From1P22L4ToP22L1
#print axioms PolygonDissection.ExteriorPortWords.Search.GroupArrowscfe8c54456faa019.From1P22L4ToP22L1.transfer

namespace PolygonDissection.ExteriorPortWords.Search.GroupArrowscfe8c54456faa019.From1P22L6ToP22L1
open Renamed
set_option maxRecDepth 100000
set_option maxHeartbeats 0

private def sourceRecord : Record :=
  ⟨22,6,⟨#[⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,3,6⟩],[⟨0,1,0,0,false⟩,⟨1,2,0,0,false⟩,⟨2,3,0,0,false⟩,⟨3,4,0,1,false⟩,⟨4,5,0,1,false⟩,⟨5,6,0,2,false⟩,⟨6,0,0,2,false⟩,⟨7,8,1,3,false⟩,⟨8,9,1,3,false⟩,⟨9,10,1,4,false⟩,⟨10,11,1,5,false⟩,⟨11,12,1,5,false⟩,⟨12,7,1,6,false⟩,⟨14,8,2,7,false⟩,⟨13,14,2,7,true⟩,⟨8,13,2,7,true⟩],3⟩,
   []⟩
private def data : Renamed.Data := ⟨#[0,1,2,3,4,5,6,7,8,9,10,11,12,13,14],⟨#[0,1,2,3,4,5,6,7,8,9,10,11,12,13,15,14],#[0,1,2,3,4,5,6,7,8,9,10,11,12,13,15,14],#[false,false,false,false,false,false,false,false,false,false,false,false,false,true,true,true]⟩,#[(0,false),(1,false),(2,false),(3,false),(4,false),(5,false),(6,false),(7,false),(8,false),(9,false)],#[.half,.anchor,(.cut 1),(.cut 3),(.cut 5)]⟩
private def inverse : Sites := #[0,1,2,3,4,5,6,7,8,9,10,11,12,13,14]

def arrow : ExclusionArrow 1 :=
  Renamed.graphArrow (src:=(22,6)) (dst:=(22,1)) (m:=sourceRecord.model)
    (t:=GroupArrowscfe8c54456faa019.destination.model) (d:=data) (w:=inverse)
    (by decide +kernel) GroupArrowscfe8c54456faa019.lookup_dst (by decide +kernel) (by decide +kernel)
    (by decide +kernel) (by decide +kernel) (Renamed.localGeometry_of_leaves (by decide +kernel)) (Renamed.banRows_of_signatures (by decide +kernel))

theorem transfer : IndexedExclusion 1 (22,1) → IndexedExclusion 1 (22,6) := arrow.pull

end PolygonDissection.ExteriorPortWords.Search.GroupArrowscfe8c54456faa019.From1P22L6ToP22L1
#print axioms PolygonDissection.ExteriorPortWords.Search.GroupArrowscfe8c54456faa019.From1P22L6ToP22L1.transfer

namespace PolygonDissection.ExteriorPortWords.Search.GroupArrowscfe8c54456faa019.From1P22L7ToP22L1
open Renamed
set_option maxRecDepth 100000
set_option maxHeartbeats 0

private def sourceRecord : Record :=
  ⟨22,7,⟨#[⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,3,6⟩],[⟨0,1,0,0,false⟩,⟨1,2,0,0,false⟩,⟨2,3,0,0,false⟩,⟨3,4,0,1,false⟩,⟨4,5,0,1,false⟩,⟨5,6,0,2,false⟩,⟨6,0,0,2,false⟩,⟨7,8,1,3,false⟩,⟨8,9,1,3,false⟩,⟨9,10,1,4,false⟩,⟨10,11,1,5,false⟩,⟨11,12,1,5,false⟩,⟨12,7,1,6,false⟩,⟨14,11,2,7,false⟩,⟨13,14,2,7,true⟩,⟨11,13,2,7,true⟩],3⟩,
   []⟩
private def data : Renamed.Data := ⟨#[0,1,2,3,4,5,6,10,11,12,7,8,9,13,14],⟨#[0,1,2,3,4,5,6,10,11,12,7,8,9,13,15,14],#[0,1,2,3,4,5,6,10,11,12,7,8,9,13,15,14],#[false,false,false,false,false,false,false,false,false,false,false,false,false,true,true,true]⟩,#[(0,false),(1,false),(2,false),(5,false),(6,false),(3,false),(4,false),(7,false),(8,false),(9,false)],#[.half,.anchor,(.cut 1),(.cut 3),(.cut 5)]⟩
private def inverse : Sites := #[0,1,2,3,4,5,6,10,11,12,7,8,9,13,14]

def arrow : ExclusionArrow 1 :=
  Renamed.graphArrow (src:=(22,7)) (dst:=(22,1)) (m:=sourceRecord.model)
    (t:=GroupArrowscfe8c54456faa019.destination.model) (d:=data) (w:=inverse)
    (by decide +kernel) GroupArrowscfe8c54456faa019.lookup_dst (by decide +kernel) (by decide +kernel)
    (by decide +kernel) (by decide +kernel) (Renamed.localGeometry_of_leaves (by decide +kernel)) (Renamed.banRows_of_signatures (by decide +kernel))

theorem transfer : IndexedExclusion 1 (22,1) → IndexedExclusion 1 (22,7) := arrow.pull

end PolygonDissection.ExteriorPortWords.Search.GroupArrowscfe8c54456faa019.From1P22L7ToP22L1
#print axioms PolygonDissection.ExteriorPortWords.Search.GroupArrowscfe8c54456faa019.From1P22L7ToP22L1.transfer
