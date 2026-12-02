import PolygonDissection.ExteriorBanSignatures
import PolygonDissection.ExteriorIndexedArrow
import PolygonDissection.ExteriorLeafTransportCheck
import PolygonDissection.ExteriorOrbitParts.Original2P2Catalog
namespace PolygonDissection.ExteriorPortWords.Search.GroupArrows844fe2ac3d40eede
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def destination : Record :=
  ⟨2,3,⟨#[⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,2,-6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,1,3⟩,⟨true,3,12⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,2,0⟩],[⟨0,1,0,0,false⟩,⟨1,2,0,0,false⟩,⟨2,3,0,1,false⟩,⟨3,4,0,1,false⟩,⟨4,5,0,2,false⟩,⟨5,0,0,2,false⟩,⟨7,8,1,3,false⟩,⟨8,9,1,3,false⟩,⟨9,10,1,4,false⟩,⟨10,11,1,5,false⟩,⟨11,12,1,5,false⟩,⟨12,7,1,6,false⟩,⟨1,3,2,7,false⟩,⟨6,1,2,7,true⟩,⟨3,6,2,7,true⟩,⟨11,14,3,8,false⟩,⟨13,11,3,8,true⟩,⟨14,13,3,8,true⟩],4⟩,
   []⟩
theorem lookup_dst : lookup 2 2 3=some destination.model := Original2P2Catalog.hit (by decide +kernel)
end PolygonDissection.ExteriorPortWords.Search.GroupArrows844fe2ac3d40eede

namespace PolygonDissection.ExteriorPortWords.Search.GroupArrows844fe2ac3d40eede.From2P2L5ToP2L3
open Renamed
set_option maxRecDepth 100000
set_option maxHeartbeats 0

private def sourceRecord : Record :=
  ⟨2,5,⟨#[⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,2,-6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,1,3⟩,⟨true,3,12⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,2,0⟩],[⟨0,1,0,0,false⟩,⟨1,2,0,0,false⟩,⟨2,3,0,1,false⟩,⟨3,4,0,1,false⟩,⟨4,5,0,2,false⟩,⟨5,0,0,2,false⟩,⟨7,8,1,3,false⟩,⟨8,9,1,3,false⟩,⟨9,10,1,4,false⟩,⟨10,11,1,5,false⟩,⟨11,12,1,5,false⟩,⟨12,7,1,6,false⟩,⟨1,3,2,7,false⟩,⟨6,1,2,7,true⟩,⟨3,6,2,7,true⟩,⟨14,11,3,8,false⟩,⟨13,14,3,8,true⟩,⟨11,13,3,8,true⟩],4⟩,
   []⟩
private def data : Renamed.Data := ⟨#[0,1,2,3,4,5,6,7,8,9,10,11,12,13,14],⟨#[0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,17,16],#[0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,17,16],#[false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,true,true,true]⟩,#[(0,false),(1,false),(2,false),(3,false),(4,false),(5,false),(6,false),(7,false),(8,false),(9,false),(10,false)],#[.half,.anchor,(.cut 1),(.cut 3),(.cut 5),(.cut 7),(.cut 9),(.cut 11),(.cut 13)]⟩
private def inverse : Sites := #[0,1,2,3,4,5,6,7,8,9,10,11,12,13,14]

def arrow : ExclusionArrow 2 :=
  Renamed.graphArrow (src:=(2,5)) (dst:=(2,3)) (m:=sourceRecord.model)
    (t:=GroupArrows844fe2ac3d40eede.destination.model) (d:=data) (w:=inverse)
    (Original2P2Catalog.hit (by decide +kernel)) GroupArrows844fe2ac3d40eede.lookup_dst (by decide +kernel) (by decide +kernel)
    (by decide +kernel) (by decide +kernel) (Renamed.localGeometry_of_leaves (by decide +kernel)) (Renamed.banRows_of_signatures (by decide +kernel))

theorem transfer : IndexedExclusion 2 (2,3) → IndexedExclusion 2 (2,5) := arrow.pull

end PolygonDissection.ExteriorPortWords.Search.GroupArrows844fe2ac3d40eede.From2P2L5ToP2L3
#print axioms PolygonDissection.ExteriorPortWords.Search.GroupArrows844fe2ac3d40eede.From2P2L5ToP2L3.transfer

