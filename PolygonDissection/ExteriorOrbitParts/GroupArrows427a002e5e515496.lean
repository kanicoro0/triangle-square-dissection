import PolygonDissection.ExteriorBanSignatures
import PolygonDissection.ExteriorIndexedArrow
import PolygonDissection.ExteriorLeafTransportCheck
import PolygonDissection.ExteriorOrbitParts.Original2P2Catalog
namespace PolygonDissection.ExteriorPortWords.Search.GroupArrows427a002e5e515496
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def destination : Record :=
  ⟨2,85,⟨#[⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,2,-6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,1,3⟩,⟨true,3,12⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨false,2,0⟩,⟨false,2,0⟩,⟨true,2,0⟩],[⟨0,1,0,0,false⟩,⟨1,2,0,0,false⟩,⟨2,3,0,1,false⟩,⟨3,4,0,1,false⟩,⟨4,5,0,2,false⟩,⟨5,0,0,2,false⟩,⟨7,8,1,3,false⟩,⟨8,9,1,3,false⟩,⟨9,10,1,4,false⟩,⟨10,11,1,5,false⟩,⟨11,12,1,5,false⟩,⟨12,7,1,6,false⟩,⟨14,15,2,7,false⟩,⟨6,14,2,7,true⟩,⟨15,6,2,7,true⟩,⟨8,16,3,8,false⟩,⟨13,8,3,8,true⟩,⟨16,13,3,8,true⟩],4⟩,
   []⟩
theorem lookup_dst : lookup 2 2 85=some destination.model := Original2P2Catalog.hit (by decide +kernel)
end PolygonDissection.ExteriorPortWords.Search.GroupArrows427a002e5e515496

namespace PolygonDissection.ExteriorPortWords.Search.GroupArrows427a002e5e515496.From2P2L88ToP2L85
open Renamed
set_option maxRecDepth 100000
set_option maxHeartbeats 0

private def sourceRecord : Record :=
  ⟨2,88,⟨#[⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,2,-6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,1,3⟩,⟨true,3,12⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨false,2,0⟩,⟨false,2,0⟩,⟨true,2,0⟩],[⟨0,1,0,0,false⟩,⟨1,2,0,0,false⟩,⟨2,3,0,1,false⟩,⟨3,4,0,1,false⟩,⟨4,5,0,2,false⟩,⟨5,0,0,2,false⟩,⟨7,8,1,3,false⟩,⟨8,9,1,3,false⟩,⟨9,10,1,4,false⟩,⟨10,11,1,5,false⟩,⟨11,12,1,5,false⟩,⟨12,7,1,6,false⟩,⟨14,15,2,7,false⟩,⟨6,14,2,7,true⟩,⟨15,6,2,7,true⟩,⟨16,8,3,8,false⟩,⟨13,16,3,8,true⟩,⟨8,13,3,8,true⟩],4⟩,
   []⟩
private def data : Renamed.Data := ⟨#[0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16],⟨#[0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,17,16],#[0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,17,16],#[false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,true,true,true]⟩,#[(0,false),(1,false),(2,false),(3,false),(4,false),(5,false),(6,false),(7,false),(8,false),(9,false),(10,false)],#[.half,.anchor,(.cut 1),(.cut 3),(.cut 5),(.cut 7),(.cut 9),(.cut 11),(.cut 13)]⟩
private def inverse : Sites := #[0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16]

def arrow : ExclusionArrow 2 :=
  Renamed.graphArrow (src:=(2,88)) (dst:=(2,85)) (m:=sourceRecord.model)
    (t:=GroupArrows427a002e5e515496.destination.model) (d:=data) (w:=inverse)
    (Original2P2Catalog.hit (by decide +kernel)) GroupArrows427a002e5e515496.lookup_dst (by decide +kernel) (by decide +kernel)
    (by decide +kernel) (by decide +kernel) (Renamed.localGeometry_of_leaves (by decide +kernel)) (Renamed.banRows_of_signatures (by decide +kernel))

theorem transfer : IndexedExclusion 2 (2,85) → IndexedExclusion 2 (2,88) := arrow.pull

end PolygonDissection.ExteriorPortWords.Search.GroupArrows427a002e5e515496.From2P2L88ToP2L85
#print axioms PolygonDissection.ExteriorPortWords.Search.GroupArrows427a002e5e515496.From2P2L88ToP2L85.transfer
