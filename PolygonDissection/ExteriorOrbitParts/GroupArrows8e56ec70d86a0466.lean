import PolygonDissection.ExteriorBanSignatures
import PolygonDissection.ExteriorIndexedArrow
import PolygonDissection.ExteriorLeafTransportCheck
import PolygonDissection.ExteriorOrbitParts.Original2P0Catalog
namespace PolygonDissection.ExteriorPortWords.Search.GroupArrows8e56ec70d86a0466
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def destination : Record :=
  ⟨0,18,⟨#[⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,3,-6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,2,6⟩,⟨true,2,0⟩,⟨true,2,0⟩],[⟨0,1,0,0,false⟩,⟨1,2,0,0,false⟩,⟨2,3,0,1,false⟩,⟨3,4,0,1,false⟩,⟨4,5,0,2,false⟩,⟨5,0,0,2,false⟩,⟨7,8,1,3,false⟩,⟨8,9,1,3,false⟩,⟨9,10,1,4,false⟩,⟨10,11,1,5,false⟩,⟨11,12,1,5,false⟩,⟨12,7,1,6,false⟩,⟨8,15,2,7,false⟩,⟨13,8,2,7,true⟩,⟨15,13,2,7,true⟩,⟨15,16,3,8,false⟩,⟨14,15,3,8,true⟩,⟨16,14,3,8,true⟩],4⟩,
   []⟩
theorem lookup_dst : lookup 2 0 18=some destination.model := Original2P0Catalog.hit (by decide +kernel)
end PolygonDissection.ExteriorPortWords.Search.GroupArrows8e56ec70d86a0466

namespace PolygonDissection.ExteriorPortWords.Search.GroupArrows8e56ec70d86a0466.From2P0L144ToP0L18
open Renamed
set_option maxRecDepth 100000
set_option maxHeartbeats 0

private def sourceRecord : Record :=
  ⟨0,144,⟨#[⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,3,-6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,2,6⟩,⟨true,2,0⟩,⟨true,2,0⟩],[⟨0,1,0,0,false⟩,⟨1,2,0,0,false⟩,⟨2,3,0,1,false⟩,⟨3,4,0,1,false⟩,⟨4,5,0,2,false⟩,⟨5,0,0,2,false⟩,⟨7,8,1,3,false⟩,⟨8,9,1,3,false⟩,⟨9,10,1,4,false⟩,⟨10,11,1,5,false⟩,⟨11,12,1,5,false⟩,⟨12,7,1,6,false⟩,⟨15,16,2,7,false⟩,⟨13,15,2,7,true⟩,⟨16,13,2,7,true⟩,⟨15,11,3,8,false⟩,⟨14,15,3,8,true⟩,⟨11,14,3,8,true⟩],4⟩,
   []⟩
private def data : Renamed.Data := ⟨#[0,1,2,3,4,5,6,10,11,12,7,8,9,14,13,15,16],⟨#[0,1,2,3,4,5,9,10,11,6,7,8,15,16,17,12,14,13],#[0,1,2,3,4,5,9,10,11,6,7,8,15,17,16,12,13,14],#[false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,true,true,true]⟩,#[(0,false),(1,false),(2,false),(5,false),(6,false),(3,false),(4,false),(8,false),(7,false),(9,false),(10,false)],#[.half,.anchor,(.cut 1),(.cut 3),(.cut 9),(.cut 11),(.cut 5),(.cut 7),(.cut 13)]⟩
private def inverse : Sites := #[0,1,2,3,4,5,6,10,11,12,7,8,9,14,13,15,16]

def arrow : ExclusionArrow 2 :=
  Renamed.graphArrow (src:=(0,144)) (dst:=(0,18)) (m:=sourceRecord.model)
    (t:=GroupArrows8e56ec70d86a0466.destination.model) (d:=data) (w:=inverse)
    (Original2P0Catalog.hit (by decide +kernel)) GroupArrows8e56ec70d86a0466.lookup_dst (by decide +kernel) (by decide +kernel)
    (by decide +kernel) (by decide +kernel) (Renamed.localGeometry_of_leaves (by decide +kernel)) (Renamed.banRows_of_signatures (by decide +kernel))

theorem transfer : IndexedExclusion 2 (0,18) → IndexedExclusion 2 (0,144) := arrow.pull

end PolygonDissection.ExteriorPortWords.Search.GroupArrows8e56ec70d86a0466.From2P0L144ToP0L18
#print axioms PolygonDissection.ExteriorPortWords.Search.GroupArrows8e56ec70d86a0466.From2P0L144ToP0L18.transfer

namespace PolygonDissection.ExteriorPortWords.Search.GroupArrows8e56ec70d86a0466.From2P0L148ToP0L18
open Renamed
set_option maxRecDepth 100000
set_option maxHeartbeats 0

private def sourceRecord : Record :=
  ⟨0,148,⟨#[⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,3,-6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,2,6⟩,⟨true,2,0⟩,⟨true,2,0⟩],[⟨0,1,0,0,false⟩,⟨1,2,0,0,false⟩,⟨2,3,0,1,false⟩,⟨3,4,0,1,false⟩,⟨4,5,0,2,false⟩,⟨5,0,0,2,false⟩,⟨7,8,1,3,false⟩,⟨8,9,1,3,false⟩,⟨9,10,1,4,false⟩,⟨10,11,1,5,false⟩,⟨11,12,1,5,false⟩,⟨12,7,1,6,false⟩,⟨15,16,2,7,false⟩,⟨13,15,2,7,true⟩,⟨16,13,2,7,true⟩,⟨16,8,3,8,false⟩,⟨14,16,3,8,true⟩,⟨8,14,3,8,true⟩],4⟩,
   []⟩
