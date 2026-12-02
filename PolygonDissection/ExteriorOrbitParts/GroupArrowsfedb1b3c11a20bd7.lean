import PolygonDissection.ExteriorBanSignatures
import PolygonDissection.ExteriorIndexedArrow
import PolygonDissection.ExteriorLeafTransportCheck
import PolygonDissection.ExteriorOrbitParts.Original2P0Catalog
namespace PolygonDissection.ExteriorPortWords.Search.GroupArrowsfedb1b3c11a20bd7
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def destination : Record :=
  ⟨0,15,⟨#[⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,3,-6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,2,6⟩,⟨true,2,0⟩,⟨true,2,0⟩],[⟨0,1,0,0,false⟩,⟨1,2,0,0,false⟩,⟨2,3,0,1,false⟩,⟨3,4,0,1,false⟩,⟨4,5,0,2,false⟩,⟨5,0,0,2,false⟩,⟨7,8,1,3,false⟩,⟨8,9,1,3,false⟩,⟨9,10,1,4,false⟩,⟨10,11,1,5,false⟩,⟨11,12,1,5,false⟩,⟨12,7,1,6,false⟩,⟨8,15,2,7,false⟩,⟨13,8,2,7,true⟩,⟨15,13,2,7,true⟩,⟨13,16,3,8,false⟩,⟨14,13,3,8,true⟩,⟨16,14,3,8,true⟩],4⟩,
   []⟩
theorem lookup_dst : lookup 2 0 15=some destination.model := Original2P0Catalog.hit (by decide +kernel)
end PolygonDissection.ExteriorPortWords.Search.GroupArrowsfedb1b3c11a20bd7

namespace PolygonDissection.ExteriorPortWords.Search.GroupArrowsfedb1b3c11a20bd7.From2P0L114ToP0L15
open Renamed
set_option maxRecDepth 100000
set_option maxHeartbeats 0

private def sourceRecord : Record :=
  ⟨0,114,⟨#[⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,3,-6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,2,6⟩,⟨true,2,0⟩,⟨true,2,0⟩],[⟨0,1,0,0,false⟩,⟨1,2,0,0,false⟩,⟨2,3,0,1,false⟩,⟨3,4,0,1,false⟩,⟨4,5,0,2,false⟩,⟨5,0,0,2,false⟩,⟨7,8,1,3,false⟩,⟨8,9,1,3,false⟩,⟨9,10,1,4,false⟩,⟨10,11,1,5,false⟩,⟨11,12,1,5,false⟩,⟨12,7,1,6,false⟩,⟨15,14,2,7,false⟩,⟨13,15,2,7,true⟩,⟨14,13,2,7,true⟩,⟨11,16,3,8,false⟩,⟨14,11,3,8,true⟩,⟨16,14,3,8,true⟩],4⟩,
   []⟩
private def data : Renamed.Data := ⟨#[0,1,2,3,4,5,6,10,11,12,7,8,9,14,13,16,15],⟨#[0,1,2,3,4,5,9,10,11,6,7,8,15,17,16,12,13,14],#[0,1,2,3,4,5,9,10,11,6,7,8,15,16,17,12,14,13],#[false,false,false,false,false,false,false,false,false,false,false,false,true,true,true,false,false,false]⟩,#[(0,false),(1,false),(2,false),(5,false),(6,false),(3,false),(4,false),(8,false),(7,false),(9,false),(10,false)],#[.half,.anchor,(.cut 1),(.cut 3),(.cut 9),(.cut 11),(.cut 5),(.cut 7),(.cut 13)]⟩
private def inverse : Sites := #[0,1,2,3,4,5,6,10,11,12,7,8,9,14,13,16,15]

def arrow : ExclusionArrow 2 :=
  Renamed.graphArrow (src:=(0,114)) (dst:=(0,15)) (m:=sourceRecord.model)
    (t:=GroupArrowsfedb1b3c11a20bd7.destination.model) (d:=data) (w:=inverse)
    (Original2P0Catalog.hit (by decide +kernel)) GroupArrowsfedb1b3c11a20bd7.lookup_dst (by decide +kernel) (by decide +kernel)
    (by decide +kernel) (by decide +kernel) (Renamed.localGeometry_of_leaves (by decide +kernel)) (Renamed.banRows_of_signatures (by decide +kernel))

theorem transfer : IndexedExclusion 2 (0,15) → IndexedExclusion 2 (0,114) := arrow.pull

end PolygonDissection.ExteriorPortWords.Search.GroupArrowsfedb1b3c11a20bd7.From2P0L114ToP0L15
#print axioms PolygonDissection.ExteriorPortWords.Search.GroupArrowsfedb1b3c11a20bd7.From2P0L114ToP0L15.transfer

namespace PolygonDissection.ExteriorPortWords.Search.GroupArrowsfedb1b3c11a20bd7.From2P0L123ToP0L15
open Renamed
set_option maxRecDepth 100000
set_option maxHeartbeats 0

private def sourceRecord : Record :=
  ⟨0,123,⟨#[⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,3,-6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,2,6⟩,⟨true,2,0⟩,⟨true,2,0⟩],[⟨0,1,0,0,false⟩,⟨1,2,0,0,false⟩,⟨2,3,0,1,false⟩,⟨3,4,0,1,false⟩,⟨4,5,0,2,false⟩,⟨5,0,0,2,false⟩,⟨7,8,1,3,false⟩,⟨8,9,1,3,false⟩,⟨9,10,1,4,false⟩,⟨10,11,1,5,false⟩,⟨11,12,1,5,false⟩,⟨12,7,1,6,false⟩,⟨15,14,2,7,false⟩,⟨13,15,2,7,true⟩,⟨14,13,2,7,true⟩,⟨16,8,3,8,false⟩,⟨14,16,3,8,true⟩,⟨8,14,3,8,true⟩],4⟩,
   []⟩
