import PolygonDissection.ExteriorBanSignatures
import PolygonDissection.ExteriorIndexedArrow
import PolygonDissection.ExteriorLeafTransportCheck
namespace PolygonDissection.ExteriorPortWords.Search.GroupArrows858b35df1a53a8bd
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def destination : Record :=
  ⟨15,12,⟨#[⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,2,-6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,3,12⟩,⟨true,1,3⟩,⟨false,2,0⟩,⟨false,2,0⟩],[⟨0,1,0,0,false⟩,⟨1,2,0,0,false⟩,⟨2,3,0,1,false⟩,⟨3,4,0,1,false⟩,⟨4,5,0,2,false⟩,⟨5,0,0,2,false⟩,⟨7,8,1,3,false⟩,⟨8,9,1,3,false⟩,⟨9,10,1,4,false⟩,⟨10,11,1,4,false⟩,⟨11,12,1,5,false⟩,⟨12,13,1,5,false⟩,⟨13,7,1,6,false⟩,⟨14,15,2,7,false⟩,⟨6,14,2,7,true⟩,⟨15,6,2,7,true⟩],3⟩,
   []⟩
theorem lookup_dst : lookup 1 15 12=some destination.model := by decide +kernel
end PolygonDissection.ExteriorPortWords.Search.GroupArrows858b35df1a53a8bd

namespace PolygonDissection.ExteriorPortWords.Search.GroupArrows858b35df1a53a8bd.From1P19L12ToP15L12
open Renamed
set_option maxRecDepth 100000
set_option maxHeartbeats 0

private def sourceRecord : Record :=
  ⟨19,12,⟨#[⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,2,-6⟩,⟨true,1,3⟩,⟨true,3,12⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨false,2,0⟩,⟨false,2,0⟩],[⟨0,1,0,0,false⟩,⟨1,2,0,0,false⟩,⟨2,3,0,1,false⟩,⟨3,4,0,1,false⟩,⟨4,5,0,2,false⟩,⟨5,0,0,2,false⟩,⟨7,8,1,3,false⟩,⟨8,9,1,3,false⟩,⟨9,10,1,4,false⟩,⟨10,11,1,4,false⟩,⟨11,12,1,5,false⟩,⟨12,13,1,5,false⟩,⟨13,7,1,6,false⟩,⟨14,15,2,7,false⟩,⟨6,14,2,7,true⟩,⟨15,6,2,7,true⟩],3⟩,
   []⟩
private def data : Renamed.Data := ⟨#[0,1,2,3,4,5,6,13,12,11,10,9,8,7,14,15],⟨#[0,1,2,3,4,5,11,10,9,8,7,6,12,13,14,15],#[0,1,2,3,4,5,11,10,9,8,7,6,12,13,14,15],#[false,false,false,false,false,false,true,true,true,true,true,true,true,false,false,false]⟩,#[(0,false),(1,false),(2,false),(5,false),(4,false),(3,false),(6,false),(7,false),(8,false),(9,false)],#[.half,.anchor,(.cut 1),(.cut 3),(.cut 5)]⟩
private def inverse : Sites := #[0,1,2,3,4,5,6,13,12,11,10,9,8,7,14,15]

def arrow : ExclusionArrow 1 :=
  Renamed.graphArrow (src:=(19,12)) (dst:=(15,12)) (m:=sourceRecord.model)
    (t:=GroupArrows858b35df1a53a8bd.destination.model) (d:=data) (w:=inverse)
    (by decide +kernel) GroupArrows858b35df1a53a8bd.lookup_dst (by decide +kernel) (by decide +kernel)
    (by decide +kernel) (by decide +kernel) (Renamed.localGeometry_of_leaves (by decide +kernel)) (Renamed.banRows_of_signatures (by decide +kernel))

theorem transfer : IndexedExclusion 1 (15,12) → IndexedExclusion 1 (19,12) := arrow.pull

end PolygonDissection.ExteriorPortWords.Search.GroupArrows858b35df1a53a8bd.From1P19L12ToP15L12
#print axioms PolygonDissection.ExteriorPortWords.Search.GroupArrows858b35df1a53a8bd.From1P19L12ToP15L12.transfer
