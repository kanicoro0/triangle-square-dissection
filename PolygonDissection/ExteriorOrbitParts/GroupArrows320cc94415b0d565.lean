import PolygonDissection.ExteriorBanSignatures
import PolygonDissection.ExteriorIndexedArrow
import PolygonDissection.ExteriorLeafTransportCheck
namespace PolygonDissection.ExteriorPortWords.Search.GroupArrows320cc94415b0d565
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def destination : Record :=
  ⟨1,2,⟨#[⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,2,-6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,2,9⟩,⟨true,2,9⟩,⟨true,3,6⟩,⟨false,2,0⟩],[⟨0,1,0,0,false⟩,⟨1,2,0,0,false⟩,⟨2,3,0,1,false⟩,⟨3,4,0,1,false⟩,⟨4,5,0,2,false⟩,⟨5,0,0,2,false⟩,⟨7,8,1,3,false⟩,⟨8,9,1,3,false⟩,⟨9,10,1,4,false⟩,⟨10,11,1,5,false⟩,⟨11,7,1,6,false⟩,⟨1,13,2,7,false⟩,⟨6,1,2,7,true⟩,⟨13,6,2,7,true⟩],3⟩,
   []⟩
theorem lookup_dst : lookup 1 1 2=some destination.model := by decide +kernel
end PolygonDissection.ExteriorPortWords.Search.GroupArrows320cc94415b0d565

namespace PolygonDissection.ExteriorPortWords.Search.GroupArrows320cc94415b0d565.From1P1L5ToP1L2
open Renamed
set_option maxRecDepth 100000
set_option maxHeartbeats 0

private def sourceRecord : Record :=
  ⟨1,5,⟨#[⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,2,-6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,2,9⟩,⟨true,2,9⟩,⟨true,3,6⟩,⟨false,2,0⟩],[⟨0,1,0,0,false⟩,⟨1,2,0,0,false⟩,⟨2,3,0,1,false⟩,⟨3,4,0,1,false⟩,⟨4,5,0,2,false⟩,⟨5,0,0,2,false⟩,⟨7,8,1,3,false⟩,⟨8,9,1,3,false⟩,⟨9,10,1,4,false⟩,⟨10,11,1,5,false⟩,⟨11,7,1,6,false⟩,⟨3,13,2,7,false⟩,⟨6,3,2,7,true⟩,⟨13,6,2,7,true⟩],3⟩,
   []⟩
private def data : Renamed.Data := ⟨#[4,5,0,1,2,3,6,7,8,9,10,11,12,13],⟨#[4,5,0,1,2,3,6,7,8,9,10,11,12,13],#[2,3,4,5,0,1,6,7,8,9,10,11,12,13],#[false,false,false,false,false,false,false,false,false,false,false,false,false,false]⟩,#[(2,false),(0,false),(1,false),(3,false),(4,false),(5,false),(6,false),(7,false),(8,false),(9,false)],#[.half,.anchor,(.cut 1),(.cut 3),(.cut 5)]⟩
private def inverse : Sites := #[2,3,4,5,0,1,6,7,8,9,10,11,12,13]

def arrow : ExclusionArrow 1 :=
  Renamed.graphArrow (src:=(1,5)) (dst:=(1,2)) (m:=sourceRecord.model)
    (t:=GroupArrows320cc94415b0d565.destination.model) (d:=data) (w:=inverse)
    (by decide +kernel) GroupArrows320cc94415b0d565.lookup_dst (by decide +kernel) (by decide +kernel)
    (by decide +kernel) (by decide +kernel) (Renamed.localGeometry_of_leaves (by decide +kernel)) (Renamed.banRows_of_signatures (by decide +kernel))

theorem transfer : IndexedExclusion 1 (1,2) → IndexedExclusion 1 (1,5) := arrow.pull

end PolygonDissection.ExteriorPortWords.Search.GroupArrows320cc94415b0d565.From1P1L5ToP1L2
#print axioms PolygonDissection.ExteriorPortWords.Search.GroupArrows320cc94415b0d565.From1P1L5ToP1L2.transfer

