import PolygonDissection.ExteriorBanSignatures
import PolygonDissection.ExteriorIndexedArrow
import PolygonDissection.ExteriorLeafTransportCheck
import PolygonDissection.ExteriorOrbitParts.Original2P0Catalog
namespace PolygonDissection.ExteriorPortWords.Search.GroupArrows505f3de833ed3964
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def destination : Record :=
  ⟨0,0,⟨#[⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,3,-6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,2,6⟩,⟨true,2,0⟩],[⟨0,1,0,0,false⟩,⟨1,2,0,0,false⟩,⟨2,3,0,1,false⟩,⟨3,4,0,1,false⟩,⟨4,5,0,2,false⟩,⟨5,0,0,2,false⟩,⟨7,8,1,3,false⟩,⟨8,9,1,3,false⟩,⟨9,10,1,4,false⟩,⟨10,11,1,5,false⟩,⟨11,12,1,5,false⟩,⟨12,7,1,6,false⟩,⟨8,11,2,7,false⟩,⟨13,8,2,7,true⟩,⟨11,13,2,7,true⟩,⟨13,15,3,8,false⟩,⟨14,13,3,8,true⟩,⟨15,14,3,8,true⟩],4⟩,
   []⟩
theorem lookup_dst : lookup 2 0 0=some destination.model := Original2P0Catalog.hit (by decide +kernel)
end PolygonDissection.ExteriorPortWords.Search.GroupArrows505f3de833ed3964

namespace PolygonDissection.ExteriorPortWords.Search.GroupArrows505f3de833ed3964.From2P0L24ToP0L0
open Renamed
set_option maxRecDepth 100000
set_option maxHeartbeats 0

private def sourceRecord : Record :=
  ⟨0,24,⟨#[⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,3,-6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,2,6⟩,⟨true,2,0⟩],[⟨0,1,0,0,false⟩,⟨1,2,0,0,false⟩,⟨2,3,0,1,false⟩,⟨3,4,0,1,false⟩,⟨4,5,0,2,false⟩,⟨5,0,0,2,false⟩,⟨7,8,1,3,false⟩,⟨8,9,1,3,false⟩,⟨9,10,1,4,false⟩,⟨10,11,1,5,false⟩,⟨11,12,1,5,false⟩,⟨12,7,1,6,false⟩,⟨11,8,2,7,false⟩,⟨13,11,2,7,true⟩,⟨8,13,2,7,true⟩,⟨15,13,3,8,false⟩,⟨14,15,3,8,true⟩,⟨13,14,3,8,true⟩],4⟩,
   []⟩
private def data : Renamed.Data := ⟨#[0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15],⟨#[0,1,2,3,4,5,6,7,8,9,10,11,12,14,13,15,17,16],#[0,1,2,3,4,5,6,7,8,9,10,11,12,14,13,15,17,16],#[false,false,false,false,false,false,false,false,false,false,false,false,true,true,true,true,true,true]⟩,#[(0,false),(1,false),(2,false),(3,false),(4,false),(5,false),(6,false),(7,false),(8,false),(9,false),(10,false)],#[.half,.anchor,(.cut 1),(.cut 3),(.cut 5),(.cut 7),(.cut 9),(.cut 11),(.cut 13)]⟩
private def inverse : Sites := #[0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15]

def arrow : ExclusionArrow 2 :=
  Renamed.graphArrow (src:=(0,24)) (dst:=(0,0)) (m:=sourceRecord.model)
    (t:=GroupArrows505f3de833ed3964.destination.model) (d:=data) (w:=inverse)
    (Original2P0Catalog.hit (by decide +kernel)) GroupArrows505f3de833ed3964.lookup_dst (by decide +kernel) (by decide +kernel)
    (by decide +kernel) (by decide +kernel) (Renamed.localGeometry_of_leaves (by decide +kernel)) (Renamed.banRows_of_signatures (by decide +kernel))

theorem transfer : IndexedExclusion 2 (0,0) → IndexedExclusion 2 (0,24) := arrow.pull

end PolygonDissection.ExteriorPortWords.Search.GroupArrows505f3de833ed3964.From2P0L24ToP0L0
#print axioms PolygonDissection.ExteriorPortWords.Search.GroupArrows505f3de833ed3964.From2P0L24ToP0L0.transfer