namespace PolygonDissection.ExteriorPortWords.Search.GroupArrows844fe2ac3d40eede.From2P2L10ToP2L3
open Renamed
set_option maxRecDepth 100000
set_option maxHeartbeats 0

private def sourceRecord : Record :=
  ⟨2,10,⟨#[⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,2,-6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,1,3⟩,⟨true,3,12⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,2,0⟩],[⟨0,1,0,0,false⟩,⟨1,2,0,0,false⟩,⟨2,3,0,1,false⟩,⟨3,4,0,1,false⟩,⟨4,5,0,2,false⟩,⟨5,0,0,2,false⟩,⟨7,8,1,3,false⟩,⟨8,9,1,3,false⟩,⟨9,10,1,4,false⟩,⟨10,11,1,5,false⟩,⟨11,12,1,5,false⟩,⟨12,7,1,6,false⟩,⟨1,5,2,7,false⟩,⟨6,1,2,7,true⟩,⟨5,6,2,7,true⟩,⟨11,14,3,8,false⟩,⟨13,11,3,8,true⟩,⟨14,13,3,8,true⟩],4⟩,
   []⟩
private def data : Renamed.Data := ⟨#[2,3,4,5,0,1,6,7,8,9,10,11,12,13,14],⟨#[2,3,4,5,0,1,6,7,8,9,10,11,12,14,13,15,16,17],#[4,5,0,1,2,3,6,7,8,9,10,11,12,14,13,15,16,17],#[false,false,false,false,false,false,false,false,false,false,false,false,true,true,true,false,false,false]⟩,#[(1,false),(2,false),(0,false),(3,false),(4,false),(5,false),(6,false),(7,false),(8,false),(9,false),(10,false)],#[.half,.anchor,(.cut 1),(.cut 3),(.cut 5),(.cut 7),(.cut 9),(.cut 11),(.cut 13)]⟩
private def inverse : Sites := #[4,5,0,1,2,3,6,7,8,9,10,11,12,13,14]

def arrow : ExclusionArrow 2 :=
  Renamed.graphArrow (src:=(2,10)) (dst:=(2,3)) (m:=sourceRecord.model)
    (t:=GroupArrows844fe2ac3d40eede.destination.model) (d:=data) (w:=inverse)
    (Original2P2Catalog.hit (by decide +kernel)) GroupArrows844fe2ac3d40eede.lookup_dst (by decide +kernel) (by decide +kernel)
    (by decide +kernel) (by decide +kernel) (Renamed.localGeometry_of_leaves (by decide +kernel)) (Renamed.banRows_of_signatures (by decide +kernel))

theorem transfer : IndexedExclusion 2 (2,3) → IndexedExclusion 2 (2,10) := arrow.pull

end PolygonDissection.ExteriorPortWords.Search.GroupArrows844fe2ac3d40eede.From2P2L10ToP2L3
#print axioms PolygonDissection.ExteriorPortWords.Search.GroupArrows844fe2ac3d40eede.From2P2L10ToP2L3.transfer

namespace PolygonDissection.ExteriorPortWords.Search.GroupArrows844fe2ac3d40eede.From2P2L12ToP2L3
open Renamed
set_option maxRecDepth 100000
set_option maxHeartbeats 0

private def sourceRecord : Record :=
  ⟨2,12,⟨#[⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,2,-6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,1,3⟩,⟨true,3,12⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,2,0⟩],[⟨0,1,0,0,false⟩,⟨1,2,0,0,false⟩,⟨2,3,0,1,false⟩,⟨3,4,0,1,false⟩,⟨4,5,0,2,false⟩,⟨5,0,0,2,false⟩,⟨7,8,1,3,false⟩,⟨8,9,1,3,false⟩,⟨9,10,1,4,false⟩,⟨10,11,1,5,false⟩,⟨11,12,1,5,false⟩,⟨12,7,1,6,false⟩,⟨1,5,2,7,false⟩,⟨6,1,2,7,true⟩,⟨5,6,2,7,true⟩,⟨14,11,3,8,false⟩,⟨13,14,3,8,true⟩,⟨11,13,3,8,true⟩],4⟩,
   []⟩
