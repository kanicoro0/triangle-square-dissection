import PolygonDissection.ExteriorBanSignatures
import PolygonDissection.ExteriorIndexedArrow
import PolygonDissection.ExteriorLeafTransportCheck
namespace PolygonDissection.ExteriorPortWords.Search.GroupArrows817c0cefe1d55764
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def destination : Record :=
  ⟨15,2,⟨#[⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,2,-6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,3,12⟩,⟨true,1,3⟩,⟨false,2,0⟩],[⟨0,1,0,0,false⟩,⟨1,2,0,0,false⟩,⟨2,3,0,1,false⟩,⟨3,4,0,1,false⟩,⟨4,5,0,2,false⟩,⟨5,0,0,2,false⟩,⟨7,8,1,3,false⟩,⟨8,9,1,3,false⟩,⟨9,10,1,4,false⟩,⟨10,11,1,4,false⟩,⟨11,12,1,5,false⟩,⟨12,13,1,5,false⟩,⟨13,7,1,6,false⟩,⟨1,14,2,7,false⟩,⟨6,1,2,7,true⟩,⟨14,6,2,7,true⟩],3⟩,
   []⟩
theorem lookup_dst : lookup 1 15 2=some destination.model := by decide +kernel
end PolygonDissection.ExteriorPortWords.Search.GroupArrows817c0cefe1d55764

namespace PolygonDissection.ExteriorPortWords.Search.GroupArrows817c0cefe1d55764.From1P19L9ToP15L2
open Renamed
set_option maxRecDepth 100000
set_option maxHeartbeats 0

private def sourceRecord : Record :=
  ⟨19,9,⟨#[⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,2,-6⟩,⟨true,1,3⟩,⟨true,3,12⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨false,2,0⟩],[⟨0,1,0,0,false⟩,⟨1,2,0,0,false⟩,⟨2,3,0,1,false⟩,⟨3,4,0,1,false⟩,⟨4,5,0,2,false⟩,⟨5,0,0,2,false⟩,⟨7,8,1,3,false⟩,⟨8,9,1,3,false⟩,⟨9,10,1,4,false⟩,⟨10,11,1,4,false⟩,⟨11,12,1,5,false⟩,⟨12,13,1,5,false⟩,⟨13,7,1,6,false⟩,⟨14,1,2,7,false⟩,⟨6,14,2,7,true⟩,⟨1,6,2,7,true⟩],3⟩,
   []⟩
private def data : Renamed.Data := ⟨#[0,1,2,3,4,5,6,13,12,11,10,9,8,7,14],⟨#[0,1,2,3,4,5,11,10,9,8,7,6,12,13,15,14],#[0,1,2,3,4,5,11,10,9,8,7,6,12,13,15,14],#[false,false,false,false,false,false,true,true,true,true,true,true,true,true,true,true]⟩,#[(0,false),(1,false),(2,false),(5,false),(4,false),(3,false),(6,false),(7,false),(8,false),(9,false)],#[.half,.anchor,(.cut 1),(.cut 3),(.cut 5)]⟩
private def inverse : Sites := #[0,1,2,3,4,5,6,13,12,11,10,9,8,7,14]

def arrow : ExclusionArrow 1 :=
  Renamed.graphArrow (src:=(19,9)) (dst:=(15,2)) (m:=sourceRecord.model)
    (t:=GroupArrows817c0cefe1d55764.destination.model) (d:=data) (w:=inverse)
    (by decide +kernel) GroupArrows817c0cefe1d55764.lookup_dst (by decide +kernel) (by decide +kernel)
    (by decide +kernel) (by decide +kernel) (Renamed.localGeometry_of_leaves (by decide +kernel)) (Renamed.banRows_of_signatures (by decide +kernel))

theorem transfer : IndexedExclusion 1 (15,2) → IndexedExclusion 1 (19,9) := arrow.pull

end PolygonDissection.ExteriorPortWords.Search.GroupArrows817c0cefe1d55764.From1P19L9ToP15L2
#print axioms PolygonDissection.ExteriorPortWords.Search.GroupArrows817c0cefe1d55764.From1P19L9ToP15L2.transfer

namespace PolygonDissection.ExteriorPortWords.Search.GroupArrows817c0cefe1d55764.From1P19L10ToP15L2
open Renamed
set_option maxRecDepth 100000
set_option maxHeartbeats 0

private def sourceRecord : Record :=
  ⟨19,10,⟨#[⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,2,-6⟩,⟨true,1,3⟩,⟨true,3,12⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨false,2,0⟩],[⟨0,1,0,0,false⟩,⟨1,2,0,0,false⟩,⟨2,3,0,1,false⟩,⟨3,4,0,1,false⟩,⟨4,5,0,2,false⟩,⟨5,0,0,2,false⟩,⟨7,8,1,3,false⟩,⟨8,9,1,3,false⟩,⟨9,10,1,4,false⟩,⟨10,11,1,4,false⟩,⟨11,12,1,5,false⟩,⟨12,13,1,5,false⟩,⟨13,7,1,6,false⟩,⟨14,3,2,7,false⟩,⟨6,14,2,7,true⟩,⟨3,6,2,7,true⟩],3⟩,
   []⟩