namespace PolygonDissection.ExteriorPortWords.Search.GroupArrows505f3de833ed3964.From2P0L60ToP0L0
open Renamed
set_option maxRecDepth 100000
set_option maxHeartbeats 0

private def sourceRecord : Record :=
  ⟨0,60,⟨#[⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,3,-6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,2,6⟩,⟨true,2,0⟩],[⟨0,1,0,0,false⟩,⟨1,2,0,0,false⟩,⟨2,3,0,1,false⟩,⟨3,4,0,1,false⟩,⟨4,5,0,2,false⟩,⟨5,0,0,2,false⟩,⟨7,8,1,3,false⟩,⟨8,9,1,3,false⟩,⟨9,10,1,4,false⟩,⟨10,11,1,5,false⟩,⟨11,12,1,5,false⟩,⟨12,7,1,6,false⟩,⟨14,15,2,7,false⟩,⟨13,14,2,7,true⟩,⟨15,13,2,7,true⟩,⟨8,11,3,8,false⟩,⟨14,8,3,8,true⟩,⟨11,14,3,8,true⟩],4⟩,
   []⟩
private def data : Renamed.Data := ⟨#[0,1,2,3,4,5,6,7,8,9,10,11,12,14,13,15],⟨#[0,1,2,3,4,5,6,7,8,9,10,11,15,16,17,12,13,14],#[0,1,2,3,4,5,6,7,8,9,10,11,15,16,17,12,13,14],#[false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false]⟩,#[(0,false),(1,false),(2,false),(3,false),(4,false),(5,false),(6,false),(8,false),(7,false),(9,false),(10,false)],#[.half,.anchor,(.cut 1),(.cut 3),(.cut 9),(.cut 11),(.cut 5),(.cut 7),(.cut 13)]⟩
private def inverse : Sites := #[0,1,2,3,4,5,6,7,8,9,10,11,12,14,13,15]

def arrow : ExclusionArrow 2 :=
  Renamed.graphArrow (src:=(0,60)) (dst:=(0,0)) (m:=sourceRecord.model)
    (t:=GroupArrows505f3de833ed3964.destination.model) (d:=data) (w:=inverse)
    (Original2P0Catalog.hit (by decide +kernel)) GroupArrows505f3de833ed3964.lookup_dst (by decide +kernel) (by decide +kernel)
    (by decide +kernel) (by decide +kernel) (Renamed.localGeometry_of_leaves (by decide +kernel)) (Renamed.banRows_of_signatures (by decide +kernel))

theorem transfer : IndexedExclusion 2 (0,0) → IndexedExclusion 2 (0,60) := arrow.pull

end PolygonDissection.ExteriorPortWords.Search.GroupArrows505f3de833ed3964.From2P0L60ToP0L0
#print axioms PolygonDissection.ExteriorPortWords.Search.GroupArrows505f3de833ed3964.From2P0L60ToP0L0.transfer

namespace PolygonDissection.ExteriorPortWords.Search.GroupArrows505f3de833ed3964.From2P0L64ToP0L0
open Renamed
set_option maxRecDepth 100000
set_option maxHeartbeats 0

private def sourceRecord : Record :=
  ⟨0,64,⟨#[⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,3,-6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,2,6⟩,⟨true,2,0⟩],[⟨0,1,0,0,false⟩,⟨1,2,0,0,false⟩,⟨2,3,0,1,false⟩,⟨3,4,0,1,false⟩,⟨4,5,0,2,false⟩,⟨5,0,0,2,false⟩,⟨7,8,1,3,false⟩,⟨8,9,1,3,false⟩,⟨9,10,1,4,false⟩,⟨10,11,1,5,false⟩,⟨11,12,1,5,false⟩,⟨12,7,1,6,false⟩,⟨14,15,2,7,false⟩,⟨13,14,2,7,true⟩,⟨15,13,2,7,true⟩,⟨11,8,3,8,false⟩,⟨14,11,3,8,true⟩,⟨8,14,3,8,true⟩],4⟩,
   []⟩
private def data : Renamed.Data := ⟨#[0,1,2,3,4,5,6,7,8,9,10,11,12,14,13,15],⟨#[0,1,2,3,4,5,6,7,8,9,10,11,15,16,17,12,14,13],#[0,1,2,3,4,5,6,7,8,9,10,11,15,17,16,12,13,14],#[false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,true,true,true]⟩,#[(0,false),(1,false),(2,false),(3,false),(4,false),(5,false),(6,false),(8,false),(7,false),(9,false),(10,false)],#[.half,.anchor,(.cut 1),(.cut 3),(.cut 9),(.cut 11),(.cut 5),(.cut 7),(.cut 13)]⟩
private def inverse : Sites := #[0,1,2,3,4,5,6,7,8,9,10,11,12,14,13,15]

