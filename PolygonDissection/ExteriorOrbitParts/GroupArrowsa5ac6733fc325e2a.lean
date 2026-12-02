import PolygonDissection.ExteriorBanSignatures
import PolygonDissection.ExteriorIndexedArrow
import PolygonDissection.ExteriorLeafTransportCheck
import PolygonDissection.ExteriorOrbitParts.Original2P0Catalog
namespace PolygonDissection.ExteriorPortWords.Search.GroupArrowsa5ac6733fc325e2a
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def destination : Record :=
  ⟨0,4,⟨#[⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,3,-6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,2,6⟩,⟨true,2,0⟩],[⟨0,1,0,0,false⟩,⟨1,2,0,0,false⟩,⟨2,3,0,1,false⟩,⟨3,4,0,1,false⟩,⟨4,5,0,2,false⟩,⟨5,0,0,2,false⟩,⟨7,8,1,3,false⟩,⟨8,9,1,3,false⟩,⟨9,10,1,4,false⟩,⟨10,11,1,5,false⟩,⟨11,12,1,5,false⟩,⟨12,7,1,6,false⟩,⟨8,14,2,7,false⟩,⟨13,8,2,7,true⟩,⟨14,13,2,7,true⟩,⟨11,15,3,8,false⟩,⟨14,11,3,8,true⟩,⟨15,14,3,8,true⟩],4⟩,
   []⟩
theorem lookup_dst : lookup 2 0 4=some destination.model := Original2P0Catalog.hit (by decide +kernel)
end PolygonDissection.ExteriorPortWords.Search.GroupArrowsa5ac6733fc325e2a

namespace PolygonDissection.ExteriorPortWords.Search.GroupArrowsa5ac6733fc325e2a.From2P0L84ToP0L4
open Renamed
set_option maxRecDepth 100000
set_option maxHeartbeats 0

private def sourceRecord : Record :=
  ⟨0,84,⟨#[⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,3,-6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,2,6⟩,⟨true,2,0⟩],[⟨0,1,0,0,false⟩,⟨1,2,0,0,false⟩,⟨2,3,0,1,false⟩,⟨3,4,0,1,false⟩,⟨4,5,0,2,false⟩,⟨5,0,0,2,false⟩,⟨7,8,1,3,false⟩,⟨8,9,1,3,false⟩,⟨9,10,1,4,false⟩,⟨10,11,1,5,false⟩,⟨11,12,1,5,false⟩,⟨12,7,1,6,false⟩,⟨15,8,2,7,false⟩,⟨13,15,2,7,true⟩,⟨8,13,2,7,true⟩,⟨13,11,3,8,false⟩,⟨14,13,3,8,true⟩,⟨11,14,3,8,true⟩],4⟩,
   []⟩
private def data : Renamed.Data := ⟨#[0,1,2,3,4,5,6,10,11,12,7,8,9,14,13,15],⟨#[0,1,2,3,4,5,9,10,11,6,7,8,15,17,16,12,14,13],#[0,1,2,3,4,5,9,10,11,6,7,8,15,17,16,12,14,13],#[false,false,false,false,false,false,false,false,false,false,false,false,true,true,true,true,true,true]⟩,#[(0,false),(1,false),(2,false),(5,false),(6,false),(3,false),(4,false),(8,false),(7,false),(9,false),(10,false)],#[.half,.anchor,(.cut 1),(.cut 3),(.cut 9),(.cut 11),(.cut 5),(.cut 7),(.cut 13)]⟩
private def inverse : Sites := #[0,1,2,3,4,5,6,10,11,12,7,8,9,14,13,15]

def arrow : ExclusionArrow 2 :=
  Renamed.graphArrow (src:=(0,84)) (dst:=(0,4)) (m:=sourceRecord.model)
    (t:=GroupArrowsa5ac6733fc325e2a.destination.model) (d:=data) (w:=inverse)
    (Original2P0Catalog.hit (by decide +kernel)) GroupArrowsa5ac6733fc325e2a.lookup_dst (by decide +kernel) (by decide +kernel)
    (by decide +kernel) (by decide +kernel) (Renamed.localGeometry_of_leaves (by decide +kernel)) (Renamed.banRows_of_signatures (by decide +kernel))

theorem transfer : IndexedExclusion 2 (0,4) → IndexedExclusion 2 (0,84) := arrow.pull

end PolygonDissection.ExteriorPortWords.Search.GroupArrowsa5ac6733fc325e2a.From2P0L84ToP0L4
#print axioms PolygonDissection.ExteriorPortWords.Search.GroupArrowsa5ac6733fc325e2a.From2P0L84ToP0L4.transfer

namespace PolygonDissection.ExteriorPortWords.Search.GroupArrowsa5ac6733fc325e2a.From2P0L94ToP0L4
open Renamed
set_option maxRecDepth 100000
set_option maxHeartbeats 0

private def sourceRecord : Record :=
  ⟨0,94,⟨#[⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,3,-6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,2,6⟩,⟨true,2,0⟩],[⟨0,1,0,0,false⟩,⟨1,2,0,0,false⟩,⟨2,3,0,1,false⟩,⟨3,4,0,1,false⟩,⟨4,5,0,2,false⟩,⟨5,0,0,2,false⟩,⟨7,8,1,3,false⟩,⟨8,9,1,3,false⟩,⟨9,10,1,4,false⟩,⟨10,11,1,5,false⟩,⟨11,12,1,5,false⟩,⟨12,7,1,6,false⟩,⟨15,11,2,7,false⟩,⟨13,15,2,7,true⟩,⟨11,13,2,7,true⟩,⟨8,13,3,8,false⟩,⟨14,8,3,8,true⟩,⟨13,14,3,8,true⟩],4⟩,
   []⟩