private def data : Renamed.Data := ⟨#[4,5,0,1,2,3,6,13,12,11,10,9,8,7,14],⟨#[4,5,0,1,2,3,11,10,9,8,7,6,12,13,15,14],#[2,3,4,5,0,1,11,10,9,8,7,6,12,13,15,14],#[false,false,false,false,false,false,true,true,true,true,true,true,true,true,true,true]⟩,#[(2,false),(0,false),(1,false),(5,false),(4,false),(3,false),(6,false),(7,false),(8,false),(9,false)],#[.half,.anchor,(.cut 1),(.cut 3),(.cut 5)]⟩
private def inverse : Sites := #[2,3,4,5,0,1,6,13,12,11,10,9,8,7,14]

def arrow : ExclusionArrow 1 :=
  Renamed.graphArrow (src:=(19,10)) (dst:=(15,2)) (m:=sourceRecord.model)
    (t:=GroupArrows817c0cefe1d55764.destination.model) (d:=data) (w:=inverse)
    (by decide +kernel) GroupArrows817c0cefe1d55764.lookup_dst (by decide +kernel) (by decide +kernel)
    (by decide +kernel) (by decide +kernel) (Renamed.localGeometry_of_leaves (by decide +kernel)) (Renamed.banRows_of_signatures (by decide +kernel))

theorem transfer : IndexedExclusion 1 (15,2) → IndexedExclusion 1 (19,10) := arrow.pull

end PolygonDissection.ExteriorPortWords.Search.GroupArrows817c0cefe1d55764.From1P19L10ToP15L2
#print axioms PolygonDissection.ExteriorPortWords.Search.GroupArrows817c0cefe1d55764.From1P19L10ToP15L2.transfer

namespace PolygonDissection.ExteriorPortWords.Search.GroupArrows817c0cefe1d55764.From1P19L11ToP15L2
open Renamed
set_option maxRecDepth 100000
set_option maxHeartbeats 0

private def sourceRecord : Record :=
  ⟨19,11,⟨#[⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,2,-6⟩,⟨true,1,3⟩,⟨true,3,12⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨false,2,0⟩],[⟨0,1,0,0,false⟩,⟨1,2,0,0,false⟩,⟨2,3,0,1,false⟩,⟨3,4,0,1,false⟩,⟨4,5,0,2,false⟩,⟨5,0,0,2,false⟩,⟨7,8,1,3,false⟩,⟨8,9,1,3,false⟩,⟨9,10,1,4,false⟩,⟨10,11,1,4,false⟩,⟨11,12,1,5,false⟩,⟨12,13,1,5,false⟩,⟨13,7,1,6,false⟩,⟨14,5,2,7,false⟩,⟨6,14,2,7,true⟩,⟨5,6,2,7,true⟩],3⟩,
   []⟩
private def data : Renamed.Data := ⟨#[0,5,4,3,2,1,6,13,12,11,10,9,8,7,14],⟨#[5,4,3,2,1,0,11,10,9,8,7,6,12,13,15,14],#[5,4,3,2,1,0,11,10,9,8,7,6,12,13,15,14],#[true,true,true,true,true,true,true,true,true,true,true,true,true,true,true,true]⟩,#[(2,false),(1,false),(0,false),(5,false),(4,false),(3,false),(6,false),(7,false),(8,false),(9,false)],#[.half,.anchor,(.cut 1),(.cut 3),(.cut 5)]⟩
private def inverse : Sites := #[0,5,4,3,2,1,6,13,12,11,10,9,8,7,14]

def arrow : ExclusionArrow 1 :=
  Renamed.graphArrow (src:=(19,11)) (dst:=(15,2)) (m:=sourceRecord.model)
    (t:=GroupArrows817c0cefe1d55764.destination.model) (d:=data) (w:=inverse)
    (by decide +kernel) GroupArrows817c0cefe1d55764.lookup_dst (by decide +kernel) (by decide +kernel)
    (by decide +kernel) (by decide +kernel) (Renamed.localGeometry_of_leaves (by decide +kernel)) (Renamed.banRows_of_signatures (by decide +kernel))

theorem transfer : IndexedExclusion 1 (15,2) → IndexedExclusion 1 (19,11) := arrow.pull

end PolygonDissection.ExteriorPortWords.Search.GroupArrows817c0cefe1d55764.From1P19L11ToP15L2
#print axioms PolygonDissection.ExteriorPortWords.Search.GroupArrows817c0cefe1d55764.From1P19L11ToP15L2.transfer