def arrow : ExclusionArrow 2 :=
  Renamed.graphArrow (src:=(0,64)) (dst:=(0,0)) (m:=sourceRecord.model)
    (t:=GroupArrows505f3de833ed3964.destination.model) (d:=data) (w:=inverse)
    (Original2P0Catalog.hit (by decide +kernel)) GroupArrows505f3de833ed3964.lookup_dst (by decide +kernel) (by decide +kernel)
    (by decide +kernel) (by decide +kernel) (Renamed.localGeometry_of_leaves (by decide +kernel)) (Renamed.banRows_of_signatures (by decide +kernel))

theorem transfer : IndexedExclusion 2 (0,0) → IndexedExclusion 2 (0,64) := arrow.pull

end PolygonDissection.ExteriorPortWords.Search.GroupArrows505f3de833ed3964.From2P0L64ToP0L0
#print axioms PolygonDissection.ExteriorPortWords.Search.GroupArrows505f3de833ed3964.From2P0L64ToP0L0.transfer

namespace PolygonDissection.ExteriorPortWords.Search.GroupArrows505f3de833ed3964.From2P0L107ToP0L0
open Renamed
set_option maxRecDepth 100000
set_option maxHeartbeats 0

private def sourceRecord : Record :=
  ⟨0,107,⟨#[⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,3,-6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,2,6⟩,⟨true,2,0⟩],[⟨0,1,0,0,false⟩,⟨1,2,0,0,false⟩,⟨2,3,0,1,false⟩,⟨3,4,0,1,false⟩,⟨4,5,0,2,false⟩,⟨5,0,0,2,false⟩,⟨7,8,1,3,false⟩,⟨8,9,1,3,false⟩,⟨9,10,1,4,false⟩,⟨10,11,1,5,false⟩,⟨11,12,1,5,false⟩,⟨12,7,1,6,false⟩,⟨15,14,2,7,false⟩,⟨13,15,2,7,true⟩,⟨14,13,2,7,true⟩,⟨8,11,3,8,false⟩,⟨14,8,3,8,true⟩,⟨11,14,3,8,true⟩],4⟩,
   []⟩
private def data : Renamed.Data := ⟨#[0,1,2,3,4,5,6,7,8,9,10,11,12,14,13,15],⟨#[0,1,2,3,4,5,6,7,8,9,10,11,15,17,16,12,13,14],#[0,1,2,3,4,5,6,7,8,9,10,11,15,16,17,12,14,13],#[false,false,false,false,false,false,false,false,false,false,false,false,true,true,true,false,false,false]⟩,#[(0,false),(1,false),(2,false),(3,false),(4,false),(5,false),(6,false),(8,false),(7,false),(9,false),(10,false)],#[.half,.anchor,(.cut 1),(.cut 3),(.cut 9),(.cut 11),(.cut 5),(.cut 7),(.cut 13)]⟩
private def inverse : Sites := #[0,1,2,3,4,5,6,7,8,9,10,11,12,14,13,15]

def arrow : ExclusionArrow 2 :=
  Renamed.graphArrow (src:=(0,107)) (dst:=(0,0)) (m:=sourceRecord.model)
    (t:=GroupArrows505f3de833ed3964.destination.model) (d:=data) (w:=inverse)
    (Original2P0Catalog.hit (by decide +kernel)) GroupArrows505f3de833ed3964.lookup_dst (by decide +kernel) (by decide +kernel)
    (by decide +kernel) (by decide +kernel) (Renamed.localGeometry_of_leaves (by decide +kernel)) (Renamed.banRows_of_signatures (by decide +kernel))

theorem transfer : IndexedExclusion 2 (0,0) → IndexedExclusion 2 (0,107) := arrow.pull

end PolygonDissection.ExteriorPortWords.Search.GroupArrows505f3de833ed3964.From2P0L107ToP0L0
#print axioms PolygonDissection.ExteriorPortWords.Search.GroupArrows505f3de833ed3964.From2P0L107ToP0L0.transfer