private def data : Renamed.Data := ⟨#[0,1,2,3,4,5,6,7,8,9,10,11,12,14,13,15],⟨#[0,1,2,3,4,5,6,7,8,9,10,11,15,17,16,12,13,14],#[0,1,2,3,4,5,6,7,8,9,10,11,15,16,17,12,14,13],#[false,false,false,false,false,false,false,false,false,false,false,false,true,true,true,false,false,false]⟩,#[(0,false),(1,false),(2,false),(3,false),(4,false),(5,false),(6,false),(8,false),(7,false),(9,false),(10,false)],#[.half,.anchor,(.cut 1),(.cut 3),(.cut 9),(.cut 11),(.cut 5),(.cut 7),(.cut 13)]⟩
private def inverse : Sites := #[0,1,2,3,4,5,6,7,8,9,10,11,12,14,13,15]

def arrow : ExclusionArrow 2 :=
  Renamed.graphArrow (src:=(0,94)) (dst:=(0,4)) (m:=sourceRecord.model)
    (t:=GroupArrowsa5ac6733fc325e2a.destination.model) (d:=data) (w:=inverse)
    (Original2P0Catalog.hit (by decide +kernel)) GroupArrowsa5ac6733fc325e2a.lookup_dst (by decide +kernel) (by decide +kernel)
    (by decide +kernel) (by decide +kernel) (Renamed.localGeometry_of_leaves (by decide +kernel)) (Renamed.banRows_of_signatures (by decide +kernel))

theorem transfer : IndexedExclusion 2 (0,4) → IndexedExclusion 2 (0,94) := arrow.pull

end PolygonDissection.ExteriorPortWords.Search.GroupArrowsa5ac6733fc325e2a.From2P0L94ToP0L4
#print axioms PolygonDissection.ExteriorPortWords.Search.GroupArrowsa5ac6733fc325e2a.From2P0L94ToP0L4.transfer

namespace PolygonDissection.ExteriorPortWords.Search.GroupArrowsa5ac6733fc325e2a.From2P0L97ToP0L4
open Renamed
set_option maxRecDepth 100000
set_option maxHeartbeats 0

private def sourceRecord : Record :=
  ⟨0,97,⟨#[⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,3,-6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,2,6⟩,⟨true,2,0⟩],[⟨0,1,0,0,false⟩,⟨1,2,0,0,false⟩,⟨2,3,0,1,false⟩,⟨3,4,0,1,false⟩,⟨4,5,0,2,false⟩,⟨5,0,0,2,false⟩,⟨7,8,1,3,false⟩,⟨8,9,1,3,false⟩,⟨9,10,1,4,false⟩,⟨10,11,1,5,false⟩,⟨11,12,1,5,false⟩,⟨12,7,1,6,false⟩,⟨15,11,2,7,false⟩,⟨13,15,2,7,true⟩,⟨11,13,2,7,true⟩,⟨13,8,3,8,false⟩,⟨14,13,3,8,true⟩,⟨8,14,3,8,true⟩],4⟩,
   []⟩
private def data : Renamed.Data := ⟨#[0,1,2,3,4,5,6,7,8,9,10,11,12,14,13,15],⟨#[0,1,2,3,4,5,6,7,8,9,10,11,15,17,16,12,14,13],#[0,1,2,3,4,5,6,7,8,9,10,11,15,17,16,12,14,13],#[false,false,false,false,false,false,false,false,false,false,false,false,true,true,true,true,true,true]⟩,#[(0,false),(1,false),(2,false),(3,false),(4,false),(5,false),(6,false),(8,false),(7,false),(9,false),(10,false)],#[.half,.anchor,(.cut 1),(.cut 3),(.cut 9),(.cut 11),(.cut 5),(.cut 7),(.cut 13)]⟩
private def inverse : Sites := #[0,1,2,3,4,5,6,7,8,9,10,11,12,14,13,15]

def arrow : ExclusionArrow 2 :=
  Renamed.graphArrow (src:=(0,97)) (dst:=(0,4)) (m:=sourceRecord.model)
    (t:=GroupArrowsa5ac6733fc325e2a.destination.model) (d:=data) (w:=inverse)
    (Original2P0Catalog.hit (by decide +kernel)) GroupArrowsa5ac6733fc325e2a.lookup_dst (by decide +kernel) (by decide +kernel)
    (by decide +kernel) (by decide +kernel) (Renamed.localGeometry_of_leaves (by decide +kernel)) (Renamed.banRows_of_signatures (by decide +kernel))

theorem transfer : IndexedExclusion 2 (0,4) → IndexedExclusion 2 (0,97) := arrow.pull

end PolygonDissection.ExteriorPortWords.Search.GroupArrowsa5ac6733fc325e2a.From2P0L97ToP0L4
#print axioms PolygonDissection.ExteriorPortWords.Search.GroupArrowsa5ac6733fc325e2a.From2P0L97ToP0L4.transfer