namespace PolygonDissection.ExteriorPortWords.Search.GroupArrows320cc94415b0d565.From1P1L8ToP1L2
open Renamed
set_option maxRecDepth 100000
set_option maxHeartbeats 0

private def sourceRecord : Record :=
  ⟨1,8,⟨#[⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,2,-6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,2,9⟩,⟨true,2,9⟩,⟨true,3,6⟩,⟨false,2,0⟩],[⟨0,1,0,0,false⟩,⟨1,2,0,0,false⟩,⟨2,3,0,1,false⟩,⟨3,4,0,1,false⟩,⟨4,5,0,2,false⟩,⟨5,0,0,2,false⟩,⟨7,8,1,3,false⟩,⟨8,9,1,3,false⟩,⟨9,10,1,4,false⟩,⟨10,11,1,5,false⟩,⟨11,7,1,6,false⟩,⟨5,13,2,7,false⟩,⟨6,5,2,7,true⟩,⟨13,6,2,7,true⟩],3⟩,
   []⟩
private def data : Renamed.Data := ⟨#[0,5,4,3,2,1,6,7,8,9,10,11,12,13],⟨#[5,4,3,2,1,0,6,7,8,9,10,11,12,13],#[5,4,3,2,1,0,6,7,8,9,10,11,12,13],#[true,true,true,true,true,true,false,false,false,false,false,false,false,false]⟩,#[(2,false),(1,false),(0,false),(3,false),(4,false),(5,false),(6,false),(7,false),(8,false),(9,false)],#[.half,.anchor,(.cut 1),(.cut 3),(.cut 5)]⟩
private def inverse : Sites := #[0,5,4,3,2,1,6,7,8,9,10,11,12,13]

def arrow : ExclusionArrow 1 :=
  Renamed.graphArrow (src:=(1,8)) (dst:=(1,2)) (m:=sourceRecord.model)
    (t:=GroupArrows320cc94415b0d565.destination.model) (d:=data) (w:=inverse)
    (by decide +kernel) GroupArrows320cc94415b0d565.lookup_dst (by decide +kernel) (by decide +kernel)
    (by decide +kernel) (by decide +kernel) (Renamed.localGeometry_of_leaves (by decide +kernel)) (Renamed.banRows_of_signatures (by decide +kernel))

theorem transfer : IndexedExclusion 1 (1,2) → IndexedExclusion 1 (1,8) := arrow.pull

end PolygonDissection.ExteriorPortWords.Search.GroupArrows320cc94415b0d565.From1P1L8ToP1L2
#print axioms PolygonDissection.ExteriorPortWords.Search.GroupArrows320cc94415b0d565.From1P1L8ToP1L2.transfer

namespace PolygonDissection.ExteriorPortWords.Search.GroupArrows320cc94415b0d565.From1P1L10ToP1L2
open Renamed
set_option maxRecDepth 100000
set_option maxHeartbeats 0

private def sourceRecord : Record :=
  ⟨1,10,⟨#[⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,2,-6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,2,9⟩,⟨true,2,9⟩,⟨true,3,6⟩,⟨false,2,0⟩],[⟨0,1,0,0,false⟩,⟨1,2,0,0,false⟩,⟨2,3,0,1,false⟩,⟨3,4,0,1,false⟩,⟨4,5,0,2,false⟩,⟨5,0,0,2,false⟩,⟨7,8,1,3,false⟩,⟨8,9,1,3,false⟩,⟨9,10,1,4,false⟩,⟨10,11,1,5,false⟩,⟨11,7,1,6,false⟩,⟨13,3,2,7,false⟩,⟨6,13,2,7,true⟩,⟨3,6,2,7,true⟩],3⟩,
   []⟩