private def data : Renamed.Data := ⟨#[2,3,4,5,0,1,6,7,8,9,10,11,12,13,14],⟨#[2,3,4,5,0,1,6,7,8,9,10,11,12,14,13,15,17,16],#[4,5,0,1,2,3,6,7,8,9,10,11,12,14,13,15,17,16],#[false,false,false,false,false,false,false,false,false,false,false,false,true,true,true,true,true,true]⟩,#[(1,false),(2,false),(0,false),(3,false),(4,false),(5,false),(6,false),(7,false),(8,false),(9,false),(10,false)],#[.half,.anchor,(.cut 1),(.cut 3),(.cut 5),(.cut 7),(.cut 9),(.cut 11),(.cut 13)]⟩
private def inverse : Sites := #[4,5,0,1,2,3,6,7,8,9,10,11,12,13,14]

def arrow : ExclusionArrow 2 :=
  Renamed.graphArrow (src:=(2,12)) (dst:=(2,3)) (m:=sourceRecord.model)
    (t:=GroupArrows844fe2ac3d40eede.destination.model) (d:=data) (w:=inverse)
    (Original2P2Catalog.hit (by decide +kernel)) GroupArrows844fe2ac3d40eede.lookup_dst (by decide +kernel) (by decide +kernel)
    (by decide +kernel) (by decide +kernel) (Renamed.localGeometry_of_leaves (by decide +kernel)) (Renamed.banRows_of_signatures (by decide +kernel))

theorem transfer : IndexedExclusion 2 (2,3) → IndexedExclusion 2 (2,12) := arrow.pull

end PolygonDissection.ExteriorPortWords.Search.GroupArrows844fe2ac3d40eede.From2P2L12ToP2L3
#print axioms PolygonDissection.ExteriorPortWords.Search.GroupArrows844fe2ac3d40eede.From2P2L12ToP2L3.transfer

namespace PolygonDissection.ExteriorPortWords.Search.GroupArrows844fe2ac3d40eede.From2P2L24ToP2L3
open Renamed
set_option maxRecDepth 100000
set_option maxHeartbeats 0

private def sourceRecord : Record :=
  ⟨2,24,⟨#[⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,2,-6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,1,3⟩,⟨true,3,12⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,2,0⟩],[⟨0,1,0,0,false⟩,⟨1,2,0,0,false⟩,⟨2,3,0,1,false⟩,⟨3,4,0,1,false⟩,⟨4,5,0,2,false⟩,⟨5,0,0,2,false⟩,⟨7,8,1,3,false⟩,⟨8,9,1,3,false⟩,⟨9,10,1,4,false⟩,⟨10,11,1,5,false⟩,⟨11,12,1,5,false⟩,⟨12,7,1,6,false⟩,⟨3,1,2,7,false⟩,⟨6,3,2,7,true⟩,⟨1,6,2,7,true⟩,⟨11,14,3,8,false⟩,⟨13,11,3,8,true⟩,⟨14,13,3,8,true⟩],4⟩,
   []⟩
private def data : Renamed.Data := ⟨#[0,1,2,3,4,5,6,7,8,9,10,11,12,13,14],⟨#[0,1,2,3,4,5,6,7,8,9,10,11,12,14,13,15,16,17],#[0,1,2,3,4,5,6,7,8,9,10,11,12,14,13,15,16,17],#[false,false,false,false,false,false,false,false,false,false,false,false,true,true,true,false,false,false]⟩,#[(0,false),(1,false),(2,false),(3,false),(4,false),(5,false),(6,false),(7,false),(8,false),(9,false),(10,false)],#[.half,.anchor,(.cut 1),(.cut 3),(.cut 5),(.cut 7),(.cut 9),(.cut 11),(.cut 13)]⟩
private def inverse : Sites := #[0,1,2,3,4,5,6,7,8,9,10,11,12,13,14]

def arrow : ExclusionArrow 2 :=
  Renamed.graphArrow (src:=(2,24)) (dst:=(2,3)) (m:=sourceRecord.model)
    (t:=GroupArrows844fe2ac3d40eede.destination.model) (d:=data) (w:=inverse)
    (Original2P2Catalog.hit (by decide +kernel)) GroupArrows844fe2ac3d40eede.lookup_dst (by decide +kernel) (by decide +kernel)
    (by decide +kernel) (by decide +kernel) (Renamed.localGeometry_of_leaves (by decide +kernel)) (Renamed.banRows_of_signatures (by decide +kernel))

