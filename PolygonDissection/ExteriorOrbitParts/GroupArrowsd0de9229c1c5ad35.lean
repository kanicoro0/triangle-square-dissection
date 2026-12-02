import PolygonDissection.ExteriorBanSignatures
import PolygonDissection.ExteriorIndexedArrow
import PolygonDissection.ExteriorLeafTransportCheck
namespace PolygonDissection.ExteriorPortWords.Search.GroupArrowsd0de9229c1c5ad35
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def destination : Record :=
  ⟨9,0,⟨#[⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,2,-6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,3,12⟩,⟨true,1,3⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩],[⟨0,1,0,0,false⟩,⟨1,2,0,0,false⟩,⟨2,3,0,1,false⟩,⟨3,4,0,1,false⟩,⟨4,5,0,2,false⟩,⟨5,0,0,2,false⟩,⟨7,8,1,3,false⟩,⟨8,9,1,3,false⟩,⟨9,10,1,3,false⟩,⟨10,11,1,4,false⟩,⟨11,12,1,5,false⟩,⟨12,13,1,5,false⟩,⟨13,7,1,6,false⟩,⟨1,3,2,7,false⟩,⟨6,1,2,7,true⟩,⟨3,6,2,7,true⟩],3⟩,
   []⟩
theorem lookup_dst : lookup 1 9 0=some destination.model := by decide +kernel
end PolygonDissection.ExteriorPortWords.Search.GroupArrowsd0de9229c1c5ad35

namespace PolygonDissection.ExteriorPortWords.Search.GroupArrowsd0de9229c1c5ad35.From1P10L7ToP9L0
open Renamed
set_option maxRecDepth 100000
set_option maxHeartbeats 0

private def sourceRecord : Record :=
  ⟨10,7,⟨#[⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,2,-6⟩,⟨true,1,3⟩,⟨true,3,12⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩],[⟨0,1,0,0,false⟩,⟨1,2,0,0,false⟩,⟨2,3,0,1,false⟩,⟨3,4,0,1,false⟩,⟨4,5,0,2,false⟩,⟨5,0,0,2,false⟩,⟨7,8,1,3,false⟩,⟨8,9,1,3,false⟩,⟨9,10,1,3,false⟩,⟨10,11,1,4,false⟩,⟨11,12,1,5,false⟩,⟨12,13,1,5,false⟩,⟨13,7,1,6,false⟩,⟨5,3,2,7,false⟩,⟨6,5,2,7,true⟩,⟨3,6,2,7,true⟩],3⟩,
   []⟩
private def data : Renamed.Data := ⟨#[0,5,4,3,2,1,6,10,9,8,7,13,12,11],⟨#[5,4,3,2,1,0,8,7,6,12,11,10,9,13,14,15],#[5,4,3,2,1,0,8,7,6,12,11,10,9,13,14,15],#[true,true,true,true,true,true,true,true,true,true,true,true,true,false,false,false]⟩,#[(2,false),(1,false),(0,false),(3,false),(6,false),(5,false),(4,false),(7,false),(8,false),(9,false)],#[.half,.anchor,(.cut 1),(.cut 3),(.cut 5)]⟩
private def inverse : Sites := #[0,5,4,3,2,1,6,10,9,8,7,13,12,11]

def arrow : ExclusionArrow 1 :=
  Renamed.graphArrow (src:=(10,7)) (dst:=(9,0)) (m:=sourceRecord.model)
    (t:=GroupArrowsd0de9229c1c5ad35.destination.model) (d:=data) (w:=inverse)
    (by decide +kernel) GroupArrowsd0de9229c1c5ad35.lookup_dst (by decide +kernel) (by decide +kernel)
    (by decide +kernel) (by decide +kernel) (Renamed.localGeometry_of_leaves (by decide +kernel)) (Renamed.banRows_of_signatures (by decide +kernel))

theorem transfer : IndexedExclusion 1 (9,0) → IndexedExclusion 1 (10,7) := arrow.pull

end PolygonDissection.ExteriorPortWords.Search.GroupArrowsd0de9229c1c5ad35.From1P10L7ToP9L0
#print axioms PolygonDissection.ExteriorPortWords.Search.GroupArrowsd0de9229c1c5ad35.From1P10L7ToP9L0.transfer