private def data : Renamed.Data := ⟨#[4,5,0,1,2,3,6,7,8,9,10,11,12,13],⟨#[4,5,0,1,2,3,6,7,8,9,10,11,13,12],#[2,3,4,5,0,1,6,7,8,9,10,11,13,12],#[false,false,false,false,false,false,false,false,false,false,false,true,true,true]⟩,#[(2,false),(0,false),(1,false),(3,false),(4,false),(5,false),(6,false),(7,false),(8,false),(9,false)],#[.half,.anchor,(.cut 1),(.cut 3),(.cut 5)]⟩
private def inverse : Sites := #[2,3,4,5,0,1,6,7,8,9,10,11,12,13]

def arrow : ExclusionArrow 1 :=
  Renamed.graphArrow (src:=(1,10)) (dst:=(1,2)) (m:=sourceRecord.model)
    (t:=GroupArrows320cc94415b0d565.destination.model) (d:=data) (w:=inverse)
    (by decide +kernel) GroupArrows320cc94415b0d565.lookup_dst (by decide +kernel) (by decide +kernel)
    (by decide +kernel) (by decide +kernel) (Renamed.localGeometry_of_leaves (by decide +kernel)) (Renamed.banRows_of_signatures (by decide +kernel))

theorem transfer : IndexedExclusion 1 (1,2) → IndexedExclusion 1 (1,10) := arrow.pull

end PolygonDissection.ExteriorPortWords.Search.GroupArrows320cc94415b0d565.From1P1L10ToP1L2
#print axioms PolygonDissection.ExteriorPortWords.Search.GroupArrows320cc94415b0d565.From1P1L10ToP1L2.transfer

namespace PolygonDissection.ExteriorPortWords.Search.GroupArrows320cc94415b0d565.From1P1L11ToP1L2
open Renamed
set_option maxRecDepth 100000
set_option maxHeartbeats 0

private def sourceRecord : Record :=
  ⟨1,11,⟨#[⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,2,-6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,2,9⟩,⟨true,2,9⟩,⟨true,3,6⟩,⟨false,2,0⟩],[⟨0,1,0,0,false⟩,⟨1,2,0,0,false⟩,⟨2,3,0,1,false⟩,⟨3,4,0,1,false⟩,⟨4,5,0,2,false⟩,⟨5,0,0,2,false⟩,⟨7,8,1,3,false⟩,⟨8,9,1,3,false⟩,⟨9,10,1,4,false⟩,⟨10,11,1,5,false⟩,⟨11,7,1,6,false⟩,⟨13,5,2,7,false⟩,⟨6,13,2,7,true⟩,⟨5,6,2,7,true⟩],3⟩,
   []⟩
private def data : Renamed.Data := ⟨#[0,5,4,3,2,1,6,7,8,9,10,11,12,13],⟨#[5,4,3,2,1,0,6,7,8,9,10,11,13,12],#[5,4,3,2,1,0,6,7,8,9,10,11,13,12],#[true,true,true,true,true,true,false,false,false,false,false,true,true,true]⟩,#[(2,false),(1,false),(0,false),(3,false),(4,false),(5,false),(6,false),(7,false),(8,false),(9,false)],#[.half,.anchor,(.cut 1),(.cut 3),(.cut 5)]⟩
private def inverse : Sites := #[0,5,4,3,2,1,6,7,8,9,10,11,12,13]

def arrow : ExclusionArrow 1 :=
  Renamed.graphArrow (src:=(1,11)) (dst:=(1,2)) (m:=sourceRecord.model)
    (t:=GroupArrows320cc94415b0d565.destination.model) (d:=data) (w:=inverse)
    (by decide +kernel) GroupArrows320cc94415b0d565.lookup_dst (by decide +kernel) (by decide +kernel)
    (by decide +kernel) (by decide +kernel) (Renamed.localGeometry_of_leaves (by decide +kernel)) (Renamed.banRows_of_signatures (by decide +kernel))

theorem transfer : IndexedExclusion 1 (1,2) → IndexedExclusion 1 (1,11) := arrow.pull

end PolygonDissection.ExteriorPortWords.Search.GroupArrows320cc94415b0d565.From1P1L11ToP1L2
#print axioms PolygonDissection.ExteriorPortWords.Search.GroupArrows320cc94415b0d565.From1P1L11ToP1L2.transfer