private def data : Renamed.Data := ⟨#[0,1,2,3,4,5,6,7,8,9,10,11,12,14,13,16,15],⟨#[0,1,2,3,4,5,6,7,8,9,10,11,15,17,16,12,14,13],#[0,1,2,3,4,5,6,7,8,9,10,11,15,17,16,12,14,13],#[false,false,false,false,false,false,false,false,false,false,false,false,true,true,true,true,true,true]⟩,#[(0,false),(1,false),(2,false),(3,false),(4,false),(5,false),(6,false),(8,false),(7,false),(9,false),(10,false)],#[.half,.anchor,(.cut 1),(.cut 3),(.cut 9),(.cut 11),(.cut 5),(.cut 7),(.cut 13)]⟩
private def inverse : Sites := #[0,1,2,3,4,5,6,7,8,9,10,11,12,14,13,16,15]

def arrow : ExclusionArrow 2 :=
  Renamed.graphArrow (src:=(0,123)) (dst:=(0,15)) (m:=sourceRecord.model)
    (t:=GroupArrowsfedb1b3c11a20bd7.destination.model) (d:=data) (w:=inverse)
    (Original2P0Catalog.hit (by decide +kernel)) GroupArrowsfedb1b3c11a20bd7.lookup_dst (by decide +kernel) (by decide +kernel)
    (by decide +kernel) (by decide +kernel) (Renamed.localGeometry_of_leaves (by decide +kernel)) (Renamed.banRows_of_signatures (by decide +kernel))

theorem transfer : IndexedExclusion 2 (0,15) → IndexedExclusion 2 (0,123) := arrow.pull

end PolygonDissection.ExteriorPortWords.Search.GroupArrowsfedb1b3c11a20bd7.From2P0L123ToP0L15
#print axioms PolygonDissection.ExteriorPortWords.Search.GroupArrowsfedb1b3c11a20bd7.From2P0L123ToP0L15.transfer

namespace PolygonDissection.ExteriorPortWords.Search.GroupArrowsfedb1b3c11a20bd7.From2P0L124ToP0L15
open Renamed
set_option maxRecDepth 100000
set_option maxHeartbeats 0

private def sourceRecord : Record :=
  ⟨0,124,⟨#[⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,3,-6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,2,6⟩,⟨true,2,0⟩,⟨true,2,0⟩],[⟨0,1,0,0,false⟩,⟨1,2,0,0,false⟩,⟨2,3,0,1,false⟩,⟨3,4,0,1,false⟩,⟨4,5,0,2,false⟩,⟨5,0,0,2,false⟩,⟨7,8,1,3,false⟩,⟨8,9,1,3,false⟩,⟨9,10,1,4,false⟩,⟨10,11,1,5,false⟩,⟨11,12,1,5,false⟩,⟨12,7,1,6,false⟩,⟨15,14,2,7,false⟩,⟨13,15,2,7,true⟩,⟨14,13,2,7,true⟩,⟨16,11,3,8,false⟩,⟨14,16,3,8,true⟩,⟨11,14,3,8,true⟩],4⟩,
   []⟩
private def data : Renamed.Data := ⟨#[0,1,2,3,4,5,6,10,11,12,7,8,9,14,13,16,15],⟨#[0,1,2,3,4,5,9,10,11,6,7,8,15,17,16,12,14,13],#[0,1,2,3,4,5,9,10,11,6,7,8,15,17,16,12,14,13],#[false,false,false,false,false,false,false,false,false,false,false,false,true,true,true,true,true,true]⟩,#[(0,false),(1,false),(2,false),(5,false),(6,false),(3,false),(4,false),(8,false),(7,false),(9,false),(10,false)],#[.half,.anchor,(.cut 1),(.cut 3),(.cut 9),(.cut 11),(.cut 5),(.cut 7),(.cut 13)]⟩
private def inverse : Sites := #[0,1,2,3,4,5,6,10,11,12,7,8,9,14,13,16,15]

def arrow : ExclusionArrow 2 :=
  Renamed.graphArrow (src:=(0,124)) (dst:=(0,15)) (m:=sourceRecord.model)
    (t:=GroupArrowsfedb1b3c11a20bd7.destination.model) (d:=data) (w:=inverse)
    (Original2P0Catalog.hit (by decide +kernel)) GroupArrowsfedb1b3c11a20bd7.lookup_dst (by decide +kernel) (by decide +kernel)
    (by decide +kernel) (by decide +kernel) (Renamed.localGeometry_of_leaves (by decide +kernel)) (Renamed.banRows_of_signatures (by decide +kernel))

theorem transfer : IndexedExclusion 2 (0,15) → IndexedExclusion 2 (0,124) := arrow.pull

end PolygonDissection.ExteriorPortWords.Search.GroupArrowsfedb1b3c11a20bd7.From2P0L124ToP0L15
#print axioms PolygonDissection.ExteriorPortWords.Search.GroupArrowsfedb1b3c11a20bd7.From2P0L124ToP0L15.transfer