theorem transfer : IndexedExclusion 2 (2,3) → IndexedExclusion 2 (2,24) := arrow.pull

end PolygonDissection.ExteriorPortWords.Search.GroupArrows844fe2ac3d40eede.From2P2L24ToP2L3
#print axioms PolygonDissection.ExteriorPortWords.Search.GroupArrows844fe2ac3d40eede.From2P2L24ToP2L3.transfer

namespace PolygonDissection.ExteriorPortWords.Search.GroupArrows844fe2ac3d40eede.From2P2L26ToP2L3
open Renamed
set_option maxRecDepth 100000
set_option maxHeartbeats 0

private def sourceRecord : Record :=
  ⟨2,26,⟨#[⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,2,-6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,1,3⟩,⟨true,3,12⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,2,0⟩],[⟨0,1,0,0,false⟩,⟨1,2,0,0,false⟩,⟨2,3,0,1,false⟩,⟨3,4,0,1,false⟩,⟨4,5,0,2,false⟩,⟨5,0,0,2,false⟩,⟨7,8,1,3,false⟩,⟨8,9,1,3,false⟩,⟨9,10,1,4,false⟩,⟨10,11,1,5,false⟩,⟨11,12,1,5,false⟩,⟨12,7,1,6,false⟩,⟨3,1,2,7,false⟩,⟨6,3,2,7,true⟩,⟨1,6,2,7,true⟩,⟨14,11,3,8,false⟩,⟨13,14,3,8,true⟩,⟨11,13,3,8,true⟩],4⟩,
   []⟩
private def data : Renamed.Data := ⟨#[0,1,2,3,4,5,6,7,8,9,10,11,12,13,14],⟨#[0,1,2,3,4,5,6,7,8,9,10,11,12,14,13,15,17,16],#[0,1,2,3,4,5,6,7,8,9,10,11,12,14,13,15,17,16],#[false,false,false,false,false,false,false,false,false,false,false,false,true,true,true,true,true,true]⟩,#[(0,false),(1,false),(2,false),(3,false),(4,false),(5,false),(6,false),(7,false),(8,false),(9,false),(10,false)],#[.half,.anchor,(.cut 1),(.cut 3),(.cut 5),(.cut 7),(.cut 9),(.cut 11),(.cut 13)]⟩
private def inverse : Sites := #[0,1,2,3,4,5,6,7,8,9,10,11,12,13,14]

def arrow : ExclusionArrow 2 :=
  Renamed.graphArrow (src:=(2,26)) (dst:=(2,3)) (m:=sourceRecord.model)
    (t:=GroupArrows844fe2ac3d40eede.destination.model) (d:=data) (w:=inverse)
    (Original2P2Catalog.hit (by decide +kernel)) GroupArrows844fe2ac3d40eede.lookup_dst (by decide +kernel) (by decide +kernel)
    (by decide +kernel) (by decide +kernel) (Renamed.localGeometry_of_leaves (by decide +kernel)) (Renamed.banRows_of_signatures (by decide +kernel))

theorem transfer : IndexedExclusion 2 (2,3) → IndexedExclusion 2 (2,26) := arrow.pull

end PolygonDissection.ExteriorPortWords.Search.GroupArrows844fe2ac3d40eede.From2P2L26ToP2L3
#print axioms PolygonDissection.ExteriorPortWords.Search.GroupArrows844fe2ac3d40eede.From2P2L26ToP2L3.transfer

namespace PolygonDissection.ExteriorPortWords.Search.GroupArrows844fe2ac3d40eede.From2P2L31ToP2L3
open Renamed
set_option maxRecDepth 100000
set_option maxHeartbeats 0

private def sourceRecord : Record :=
  ⟨2,31,⟨#[⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,2,-6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,1,3⟩,⟨true,3,12⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,2,0⟩],[⟨0,1,0,0,false⟩,⟨1,2,0,0,false⟩,⟨2,3,0,1,false⟩,⟨3,4,0,1,false⟩,⟨4,5,0,2,false⟩,⟨5,0,0,2,false⟩,⟨7,8,1,3,false⟩,⟨8,9,1,3,false⟩,⟨9,10,1,4,false⟩,⟨10,11,1,5,false⟩,⟨11,12,1,5,false⟩,⟨12,7,1,6,false⟩,⟨3,5,2,7,false⟩,⟨6,3,2,7,true⟩,⟨5,6,2,7,true⟩,⟨11,14,3,8,false⟩,⟨13,11,3,8,true⟩,⟨14,13,3,8,true⟩],4⟩,
   []⟩
