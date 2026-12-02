import PolygonDissection.ExteriorBanSignatures
import PolygonDissection.ExteriorIndexedArrow
import PolygonDissection.ExteriorLeafTransportCheck
namespace PolygonDissection.ExteriorPortWords.Search.GroupArrowsbd76979eb9551382
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def destination : Record :=
  ⟨3,2,⟨#[⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,3,-6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,2,0⟩],[⟨0,1,0,0,false⟩,⟨1,2,0,0,false⟩,⟨2,3,0,1,false⟩,⟨3,4,0,1,false⟩,⟨4,5,0,2,false⟩,⟨5,0,0,2,false⟩,⟨7,8,1,3,false⟩,⟨8,9,1,3,false⟩,⟨9,10,1,3,false⟩,⟨10,11,1,4,false⟩,⟨11,12,1,5,false⟩,⟨12,13,1,5,false⟩,⟨13,7,1,6,false⟩,⟨8,15,2,7,false⟩,⟨14,8,2,7,true⟩,⟨15,14,2,7,true⟩],3⟩,
   []⟩
theorem lookup_dst : lookup 1 3 2=some destination.model := by decide +kernel
end PolygonDissection.ExteriorPortWords.Search.GroupArrowsbd76979eb9551382

namespace PolygonDissection.ExteriorPortWords.Search.GroupArrowsbd76979eb9551382.From1P3L5ToP3L2
open Renamed
set_option maxRecDepth 100000
set_option maxHeartbeats 0

private def sourceRecord : Record :=
  ⟨3,5,⟨#[⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,3,-6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,2,0⟩],[⟨0,1,0,0,false⟩,⟨1,2,0,0,false⟩,⟨2,3,0,1,false⟩,⟨3,4,0,1,false⟩,⟨4,5,0,2,false⟩,⟨5,0,0,2,false⟩,⟨7,8,1,3,false⟩,⟨8,9,1,3,false⟩,⟨9,10,1,3,false⟩,⟨10,11,1,4,false⟩,⟨11,12,1,5,false⟩,⟨12,13,1,5,false⟩,⟨13,7,1,6,false⟩,⟨9,15,2,7,false⟩,⟨14,9,2,7,true⟩,⟨15,14,2,7,true⟩],3⟩,
   []⟩
private def data : Renamed.Data := ⟨#[0,1,2,3,4,5,6,10,9,8,7,13,12,11,14,15],⟨#[0,1,2,3,4,5,8,7,6,12,11,10,9,13,14,15],#[0,1,2,3,4,5,8,7,6,12,11,10,9,13,14,15],#[false,false,false,false,false,false,true,true,true,true,true,true,true,false,false,false]⟩,#[(0,false),(1,false),(2,false),(3,false),(6,false),(5,false),(4,false),(7,false),(8,false),(9,false)],#[.half,.anchor,(.cut 1),(.cut 3),(.cut 5)]⟩
private def inverse : Sites := #[0,1,2,3,4,5,6,10,9,8,7,13,12,11,14,15]

def arrow : ExclusionArrow 1 :=
  Renamed.graphArrow (src:=(3,5)) (dst:=(3,2)) (m:=sourceRecord.model)
    (t:=GroupArrowsbd76979eb9551382.destination.model) (d:=data) (w:=inverse)
    (by decide +kernel) GroupArrowsbd76979eb9551382.lookup_dst (by decide +kernel) (by decide +kernel)
    (by decide +kernel) (by decide +kernel) (Renamed.localGeometry_of_leaves (by decide +kernel)) (Renamed.banRows_of_signatures (by decide +kernel))

theorem transfer : IndexedExclusion 1 (3,2) → IndexedExclusion 1 (3,5) := arrow.pull

end PolygonDissection.ExteriorPortWords.Search.GroupArrowsbd76979eb9551382.From1P3L5ToP3L2
#print axioms PolygonDissection.ExteriorPortWords.Search.GroupArrowsbd76979eb9551382.From1P3L5ToP3L2.transfer

namespace PolygonDissection.ExteriorPortWords.Search.GroupArrowsbd76979eb9551382.From1P3L9ToP3L2
open Renamed
set_option maxRecDepth 100000
set_option maxHeartbeats 0

private def sourceRecord : Record :=
  ⟨3,9,⟨#[⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,3,-6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,2,0⟩],[⟨0,1,0,0,false⟩,⟨1,2,0,0,false⟩,⟨2,3,0,1,false⟩,⟨3,4,0,1,false⟩,⟨4,5,0,2,false⟩,⟨5,0,0,2,false⟩,⟨7,8,1,3,false⟩,⟨8,9,1,3,false⟩,⟨9,10,1,3,false⟩,⟨10,11,1,4,false⟩,⟨11,12,1,5,false⟩,⟨12,13,1,5,false⟩,⟨13,7,1,6,false⟩,⟨15,8,2,7,false⟩,⟨14,15,2,7,true⟩,⟨8,14,2,7,true⟩],3⟩,
   []⟩
