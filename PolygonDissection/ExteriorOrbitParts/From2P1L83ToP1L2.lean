import PolygonDissection.ExteriorIndexedArrow
import PolygonDissection.ExteriorLeafTransportCheck
import PolygonDissection.ExteriorBanSignatures

namespace PolygonDissection.ExteriorPortWords.Search.From2P1L83ToP1L2
open Renamed
set_option maxRecDepth 100000
set_option maxHeartbeats 0

private def sourceRecord : Record :=
  ⟨1,83,⟨#[⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,2,-6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,3,6⟩,⟨true,2,0⟩],[⟨0,1,0,0,false⟩,⟨1,2,0,0,false⟩,⟨2,3,0,1,false⟩,⟨3,4,0,1,false⟩,⟨4,5,0,2,false⟩,⟨5,0,0,2,false⟩,⟨7,8,1,3,false⟩,⟨8,9,1,3,false⟩,⟨9,10,1,4,false⟩,⟨10,11,1,5,false⟩,⟨11,12,1,5,false⟩,⟨12,7,1,6,false⟩,⟨5,1,2,7,false⟩,⟨6,5,2,7,true⟩,⟨1,6,2,7,true⟩,⟨11,15,3,8,false⟩,⟨13,11,3,8,true⟩,⟨15,13,3,8,true⟩],4⟩,
   []⟩
private def destRecord : Record :=
  ⟨1,2,⟨#[⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,2,-6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,3,6⟩,⟨true,2,0⟩],[⟨0,1,0,0,false⟩,⟨1,2,0,0,false⟩,⟨2,3,0,1,false⟩,⟨3,4,0,1,false⟩,⟨4,5,0,2,false⟩,⟨5,0,0,2,false⟩,⟨7,8,1,3,false⟩,⟨8,9,1,3,false⟩,⟨9,10,1,4,false⟩,⟨10,11,1,5,false⟩,⟨11,12,1,5,false⟩,⟨12,7,1,6,false⟩,⟨1,3,2,7,false⟩,⟨6,1,2,7,true⟩,⟨3,6,2,7,true⟩,⟨8,15,3,8,false⟩,⟨13,8,3,8,true⟩,⟨15,13,3,8,true⟩],4⟩,
   []⟩
private def data : Renamed.Data := ⟨#[2,3,4,5,0,1,6,10,11,12,7,8,9,13,14,15],⟨#[2,3,4,5,0,1,9,10,11,6,7,8,12,13,14,15,16,17],#[4,5,0,1,2,3,9,10,11,6,7,8,12,13,14,15,16,17],#[false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false]⟩,#[(1,false),(2,false),(0,false),(5,false),(6,false),(3,false),(4,false),(7,false),(8,false),(9,false),(10,false)],#[.half,.anchor,(.cut 1),(.cut 3),(.cut 5),(.cut 7),(.cut 9),(.cut 11),(.cut 13)]⟩
private def inverse : Sites := #[4,5,0,1,2,3,6,10,11,12,7,8,9,13,14,15]

def arrow : ExclusionArrow 2 :=
  Renamed.graphArrow (src:=(1,83)) (dst:=(1,2)) (m:=sourceRecord.model)
    (t:=destRecord.model) (d:=data) (w:=inverse)
    (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel)
    (by decide +kernel) (by decide +kernel) (Renamed.localGeometry_of_leaves (by decide +kernel)) (Renamed.banRows_of_signatures (by decide +kernel))

theorem transfer : IndexedExclusion 2 (1,2) → IndexedExclusion 2 (1,83) := arrow.pull

end PolygonDissection.ExteriorPortWords.Search.From2P1L83ToP1L2
#print axioms PolygonDissection.ExteriorPortWords.Search.From2P1L83ToP1L2.transfer