private def data : Renamed.Data := ⟨#[0,5,4,3,2,1,6,7,8,9,10,11,12,13,14],⟨#[5,4,3,2,1,0,6,7,8,9,10,11,12,14,13,15,16,17],#[5,4,3,2,1,0,6,7,8,9,10,11,12,14,13,15,16,17],#[true,true,true,true,true,true,false,false,false,false,false,false,true,true,true,false,false,false]⟩,#[(2,false),(1,false),(0,false),(3,false),(4,false),(5,false),(6,false),(7,false),(8,false),(9,false),(10,false)],#[.half,.anchor,(.cut 1),(.cut 3),(.cut 5),(.cut 7),(.cut 9),(.cut 11),(.cut 13)]⟩
private def inverse : Sites := #[0,5,4,3,2,1,6,7,8,9,10,11,12,13,14]

def arrow : ExclusionArrow 2 :=
  Renamed.graphArrow (src:=(2,31)) (dst:=(2,3)) (m:=sourceRecord.model)
    (t:=GroupArrows844fe2ac3d40eede.destination.model) (d:=data) (w:=inverse)
    (Original2P2Catalog.hit (by decide +kernel)) GroupArrows844fe2ac3d40eede.lookup_dst (by decide +kernel) (by decide +kernel)
    (by decide +kernel) (by decide +kernel) (Renamed.localGeometry_of_leaves (by decide +kernel)) (Renamed.banRows_of_signatures (by decide +kernel))

theorem transfer : IndexedExclusion 2 (2,3) → IndexedExclusion 2 (2,31) := arrow.pull

end PolygonDissection.ExteriorPortWords.Search.GroupArrows844fe2ac3d40eede.From2P2L31ToP2L3
#print axioms PolygonDissection.ExteriorPortWords.Search.GroupArrows844fe2ac3d40eede.From2P2L31ToP2L3.transfer

namespace PolygonDissection.ExteriorPortWords.Search.GroupArrows844fe2ac3d40eede.From2P2L33ToP2L3
open Renamed
set_option maxRecDepth 100000
set_option maxHeartbeats 0

private def sourceRecord : Record :=
  ⟨2,33,⟨#[⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,2,-6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,1,3⟩,⟨true,3,12⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,2,0⟩],[⟨0,1,0,0,false⟩,⟨1,2,0,0,false⟩,⟨2,3,0,1,false⟩,⟨3,4,0,1,false⟩,⟨4,5,0,2,false⟩,⟨5,0,0,2,false⟩,⟨7,8,1,3,false⟩,⟨8,9,1,3,false⟩,⟨9,10,1,4,false⟩,⟨10,11,1,5,false⟩,⟨11,12,1,5,false⟩,⟨12,7,1,6,false⟩,⟨3,5,2,7,false⟩,⟨6,3,2,7,true⟩,⟨5,6,2,7,true⟩,⟨14,11,3,8,false⟩,⟨13,14,3,8,true⟩,⟨11,13,3,8,true⟩],4⟩,
   []⟩
private def data : Renamed.Data := ⟨#[0,5,4,3,2,1,6,7,8,9,10,11,12,13,14],⟨#[5,4,3,2,1,0,6,7,8,9,10,11,12,14,13,15,17,16],#[5,4,3,2,1,0,6,7,8,9,10,11,12,14,13,15,17,16],#[true,true,true,true,true,true,false,false,false,false,false,false,true,true,true,true,true,true]⟩,#[(2,false),(1,false),(0,false),(3,false),(4,false),(5,false),(6,false),(7,false),(8,false),(9,false),(10,false)],#[.half,.anchor,(.cut 1),(.cut 3),(.cut 5),(.cut 7),(.cut 9),(.cut 11),(.cut 13)]⟩
private def inverse : Sites := #[0,5,4,3,2,1,6,7,8,9,10,11,12,13,14]