private def data : Renamed.Data := ⟨#[0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15],⟨#[0,1,2,3,4,5,6,7,8,9,10,11,12,13,15,14],#[0,1,2,3,4,5,6,7,8,9,10,11,12,13,15,14],#[false,false,false,false,false,false,false,false,false,false,false,false,false,true,true,true]⟩,#[(0,false),(1,false),(2,false),(3,false),(4,false),(5,false),(6,false),(7,false),(8,false),(9,false)],#[.half,.anchor,(.cut 1),(.cut 3),(.cut 5)]⟩
private def inverse : Sites := #[0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15]

def arrow : ExclusionArrow 1 :=
  Renamed.graphArrow (src:=(3,9)) (dst:=(3,2)) (m:=sourceRecord.model)
    (t:=GroupArrowsbd76979eb9551382.destination.model) (d:=data) (w:=inverse)
    (by decide +kernel) GroupArrowsbd76979eb9551382.lookup_dst (by decide +kernel) (by decide +kernel)
    (by decide +kernel) (by decide +kernel) (Renamed.localGeometry_of_leaves (by decide +kernel)) (Renamed.banRows_of_signatures (by decide +kernel))

theorem transfer : IndexedExclusion 1 (3,2) → IndexedExclusion 1 (3,9) := arrow.pull

end PolygonDissection.ExteriorPortWords.Search.GroupArrowsbd76979eb9551382.From1P3L9ToP3L2
#print axioms PolygonDissection.ExteriorPortWords.Search.GroupArrowsbd76979eb9551382.From1P3L9ToP3L2.transfer

namespace PolygonDissection.ExteriorPortWords.Search.GroupArrowsbd76979eb9551382.From1P3L10ToP3L2
open Renamed
set_option maxRecDepth 100000
set_option maxHeartbeats 0

private def sourceRecord : Record :=
  ⟨3,10,⟨#[⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,3,-6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,2,0⟩],[⟨0,1,0,0,false⟩,⟨1,2,0,0,false⟩,⟨2,3,0,1,false⟩,⟨3,4,0,1,false⟩,⟨4,5,0,2,false⟩,⟨5,0,0,2,false⟩,⟨7,8,1,3,false⟩,⟨8,9,1,3,false⟩,⟨9,10,1,3,false⟩,⟨10,11,1,4,false⟩,⟨11,12,1,5,false⟩,⟨12,13,1,5,false⟩,⟨13,7,1,6,false⟩,⟨15,9,2,7,false⟩,⟨14,15,2,7,true⟩,⟨9,14,2,7,true⟩],3⟩,
   []⟩
private def data : Renamed.Data := ⟨#[0,1,2,3,4,5,6,10,9,8,7,13,12,11,14,15],⟨#[0,1,2,3,4,5,8,7,6,12,11,10,9,13,15,14],#[0,1,2,3,4,5,8,7,6,12,11,10,9,13,15,14],#[false,false,false,false,false,false,true,true,true,true,true,true,true,true,true,true]⟩,#[(0,false),(1,false),(2,false),(3,false),(6,false),(5,false),(4,false),(7,false),(8,false),(9,false)],#[.half,.anchor,(.cut 1),(.cut 3),(.cut 5)]⟩
private def inverse : Sites := #[0,1,2,3,4,5,6,10,9,8,7,13,12,11,14,15]

def arrow : ExclusionArrow 1 :=
  Renamed.graphArrow (src:=(3,10)) (dst:=(3,2)) (m:=sourceRecord.model)
    (t:=GroupArrowsbd76979eb9551382.destination.model) (d:=data) (w:=inverse)
    (by decide +kernel) GroupArrowsbd76979eb9551382.lookup_dst (by decide +kernel) (by decide +kernel)
    (by decide +kernel) (by decide +kernel) (Renamed.localGeometry_of_leaves (by decide +kernel)) (Renamed.banRows_of_signatures (by decide +kernel))

theorem transfer : IndexedExclusion 1 (3,2) → IndexedExclusion 1 (3,10) := arrow.pull

end PolygonDissection.ExteriorPortWords.Search.GroupArrowsbd76979eb9551382.From1P3L10ToP3L2
#print axioms PolygonDissection.ExteriorPortWords.Search.GroupArrowsbd76979eb9551382.From1P3L10ToP3L2.transfer