private def data : Renamed.Data := ⟨#[0,1,2,3,4,5,6,7,8,9,10,11,12,14,13,16,15],⟨#[0,1,2,3,4,5,6,7,8,9,10,11,15,17,16,12,14,13],#[0,1,2,3,4,5,6,7,8,9,10,11,15,17,16,12,14,13],#[false,false,false,false,false,false,false,false,false,false,false,false,true,true,true,true,true,true]⟩,#[(0,false),(1,false),(2,false),(3,false),(4,false),(5,false),(6,false),(8,false),(7,false),(9,false),(10,false)],#[.half,.anchor,(.cut 1),(.cut 3),(.cut 9),(.cut 11),(.cut 5),(.cut 7),(.cut 13)]⟩
private def inverse : Sites := #[0,1,2,3,4,5,6,7,8,9,10,11,12,14,13,16,15]

def arrow : ExclusionArrow 2 :=
  Renamed.graphArrow (src:=(0,148)) (dst:=(0,18)) (m:=sourceRecord.model)
    (t:=GroupArrows8e56ec70d86a0466.destination.model) (d:=data) (w:=inverse)
    (Original2P0Catalog.hit (by decide +kernel)) GroupArrows8e56ec70d86a0466.lookup_dst (by decide +kernel) (by decide +kernel)
    (by decide +kernel) (by decide +kernel) (Renamed.localGeometry_of_leaves (by decide +kernel)) (Renamed.banRows_of_signatures (by decide +kernel))

theorem transfer : IndexedExclusion 2 (0,18) → IndexedExclusion 2 (0,148) := arrow.pull

end PolygonDissection.ExteriorPortWords.Search.GroupArrows8e56ec70d86a0466.From2P0L148ToP0L18
#print axioms PolygonDissection.ExteriorPortWords.Search.GroupArrows8e56ec70d86a0466.From2P0L148ToP0L18.transfer

namespace PolygonDissection.ExteriorPortWords.Search.GroupArrows8e56ec70d86a0466.From2P0L149ToP0L18
open Renamed
set_option maxRecDepth 100000
set_option maxHeartbeats 0

private def sourceRecord : Record :=
  ⟨0,149,⟨#[⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,3,-6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,2,6⟩,⟨true,2,0⟩,⟨true,2,0⟩],[⟨0,1,0,0,false⟩,⟨1,2,0,0,false⟩,⟨2,3,0,1,false⟩,⟨3,4,0,1,false⟩,⟨4,5,0,2,false⟩,⟨5,0,0,2,false⟩,⟨7,8,1,3,false⟩,⟨8,9,1,3,false⟩,⟨9,10,1,4,false⟩,⟨10,11,1,5,false⟩,⟨11,12,1,5,false⟩,⟨12,7,1,6,false⟩,⟨15,16,2,7,false⟩,⟨13,15,2,7,true⟩,⟨16,13,2,7,true⟩,⟨16,11,3,8,false⟩,⟨14,16,3,8,true⟩,⟨11,14,3,8,true⟩],4⟩,
   []⟩
private def data : Renamed.Data := ⟨#[0,1,2,3,4,5,6,10,11,12,7,8,9,14,13,16,15],⟨#[0,1,2,3,4,5,9,10,11,6,7,8,15,17,16,12,14,13],#[0,1,2,3,4,5,9,10,11,6,7,8,15,17,16,12,14,13],#[false,false,false,false,false,false,false,false,false,false,false,false,true,true,true,true,true,true]⟩,#[(0,false),(1,false),(2,false),(5,false),(6,false),(3,false),(4,false),(8,false),(7,false),(9,false),(10,false)],#[.half,.anchor,(.cut 1),(.cut 3),(.cut 9),(.cut 11),(.cut 5),(.cut 7),(.cut 13)]⟩
private def inverse : Sites := #[0,1,2,3,4,5,6,10,11,12,7,8,9,14,13,16,15]

def arrow : ExclusionArrow 2 :=
  Renamed.graphArrow (src:=(0,149)) (dst:=(0,18)) (m:=sourceRecord.model)
    (t:=GroupArrows8e56ec70d86a0466.destination.model) (d:=data) (w:=inverse)
    (Original2P0Catalog.hit (by decide +kernel)) GroupArrows8e56ec70d86a0466.lookup_dst (by decide +kernel) (by decide +kernel)
    (by decide +kernel) (by decide +kernel) (Renamed.localGeometry_of_leaves (by decide +kernel)) (Renamed.banRows_of_signatures (by decide +kernel))

theorem transfer : IndexedExclusion 2 (0,18) → IndexedExclusion 2 (0,149) := arrow.pull

end PolygonDissection.ExteriorPortWords.Search.GroupArrows8e56ec70d86a0466.From2P0L149ToP0L18
#print axioms PolygonDissection.ExteriorPortWords.Search.GroupArrows8e56ec70d86a0466.From2P0L149ToP0L18.transfer