def arrow : ExclusionArrow 2 :=
  Renamed.graphArrow (src:=(2,33)) (dst:=(2,3)) (m:=sourceRecord.model)
    (t:=GroupArrows844fe2ac3d40eede.destination.model) (d:=data) (w:=inverse)
    (Original2P2Catalog.hit (by decide +kernel)) GroupArrows844fe2ac3d40eede.lookup_dst (by decide +kernel) (by decide +kernel)
    (by decide +kernel) (by decide +kernel) (Renamed.localGeometry_of_leaves (by decide +kernel)) (Renamed.banRows_of_signatures (by decide +kernel))

theorem transfer : IndexedExclusion 2 (2,3) → IndexedExclusion 2 (2,33) := arrow.pull

end PolygonDissection.ExteriorPortWords.Search.GroupArrows844fe2ac3d40eede.From2P2L33ToP2L3
#print axioms PolygonDissection.ExteriorPortWords.Search.GroupArrows844fe2ac3d40eede.From2P2L33ToP2L3.transfer

namespace PolygonDissection.ExteriorPortWords.Search.GroupArrows844fe2ac3d40eede.From2P2L45ToP2L3
open Renamed
set_option maxRecDepth 100000
set_option maxHeartbeats 0

private def sourceRecord : Record :=
  ⟨2,45,⟨#[⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,2,-6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,1,3⟩,⟨true,3,12⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,2,0⟩],[⟨0,1,0,0,false⟩,⟨1,2,0,0,false⟩,⟨2,3,0,1,false⟩,⟨3,4,0,1,false⟩,⟨4,5,0,2,false⟩,⟨5,0,0,2,false⟩,⟨7,8,1,3,false⟩,⟨8,9,1,3,false⟩,⟨9,10,1,4,false⟩,⟨10,11,1,5,false⟩,⟨11,12,1,5,false⟩,⟨12,7,1,6,false⟩,⟨5,1,2,7,false⟩,⟨6,5,2,7,true⟩,⟨1,6,2,7,true⟩,⟨11,14,3,8,false⟩,⟨13,11,3,8,true⟩,⟨14,13,3,8,true⟩],4⟩,
   []⟩
private def data : Renamed.Data := ⟨#[2,3,4,5,0,1,6,7,8,9,10,11,12,13,14],⟨#[2,3,4,5,0,1,6,7,8,9,10,11,12,13,14,15,16,17],#[4,5,0,1,2,3,6,7,8,9,10,11,12,13,14,15,16,17],#[false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false]⟩,#[(1,false),(2,false),(0,false),(3,false),(4,false),(5,false),(6,false),(7,false),(8,false),(9,false),(10,false)],#[.half,.anchor,(.cut 1),(.cut 3),(.cut 5),(.cut 7),(.cut 9),(.cut 11),(.cut 13)]⟩
private def inverse : Sites := #[4,5,0,1,2,3,6,7,8,9,10,11,12,13,14]

def arrow : ExclusionArrow 2 :=
  Renamed.graphArrow (src:=(2,45)) (dst:=(2,3)) (m:=sourceRecord.model)
    (t:=GroupArrows844fe2ac3d40eede.destination.model) (d:=data) (w:=inverse)
    (Original2P2Catalog.hit (by decide +kernel)) GroupArrows844fe2ac3d40eede.lookup_dst (by decide +kernel) (by decide +kernel)
    (by decide +kernel) (by decide +kernel) (Renamed.localGeometry_of_leaves (by decide +kernel)) (Renamed.banRows_of_signatures (by decide +kernel))

theorem transfer : IndexedExclusion 2 (2,3) → IndexedExclusion 2 (2,45) := arrow.pull

end PolygonDissection.ExteriorPortWords.Search.GroupArrows844fe2ac3d40eede.From2P2L45ToP2L3
#print axioms PolygonDissection.ExteriorPortWords.Search.GroupArrows844fe2ac3d40eede.From2P2L45ToP2L3.transfer

namespace PolygonDissection.ExteriorPortWords.Search.GroupArrows844fe2ac3d40eede.From2P2L47ToP2L3
open Renamed
set_option maxRecDepth 100000
set_option maxHeartbeats 0

