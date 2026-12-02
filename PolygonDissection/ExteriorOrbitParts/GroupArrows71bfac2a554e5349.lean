import PolygonDissection.ExteriorBanSignatures
import PolygonDissection.ExteriorIndexedArrow
import PolygonDissection.ExteriorLeafTransportCheck
import PolygonDissection.ExteriorOrbitParts.Original2P2Catalog
namespace PolygonDissection.ExteriorPortWords.Search.GroupArrows71bfac2a554e5349
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def destination : Record :=
  ⟨2,87,⟨#[⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,2,-6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,1,3⟩,⟨true,3,12⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨false,2,0⟩,⟨false,2,0⟩,⟨true,2,0⟩],[⟨0,1,0,0,false⟩,⟨1,2,0,0,false⟩,⟨2,3,0,1,false⟩,⟨3,4,0,1,false⟩,⟨4,5,0,2,false⟩,⟨5,0,0,2,false⟩,⟨7,8,1,3,false⟩,⟨8,9,1,3,false⟩,⟨9,10,1,4,false⟩,⟨10,11,1,5,false⟩,⟨11,12,1,5,false⟩,⟨12,7,1,6,false⟩,⟨14,15,2,7,false⟩,⟨6,14,2,7,true⟩,⟨15,6,2,7,true⟩,⟨11,16,3,8,false⟩,⟨13,11,3,8,true⟩,⟨16,13,3,8,true⟩],4⟩,
   []⟩
theorem lookup_dst : lookup 2 2 87=some destination.model := Original2P2Catalog.hit (by decide +kernel)
end PolygonDissection.ExteriorPortWords.Search.GroupArrows71bfac2a554e5349

namespace PolygonDissection.ExteriorPortWords.Search.GroupArrows71bfac2a554e5349.From2P2L89ToP2L87
open Renamed
set_option maxRecDepth 100000
set_option maxHeartbeats 0

private def sourceRecord : Record :=
  ⟨2,89,⟨#[⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,2,-6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,1,3⟩,⟨true,3,12⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨false,2,0⟩,⟨false,2,0⟩,⟨true,2,0⟩],[⟨0,1,0,0,false⟩,⟨1,2,0,0,false⟩,⟨2,3,0,1,false⟩,⟨3,4,0,1,false⟩,⟨4,5,0,2,false⟩,⟨5,0,0,2,false⟩,⟨7,8,1,3,false⟩,⟨8,9,1,3,false⟩,⟨9,10,1,4,false⟩,⟨10,11,1,5,false⟩,⟨11,12,1,5,false⟩,⟨12,7,1,6,false⟩,⟨14,15,2,7,false⟩,⟨6,14,2,7,true⟩,⟨15,6,2,7,true⟩,⟨16,11,3,8,false⟩,⟨13,16,3,8,true⟩,⟨11,13,3,8,true⟩],4⟩,
   []⟩
private def data : Renamed.Data := ⟨#[0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16],⟨#[0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,17,16],#[0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,17,16],#[false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,true,true,true]⟩,#[(0,false),(1,false),(2,false),(3,false),(4,false),(5,false),(6,false),(7,false),(8,false),(9,false),(10,false)],#[.half,.anchor,(.cut 1),(.cut 3),(.cut 5),(.cut 7),(.cut 9),(.cut 11),(.cut 13)]⟩
private def inverse : Sites := #[0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16]

def arrow : ExclusionArrow 2 :=
  Renamed.graphArrow (src:=(2,89)) (dst:=(2,87)) (m:=sourceRecord.model)
    (t:=GroupArrows71bfac2a554e5349.destination.model) (d:=data) (w:=inverse)
    (Original2P2Catalog.hit (by decide +kernel)) GroupArrows71bfac2a554e5349.lookup_dst (by decide +kernel) (by decide +kernel)
    (by decide +kernel) (by decide +kernel) (Renamed.localGeometry_of_leaves (by decide +kernel)) (Renamed.banRows_of_signatures (by decide +kernel))

theorem transfer : IndexedExclusion 2 (2,87) → IndexedExclusion 2 (2,89) := arrow.pull

end PolygonDissection.ExteriorPortWords.Search.GroupArrows71bfac2a554e5349.From2P2L89ToP2L87
#print axioms PolygonDissection.ExteriorPortWords.Search.GroupArrows71bfac2a554e5349.From2P2L89ToP2L87.transfer
