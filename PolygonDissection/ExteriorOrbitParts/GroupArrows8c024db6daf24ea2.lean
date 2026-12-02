import PolygonDissection.ExteriorBanSignatures
import PolygonDissection.ExteriorIndexedArrow
import PolygonDissection.ExteriorLeafTransportCheck
namespace PolygonDissection.ExteriorPortWords.Search.GroupArrows8c024db6daf24ea2
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def destination : Record :=
  ⟨24,3,⟨#[⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,1,3⟩,⟨true,3,12⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,2,0⟩],[⟨0,1,0,0,false⟩,⟨1,2,0,0,false⟩,⟨2,3,0,0,false⟩,⟨3,4,0,1,false⟩,⟨4,5,0,1,false⟩,⟨5,6,0,2,false⟩,⟨6,0,0,2,false⟩,⟨7,8,1,3,false⟩,⟨8,9,1,3,false⟩,⟨9,10,1,4,false⟩,⟨10,11,1,5,false⟩,⟨11,12,1,5,false⟩,⟨12,7,1,6,false⟩,⟨11,14,2,7,false⟩,⟨13,11,2,7,true⟩,⟨14,13,2,7,true⟩],3⟩,
   []⟩
theorem lookup_dst : lookup 1 24 3=some destination.model := by decide +kernel
end PolygonDissection.ExteriorPortWords.Search.GroupArrows8c024db6daf24ea2

namespace PolygonDissection.ExteriorPortWords.Search.GroupArrows8c024db6daf24ea2.From1P24L5ToP24L3
open Renamed
set_option maxRecDepth 100000
set_option maxHeartbeats 0

private def sourceRecord : Record :=
  ⟨24,5,⟨#[⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,1,3⟩,⟨true,3,12⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,2,0⟩],[⟨0,1,0,0,false⟩,⟨1,2,0,0,false⟩,⟨2,3,0,0,false⟩,⟨3,4,0,1,false⟩,⟨4,5,0,1,false⟩,⟨5,6,0,2,false⟩,⟨6,0,0,2,false⟩,⟨7,8,1,3,false⟩,⟨8,9,1,3,false⟩,⟨9,10,1,4,false⟩,⟨10,11,1,5,false⟩,⟨11,12,1,5,false⟩,⟨12,7,1,6,false⟩,⟨14,11,2,7,false⟩,⟨13,14,2,7,true⟩,⟨11,13,2,7,true⟩],3⟩,
   []⟩
private def data : Renamed.Data := ⟨#[0,1,2,3,4,5,6,7,8,9,10,11,12,13,14],⟨#[0,1,2,3,4,5,6,7,8,9,10,11,12,13,15,14],#[0,1,2,3,4,5,6,7,8,9,10,11,12,13,15,14],#[false,false,false,false,false,false,false,false,false,false,false,false,false,true,true,true]⟩,#[(0,false),(1,false),(2,false),(3,false),(4,false),(5,false),(6,false),(7,false),(8,false),(9,false)],#[.half,.anchor,(.cut 1),(.cut 3),(.cut 5)]⟩
private def inverse : Sites := #[0,1,2,3,4,5,6,7,8,9,10,11,12,13,14]

def arrow : ExclusionArrow 1 :=
  Renamed.graphArrow (src:=(24,5)) (dst:=(24,3)) (m:=sourceRecord.model)
    (t:=GroupArrows8c024db6daf24ea2.destination.model) (d:=data) (w:=inverse)
    (by decide +kernel) GroupArrows8c024db6daf24ea2.lookup_dst (by decide +kernel) (by decide +kernel)
    (by decide +kernel) (by decide +kernel) (Renamed.localGeometry_of_leaves (by decide +kernel)) (Renamed.banRows_of_signatures (by decide +kernel))

theorem transfer : IndexedExclusion 1 (24,3) → IndexedExclusion 1 (24,5) := arrow.pull

end PolygonDissection.ExteriorPortWords.Search.GroupArrows8c024db6daf24ea2.From1P24L5ToP24L3
#print axioms PolygonDissection.ExteriorPortWords.Search.GroupArrows8c024db6daf24ea2.From1P24L5ToP24L3.transfer