private def sourceRecord : Record :=
  ⟨2,47,⟨#[⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,2,-6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,1,3⟩,⟨true,3,12⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,2,0⟩],[⟨0,1,0,0,false⟩,⟨1,2,0,0,false⟩,⟨2,3,0,1,false⟩,⟨3,4,0,1,false⟩,⟨4,5,0,2,false⟩,⟨5,0,0,2,false⟩,⟨7,8,1,3,false⟩,⟨8,9,1,3,false⟩,⟨9,10,1,4,false⟩,⟨10,11,1,5,false⟩,⟨11,12,1,5,false⟩,⟨12,7,1,6,false⟩,⟨5,1,2,7,false⟩,⟨6,5,2,7,true⟩,⟨1,6,2,7,true⟩,⟨14,11,3,8,false⟩,⟨13,14,3,8,true⟩,⟨11,13,3,8,true⟩],4⟩,
   []⟩
private def data : Renamed.Data := ⟨#[2,3,4,5,0,1,6,7,8,9,10,11,12,13,14],⟨#[2,3,4,5,0,1,6,7,8,9,10,11,12,13,14,15,17,16],#[4,5,0,1,2,3,6,7,8,9,10,11,12,13,14,15,17,16],#[false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,true,true,true]⟩,#[(1,false),(2,false),(0,false),(3,false),(4,false),(5,false),(6,false),(7,false),(8,false),(9,false),(10,false)],#[.half,.anchor,(.cut 1),(.cut 3),(.cut 5),(.cut 7),(.cut 9),(.cut 11),(.cut 13)]⟩
private def inverse : Sites := #[4,5,0,1,2,3,6,7,8,9,10,11,12,13,14]

def arrow : ExclusionArrow 2 :=
  Renamed.graphArrow (src:=(2,47)) (dst:=(2,3)) (m:=sourceRecord.model)
    (t:=GroupArrows844fe2ac3d40eede.destination.model) (d:=data) (w:=inverse)
    (Original2P2Catalog.hit (by decide +kernel)) GroupArrows844fe2ac3d40eede.lookup_dst (by decide +kernel) (by decide +kernel)
    (by decide +kernel) (by decide +kernel) (Renamed.localGeometry_of_leaves (by decide +kernel)) (Renamed.banRows_of_signatures (by decide +kernel))

theorem transfer : IndexedExclusion 2 (2,3) → IndexedExclusion 2 (2,47) := arrow.pull

end PolygonDissection.ExteriorPortWords.Search.GroupArrows844fe2ac3d40eede.From2P2L47ToP2L3
#print axioms PolygonDissection.ExteriorPortWords.Search.GroupArrows844fe2ac3d40eede.From2P2L47ToP2L3.transfer

namespace PolygonDissection.ExteriorPortWords.Search.GroupArrows844fe2ac3d40eede.From2P2L52ToP2L3
open Renamed
set_option maxRecDepth 100000
set_option maxHeartbeats 0

private def sourceRecord : Record :=
  ⟨2,52,⟨#[⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,2,-6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,1,3⟩,⟨true,3,12⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,2,0⟩],[⟨0,1,0,0,false⟩,⟨1,2,0,0,false⟩,⟨2,3,0,1,false⟩,⟨3,4,0,1,false⟩,⟨4,5,0,2,false⟩,⟨5,0,0,2,false⟩,⟨7,8,1,3,false⟩,⟨8,9,1,3,false⟩,⟨9,10,1,4,false⟩,⟨10,11,1,5,false⟩,⟨11,12,1,5,false⟩,⟨12,7,1,6,false⟩,⟨5,3,2,7,false⟩,⟨6,5,2,7,true⟩,⟨3,6,2,7,true⟩,⟨11,14,3,8,false⟩,⟨13,11,3,8,true⟩,⟨14,13,3,8,true⟩],4⟩,
   []⟩
private def data : Renamed.Data := ⟨#[0,5,4,3,2,1,6,7,8,9,10,11,12,13,14],⟨#[5,4,3,2,1,0,6,7,8,9,10,11,12,13,14,15,16,17],#[5,4,3,2,1,0,6,7,8,9,10,11,12,13,14,15,16,17],#[true,true,true,true,true,true,false,false,false,false,false,false,false,false,false,false,false,false]⟩,#[(2,false),(1,false),(0,false),(3,false),(4,false),(5,false),(6,false),(7,false),(8,false),(9,false),(10,false)],#[.half,.anchor,(.cut 1),(.cut 3),(.cut 5),(.cut 7),(.cut 9),(.cut 11),(.cut 13)]⟩
private def inverse : Sites := #[0,5,4,3,2,1,6,7,8,9,10,11,12,13,14]

def arrow : ExclusionArrow 2 :=
  Renamed.graphArrow (src:=(2,52)) (dst:=(2,3)) (m:=sourceRecord.model)
    (t:=GroupArrows844fe2ac3d40eede.destination.model) (d:=data) (w:=inverse)
    (Original2P2Catalog.hit (by decide +kernel)) GroupArrows844fe2ac3d40eede.lookup_dst (by decide +kernel) (by decide +kernel)
    (by decide +kernel) (by decide +kernel) (Renamed.localGeometry_of_leaves (by decide +kernel)) (Renamed.banRows_of_signatures (by decide +kernel))

theorem transfer : IndexedExclusion 2 (2,3) → IndexedExclusion 2 (2,52) := arrow.pull

end PolygonDissection.ExteriorPortWords.Search.GroupArrows844fe2ac3d40eede.From2P2L52ToP2L3
#print axioms PolygonDissection.ExteriorPortWords.Search.GroupArrows844fe2ac3d40eede.From2P2L52ToP2L3.transfer

namespace PolygonDissection.ExteriorPortWords.Search.GroupArrows844fe2ac3d40eede.From2P2L54ToP2L3
open Renamed
set_option maxRecDepth 100000
set_option maxHeartbeats 0

private def sourceRecord : Record :=
  ⟨2,54,⟨#[⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,2,-6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,1,3⟩,⟨true,3,12⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,2,0⟩],[⟨0,1,0,0,false⟩,⟨1,2,0,0,false⟩,⟨2,3,0,1,false⟩,⟨3,4,0,1,false⟩,⟨4,5,0,2,false⟩,⟨5,0,0,2,false⟩,⟨7,8,1,3,false⟩,⟨8,9,1,3,false⟩,⟨9,10,1,4,false⟩,⟨10,11,1,5,false⟩,⟨11,12,1,5,false⟩,⟨12,7,1,6,false⟩,⟨5,3,2,7,false⟩,⟨6,5,2,7,true⟩,⟨3,6,2,7,true⟩,⟨14,11,3,8,false⟩,⟨13,14,3,8,true⟩,⟨11,13,3,8,true⟩],4⟩,
   []⟩
private def data : Renamed.Data := ⟨#[0,5,4,3,2,1,6,7,8,9,10,11,12,13,14],⟨#[5,4,3,2,1,0,6,7,8,9,10,11,12,13,14,15,17,16],#[5,4,3,2,1,0,6,7,8,9,10,11,12,13,14,15,17,16],#[true,true,true,true,true,true,false,false,false,false,false,false,false,false,false,true,true,true]⟩,#[(2,false),(1,false),(0,false),(3,false),(4,false),(5,false),(6,false),(7,false),(8,false),(9,false),(10,false)],#[.half,.anchor,(.cut 1),(.cut 3),(.cut 5),(.cut 7),(.cut 9),(.cut 11),(.cut 13)]⟩
private def inverse : Sites := #[0,5,4,3,2,1,6,7,8,9,10,11,12,13,14]

def arrow : ExclusionArrow 2 :=
  Renamed.graphArrow (src:=(2,54)) (dst:=(2,3)) (m:=sourceRecord.model)
    (t:=GroupArrows844fe2ac3d40eede.destination.model) (d:=data) (w:=inverse)
    (Original2P2Catalog.hit (by decide +kernel)) GroupArrows844fe2ac3d40eede.lookup_dst (by decide +kernel) (by decide +kernel)
    (by decide +kernel) (by decide +kernel) (Renamed.localGeometry_of_leaves (by decide +kernel)) (Renamed.banRows_of_signatures (by decide +kernel))

theorem transfer : IndexedExclusion 2 (2,3) → IndexedExclusion 2 (2,54) := arrow.pull

end PolygonDissection.ExteriorPortWords.Search.GroupArrows844fe2ac3d40eede.From2P2L54ToP2L3
#print axioms PolygonDissection.ExteriorPortWords.Search.GroupArrows844fe2ac3d40eede.From2P2L54ToP2L3.transfer
