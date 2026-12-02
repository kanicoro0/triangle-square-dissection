import PolygonDissection.ExteriorBanSignatures
import PolygonDissection.ExteriorIndexedArrow
import PolygonDissection.ExteriorLeafTransportCheck
import PolygonDissection.ExteriorOrbitParts.Original2P2Catalog
namespace PolygonDissection.ExteriorPortWords.Search.GroupArrows908e0d8623a9d01c
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def destination : Record :=
  ⟨2,14,⟨#[⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,2,-6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,1,3⟩,⟨true,3,12⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨false,2,0⟩],[⟨0,1,0,0,false⟩,⟨1,2,0,0,false⟩,⟨2,3,0,1,false⟩,⟨3,4,0,1,false⟩,⟨4,5,0,2,false⟩,⟨5,0,0,2,false⟩,⟨7,8,1,3,false⟩,⟨8,9,1,3,false⟩,⟨9,10,1,4,false⟩,⟨10,11,1,5,false⟩,⟨11,12,1,5,false⟩,⟨12,7,1,6,false⟩,⟨1,14,2,7,false⟩,⟨6,1,2,7,true⟩,⟨14,6,2,7,true⟩,⟨8,11,3,8,false⟩,⟨13,8,3,8,true⟩,⟨11,13,3,8,true⟩],4⟩,
   []⟩
theorem lookup_dst : lookup 2 2 14=some destination.model := Original2P2Catalog.hit (by decide +kernel)
end PolygonDissection.ExteriorPortWords.Search.GroupArrows908e0d8623a9d01c

namespace PolygonDissection.ExteriorPortWords.Search.GroupArrows908e0d8623a9d01c.From2P2L16ToP2L14
open Renamed
set_option maxRecDepth 100000
set_option maxHeartbeats 0

private def sourceRecord : Record :=
  ⟨2,16,⟨#[⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,2,-6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,1,3⟩,⟨true,3,12⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨false,2,0⟩],[⟨0,1,0,0,false⟩,⟨1,2,0,0,false⟩,⟨2,3,0,1,false⟩,⟨3,4,0,1,false⟩,⟨4,5,0,2,false⟩,⟨5,0,0,2,false⟩,⟨7,8,1,3,false⟩,⟨8,9,1,3,false⟩,⟨9,10,1,4,false⟩,⟨10,11,1,5,false⟩,⟨11,12,1,5,false⟩,⟨12,7,1,6,false⟩,⟨1,14,2,7,false⟩,⟨6,1,2,7,true⟩,⟨14,6,2,7,true⟩,⟨11,8,3,8,false⟩,⟨13,11,3,8,true⟩,⟨8,13,3,8,true⟩],4⟩,
   []⟩
private def data : Renamed.Data := ⟨#[0,1,2,3,4,5,6,7,8,9,10,11,12,13,14],⟨#[0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,17,16],#[0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,17,16],#[false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,true,true,true]⟩,#[(0,false),(1,false),(2,false),(3,false),(4,false),(5,false),(6,false),(7,false),(8,false),(9,false),(10,false)],#[.half,.anchor,(.cut 1),(.cut 3),(.cut 5),(.cut 7),(.cut 9),(.cut 11),(.cut 13)]⟩
private def inverse : Sites := #[0,1,2,3,4,5,6,7,8,9,10,11,12,13,14]

def arrow : ExclusionArrow 2 :=
  Renamed.graphArrow (src:=(2,16)) (dst:=(2,14)) (m:=sourceRecord.model)
    (t:=GroupArrows908e0d8623a9d01c.destination.model) (d:=data) (w:=inverse)
    (Original2P2Catalog.hit (by decide +kernel)) GroupArrows908e0d8623a9d01c.lookup_dst (by decide +kernel) (by decide +kernel)
    (by decide +kernel) (by decide +kernel) (Renamed.localGeometry_of_leaves (by decide +kernel)) (Renamed.banRows_of_signatures (by decide +kernel))

theorem transfer : IndexedExclusion 2 (2,14) → IndexedExclusion 2 (2,16) := arrow.pull

end PolygonDissection.ExteriorPortWords.Search.GroupArrows908e0d8623a9d01c.From2P2L16ToP2L14
#print axioms PolygonDissection.ExteriorPortWords.Search.GroupArrows908e0d8623a9d01c.From2P2L16ToP2L14.transfer

namespace PolygonDissection.ExteriorPortWords.Search.GroupArrows908e0d8623a9d01c.From2P2L35ToP2L14
open Renamed
set_option maxRecDepth 100000
set_option maxHeartbeats 0

private def sourceRecord : Record :=
  ⟨2,35,⟨#[⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,2,-6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,1,3⟩,⟨true,3,12⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨false,2,0⟩],[⟨0,1,0,0,false⟩,⟨1,2,0,0,false⟩,⟨2,3,0,1,false⟩,⟨3,4,0,1,false⟩,⟨4,5,0,2,false⟩,⟨5,0,0,2,false⟩,⟨7,8,1,3,false⟩,⟨8,9,1,3,false⟩,⟨9,10,1,4,false⟩,⟨10,11,1,5,false⟩,⟨11,12,1,5,false⟩,⟨12,7,1,6,false⟩,⟨3,14,2,7,false⟩,⟨6,3,2,7,true⟩,⟨14,6,2,7,true⟩,⟨8,11,3,8,false⟩,⟨13,8,3,8,true⟩,⟨11,13,3,8,true⟩],4⟩,
   []⟩
private def data : Renamed.Data := ⟨#[4,5,0,1,2,3,6,7,8,9,10,11,12,13,14],⟨#[4,5,0,1,2,3,6,7,8,9,10,11,12,13,14,15,16,17],#[2,3,4,5,0,1,6,7,8,9,10,11,12,13,14,15,16,17],#[false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false]⟩,#[(2,false),(0,false),(1,false),(3,false),(4,false),(5,false),(6,false),(7,false),(8,false),(9,false),(10,false)],#[.half,.anchor,(.cut 1),(.cut 3),(.cut 5),(.cut 7),(.cut 9),(.cut 11),(.cut 13)]⟩
private def inverse : Sites := #[2,3,4,5,0,1,6,7,8,9,10,11,12,13,14]

def arrow : ExclusionArrow 2 :=
  Renamed.graphArrow (src:=(2,35)) (dst:=(2,14)) (m:=sourceRecord.model)
    (t:=GroupArrows908e0d8623a9d01c.destination.model) (d:=data) (w:=inverse)
    (Original2P2Catalog.hit (by decide +kernel)) GroupArrows908e0d8623a9d01c.lookup_dst (by decide +kernel) (by decide +kernel)
    (by decide +kernel) (by decide +kernel) (Renamed.localGeometry_of_leaves (by decide +kernel)) (Renamed.banRows_of_signatures (by decide +kernel))

theorem transfer : IndexedExclusion 2 (2,14) → IndexedExclusion 2 (2,35) := arrow.pull

end PolygonDissection.ExteriorPortWords.Search.GroupArrows908e0d8623a9d01c.From2P2L35ToP2L14
#print axioms PolygonDissection.ExteriorPortWords.Search.GroupArrows908e0d8623a9d01c.From2P2L35ToP2L14.transfer

namespace PolygonDissection.ExteriorPortWords.Search.GroupArrows908e0d8623a9d01c.From2P2L37ToP2L14
open Renamed
set_option maxRecDepth 100000
set_option maxHeartbeats 0

private def sourceRecord : Record :=
  ⟨2,37,⟨#[⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,2,-6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,1,3⟩,⟨true,3,12⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨false,2,0⟩],[⟨0,1,0,0,false⟩,⟨1,2,0,0,false⟩,⟨2,3,0,1,false⟩,⟨3,4,0,1,false⟩,⟨4,5,0,2,false⟩,⟨5,0,0,2,false⟩,⟨7,8,1,3,false⟩,⟨8,9,1,3,false⟩,⟨9,10,1,4,false⟩,⟨10,11,1,5,false⟩,⟨11,12,1,5,false⟩,⟨12,7,1,6,false⟩,⟨3,14,2,7,false⟩,⟨6,3,2,7,true⟩,⟨14,6,2,7,true⟩,⟨11,8,3,8,false⟩,⟨13,11,3,8,true⟩,⟨8,13,3,8,true⟩],4⟩,
   []⟩
private def data : Renamed.Data := ⟨#[4,5,0,1,2,3,6,7,8,9,10,11,12,13,14],⟨#[4,5,0,1,2,3,6,7,8,9,10,11,12,13,14,15,17,16],#[2,3,4,5,0,1,6,7,8,9,10,11,12,13,14,15,17,16],#[false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,true,true,true]⟩,#[(2,false),(0,false),(1,false),(3,false),(4,false),(5,false),(6,false),(7,false),(8,false),(9,false),(10,false)],#[.half,.anchor,(.cut 1),(.cut 3),(.cut 5),(.cut 7),(.cut 9),(.cut 11),(.cut 13)]⟩
private def inverse : Sites := #[2,3,4,5,0,1,6,7,8,9,10,11,12,13,14]

def arrow : ExclusionArrow 2 :=
  Renamed.graphArrow (src:=(2,37)) (dst:=(2,14)) (m:=sourceRecord.model)
    (t:=GroupArrows908e0d8623a9d01c.destination.model) (d:=data) (w:=inverse)
    (Original2P2Catalog.hit (by decide +kernel)) GroupArrows908e0d8623a9d01c.lookup_dst (by decide +kernel) (by decide +kernel)
    (by decide +kernel) (by decide +kernel) (Renamed.localGeometry_of_leaves (by decide +kernel)) (Renamed.banRows_of_signatures (by decide +kernel))

theorem transfer : IndexedExclusion 2 (2,14) → IndexedExclusion 2 (2,37) := arrow.pull

end PolygonDissection.ExteriorPortWords.Search.GroupArrows908e0d8623a9d01c.From2P2L37ToP2L14
#print axioms PolygonDissection.ExteriorPortWords.Search.GroupArrows908e0d8623a9d01c.From2P2L37ToP2L14.transfer

namespace PolygonDissection.ExteriorPortWords.Search.GroupArrows908e0d8623a9d01c.From2P2L56ToP2L14
open Renamed
set_option maxRecDepth 100000
set_option maxHeartbeats 0

private def sourceRecord : Record :=
  ⟨2,56,⟨#[⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,2,-6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,1,3⟩,⟨true,3,12⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨false,2,0⟩],[⟨0,1,0,0,false⟩,⟨1,2,0,0,false⟩,⟨2,3,0,1,false⟩,⟨3,4,0,1,false⟩,⟨4,5,0,2,false⟩,⟨5,0,0,2,false⟩,⟨7,8,1,3,false⟩,⟨8,9,1,3,false⟩,⟨9,10,1,4,false⟩,⟨10,11,1,5,false⟩,⟨11,12,1,5,false⟩,⟨12,7,1,6,false⟩,⟨5,14,2,7,false⟩,⟨6,5,2,7,true⟩,⟨14,6,2,7,true⟩,⟨8,11,3,8,false⟩,⟨13,8,3,8,true⟩,⟨11,13,3,8,true⟩],4⟩,
   []⟩
private def data : Renamed.Data := ⟨#[0,5,4,3,2,1,6,7,8,9,10,11,12,13,14],⟨#[5,4,3,2,1,0,6,7,8,9,10,11,12,13,14,15,16,17],#[5,4,3,2,1,0,6,7,8,9,10,11,12,13,14,15,16,17],#[true,true,true,true,true,true,false,false,false,false,false,false,false,false,false,false,false,false]⟩,#[(2,false),(1,false),(0,false),(3,false),(4,false),(5,false),(6,false),(7,false),(8,false),(9,false),(10,false)],#[.half,.anchor,(.cut 1),(.cut 3),(.cut 5),(.cut 7),(.cut 9),(.cut 11),(.cut 13)]⟩
private def inverse : Sites := #[0,5,4,3,2,1,6,7,8,9,10,11,12,13,14]

def arrow : ExclusionArrow 2 :=
  Renamed.graphArrow (src:=(2,56)) (dst:=(2,14)) (m:=sourceRecord.model)
    (t:=GroupArrows908e0d8623a9d01c.destination.model) (d:=data) (w:=inverse)
    (Original2P2Catalog.hit (by decide +kernel)) GroupArrows908e0d8623a9d01c.lookup_dst (by decide +kernel) (by decide +kernel)
    (by decide +kernel) (by decide +kernel) (Renamed.localGeometry_of_leaves (by decide +kernel)) (Renamed.banRows_of_signatures (by decide +kernel))

theorem transfer : IndexedExclusion 2 (2,14) → IndexedExclusion 2 (2,56) := arrow.pull

end PolygonDissection.ExteriorPortWords.Search.GroupArrows908e0d8623a9d01c.From2P2L56ToP2L14
#print axioms PolygonDissection.ExteriorPortWords.Search.GroupArrows908e0d8623a9d01c.From2P2L56ToP2L14.transfer

namespace PolygonDissection.ExteriorPortWords.Search.GroupArrows908e0d8623a9d01c.From2P2L58ToP2L14
open Renamed
set_option maxRecDepth 100000
set_option maxHeartbeats 0

private def sourceRecord : Record :=
  ⟨2,58,⟨#[⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,2,-6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,1,3⟩,⟨true,3,12⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨false,2,0⟩],[⟨0,1,0,0,false⟩,⟨1,2,0,0,false⟩,⟨2,3,0,1,false⟩,⟨3,4,0,1,false⟩,⟨4,5,0,2,false⟩,⟨5,0,0,2,false⟩,⟨7,8,1,3,false⟩,⟨8,9,1,3,false⟩,⟨9,10,1,4,false⟩,⟨10,11,1,5,false⟩,⟨11,12,1,5,false⟩,⟨12,7,1,6,false⟩,⟨5,14,2,7,false⟩,⟨6,5,2,7,true⟩,⟨14,6,2,7,true⟩,⟨11,8,3,8,false⟩,⟨13,11,3,8,true⟩,⟨8,13,3,8,true⟩],4⟩,
   []⟩
private def data : Renamed.Data := ⟨#[0,5,4,3,2,1,6,7,8,9,10,11,12,13,14],⟨#[5,4,3,2,1,0,6,7,8,9,10,11,12,13,14,15,17,16],#[5,4,3,2,1,0,6,7,8,9,10,11,12,13,14,15,17,16],#[true,true,true,true,true,true,false,false,false,false,false,false,false,false,false,true,true,true]⟩,#[(2,false),(1,false),(0,false),(3,false),(4,false),(5,false),(6,false),(7,false),(8,false),(9,false),(10,false)],#[.half,.anchor,(.cut 1),(.cut 3),(.cut 5),(.cut 7),(.cut 9),(.cut 11),(.cut 13)]⟩
private def inverse : Sites := #[0,5,4,3,2,1,6,7,8,9,10,11,12,13,14]

def arrow : ExclusionArrow 2 :=
  Renamed.graphArrow (src:=(2,58)) (dst:=(2,14)) (m:=sourceRecord.model)
    (t:=GroupArrows908e0d8623a9d01c.destination.model) (d:=data) (w:=inverse)
    (Original2P2Catalog.hit (by decide +kernel)) GroupArrows908e0d8623a9d01c.lookup_dst (by decide +kernel) (by decide +kernel)
    (by decide +kernel) (by decide +kernel) (Renamed.localGeometry_of_leaves (by decide +kernel)) (Renamed.banRows_of_signatures (by decide +kernel))

theorem transfer : IndexedExclusion 2 (2,14) → IndexedExclusion 2 (2,58) := arrow.pull

end PolygonDissection.ExteriorPortWords.Search.GroupArrows908e0d8623a9d01c.From2P2L58ToP2L14
#print axioms PolygonDissection.ExteriorPortWords.Search.GroupArrows908e0d8623a9d01c.From2P2L58ToP2L14.transfer

namespace PolygonDissection.ExteriorPortWords.Search.GroupArrows908e0d8623a9d01c.From2P2L63ToP2L14
open Renamed
set_option maxRecDepth 100000
set_option maxHeartbeats 0

private def sourceRecord : Record :=
  ⟨2,63,⟨#[⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,2,-6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,1,3⟩,⟨true,3,12⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨false,2,0⟩],[⟨0,1,0,0,false⟩,⟨1,2,0,0,false⟩,⟨2,3,0,1,false⟩,⟨3,4,0,1,false⟩,⟨4,5,0,2,false⟩,⟨5,0,0,2,false⟩,⟨7,8,1,3,false⟩,⟨8,9,1,3,false⟩,⟨9,10,1,4,false⟩,⟨10,11,1,5,false⟩,⟨11,12,1,5,false⟩,⟨12,7,1,6,false⟩,⟨14,1,2,7,false⟩,⟨6,14,2,7,true⟩,⟨1,6,2,7,true⟩,⟨8,11,3,8,false⟩,⟨13,8,3,8,true⟩,⟨11,13,3,8,true⟩],4⟩,
   []⟩
private def data : Renamed.Data := ⟨#[0,1,2,3,4,5,6,7,8,9,10,11,12,13,14],⟨#[0,1,2,3,4,5,6,7,8,9,10,11,12,14,13,15,16,17],#[0,1,2,3,4,5,6,7,8,9,10,11,12,14,13,15,16,17],#[false,false,false,false,false,false,false,false,false,false,false,false,true,true,true,false,false,false]⟩,#[(0,false),(1,false),(2,false),(3,false),(4,false),(5,false),(6,false),(7,false),(8,false),(9,false),(10,false)],#[.half,.anchor,(.cut 1),(.cut 3),(.cut 5),(.cut 7),(.cut 9),(.cut 11),(.cut 13)]⟩
private def inverse : Sites := #[0,1,2,3,4,5,6,7,8,9,10,11,12,13,14]

def arrow : ExclusionArrow 2 :=
  Renamed.graphArrow (src:=(2,63)) (dst:=(2,14)) (m:=sourceRecord.model)
    (t:=GroupArrows908e0d8623a9d01c.destination.model) (d:=data) (w:=inverse)
    (Original2P2Catalog.hit (by decide +kernel)) GroupArrows908e0d8623a9d01c.lookup_dst (by decide +kernel) (by decide +kernel)
    (by decide +kernel) (by decide +kernel) (Renamed.localGeometry_of_leaves (by decide +kernel)) (Renamed.banRows_of_signatures (by decide +kernel))

theorem transfer : IndexedExclusion 2 (2,14) → IndexedExclusion 2 (2,63) := arrow.pull

end PolygonDissection.ExteriorPortWords.Search.GroupArrows908e0d8623a9d01c.From2P2L63ToP2L14
#print axioms PolygonDissection.ExteriorPortWords.Search.GroupArrows908e0d8623a9d01c.From2P2L63ToP2L14.transfer

namespace PolygonDissection.ExteriorPortWords.Search.GroupArrows908e0d8623a9d01c.From2P2L65ToP2L14
open Renamed
set_option maxRecDepth 100000
set_option maxHeartbeats 0

private def sourceRecord : Record :=
  ⟨2,65,⟨#[⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,2,-6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,1,3⟩,⟨true,3,12⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨false,2,0⟩],[⟨0,1,0,0,false⟩,⟨1,2,0,0,false⟩,⟨2,3,0,1,false⟩,⟨3,4,0,1,false⟩,⟨4,5,0,2,false⟩,⟨5,0,0,2,false⟩,⟨7,8,1,3,false⟩,⟨8,9,1,3,false⟩,⟨9,10,1,4,false⟩,⟨10,11,1,5,false⟩,⟨11,12,1,5,false⟩,⟨12,7,1,6,false⟩,⟨14,1,2,7,false⟩,⟨6,14,2,7,true⟩,⟨1,6,2,7,true⟩,⟨11,8,3,8,false⟩,⟨13,11,3,8,true⟩,⟨8,13,3,8,true⟩],4⟩,
   []⟩
private def data : Renamed.Data := ⟨#[0,1,2,3,4,5,6,7,8,9,10,11,12,13,14],⟨#[0,1,2,3,4,5,6,7,8,9,10,11,12,14,13,15,17,16],#[0,1,2,3,4,5,6,7,8,9,10,11,12,14,13,15,17,16],#[false,false,false,false,false,false,false,false,false,false,false,false,true,true,true,true,true,true]⟩,#[(0,false),(1,false),(2,false),(3,false),(4,false),(5,false),(6,false),(7,false),(8,false),(9,false),(10,false)],#[.half,.anchor,(.cut 1),(.cut 3),(.cut 5),(.cut 7),(.cut 9),(.cut 11),(.cut 13)]⟩
private def inverse : Sites := #[0,1,2,3,4,5,6,7,8,9,10,11,12,13,14]

def arrow : ExclusionArrow 2 :=
  Renamed.graphArrow (src:=(2,65)) (dst:=(2,14)) (m:=sourceRecord.model)
    (t:=GroupArrows908e0d8623a9d01c.destination.model) (d:=data) (w:=inverse)
    (Original2P2Catalog.hit (by decide +kernel)) GroupArrows908e0d8623a9d01c.lookup_dst (by decide +kernel) (by decide +kernel)
    (by decide +kernel) (by decide +kernel) (Renamed.localGeometry_of_leaves (by decide +kernel)) (Renamed.banRows_of_signatures (by decide +kernel))

theorem transfer : IndexedExclusion 2 (2,14) → IndexedExclusion 2 (2,65) := arrow.pull

end PolygonDissection.ExteriorPortWords.Search.GroupArrows908e0d8623a9d01c.From2P2L65ToP2L14
#print axioms PolygonDissection.ExteriorPortWords.Search.GroupArrows908e0d8623a9d01c.From2P2L65ToP2L14.transfer

namespace PolygonDissection.ExteriorPortWords.Search.GroupArrows908e0d8623a9d01c.From2P2L70ToP2L14
open Renamed
set_option maxRecDepth 100000
set_option maxHeartbeats 0

private def sourceRecord : Record :=
  ⟨2,70,⟨#[⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,2,-6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,1,3⟩,⟨true,3,12⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨false,2,0⟩],[⟨0,1,0,0,false⟩,⟨1,2,0,0,false⟩,⟨2,3,0,1,false⟩,⟨3,4,0,1,false⟩,⟨4,5,0,2,false⟩,⟨5,0,0,2,false⟩,⟨7,8,1,3,false⟩,⟨8,9,1,3,false⟩,⟨9,10,1,4,false⟩,⟨10,11,1,5,false⟩,⟨11,12,1,5,false⟩,⟨12,7,1,6,false⟩,⟨14,3,2,7,false⟩,⟨6,14,2,7,true⟩,⟨3,6,2,7,true⟩,⟨8,11,3,8,false⟩,⟨13,8,3,8,true⟩,⟨11,13,3,8,true⟩],4⟩,
   []⟩
private def data : Renamed.Data := ⟨#[4,5,0,1,2,3,6,7,8,9,10,11,12,13,14],⟨#[4,5,0,1,2,3,6,7,8,9,10,11,12,14,13,15,16,17],#[2,3,4,5,0,1,6,7,8,9,10,11,12,14,13,15,16,17],#[false,false,false,false,false,false,false,false,false,false,false,false,true,true,true,false,false,false]⟩,#[(2,false),(0,false),(1,false),(3,false),(4,false),(5,false),(6,false),(7,false),(8,false),(9,false),(10,false)],#[.half,.anchor,(.cut 1),(.cut 3),(.cut 5),(.cut 7),(.cut 9),(.cut 11),(.cut 13)]⟩
private def inverse : Sites := #[2,3,4,5,0,1,6,7,8,9,10,11,12,13,14]

def arrow : ExclusionArrow 2 :=
  Renamed.graphArrow (src:=(2,70)) (dst:=(2,14)) (m:=sourceRecord.model)
    (t:=GroupArrows908e0d8623a9d01c.destination.model) (d:=data) (w:=inverse)
    (Original2P2Catalog.hit (by decide +kernel)) GroupArrows908e0d8623a9d01c.lookup_dst (by decide +kernel) (by decide +kernel)
    (by decide +kernel) (by decide +kernel) (Renamed.localGeometry_of_leaves (by decide +kernel)) (Renamed.banRows_of_signatures (by decide +kernel))

theorem transfer : IndexedExclusion 2 (2,14) → IndexedExclusion 2 (2,70) := arrow.pull

end PolygonDissection.ExteriorPortWords.Search.GroupArrows908e0d8623a9d01c.From2P2L70ToP2L14
#print axioms PolygonDissection.ExteriorPortWords.Search.GroupArrows908e0d8623a9d01c.From2P2L70ToP2L14.transfer

namespace PolygonDissection.ExteriorPortWords.Search.GroupArrows908e0d8623a9d01c.From2P2L72ToP2L14
open Renamed
set_option maxRecDepth 100000
set_option maxHeartbeats 0

private def sourceRecord : Record :=
  ⟨2,72,⟨#[⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,2,-6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,1,3⟩,⟨true,3,12⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨false,2,0⟩],[⟨0,1,0,0,false⟩,⟨1,2,0,0,false⟩,⟨2,3,0,1,false⟩,⟨3,4,0,1,false⟩,⟨4,5,0,2,false⟩,⟨5,0,0,2,false⟩,⟨7,8,1,3,false⟩,⟨8,9,1,3,false⟩,⟨9,10,1,4,false⟩,⟨10,11,1,5,false⟩,⟨11,12,1,5,false⟩,⟨12,7,1,6,false⟩,⟨14,3,2,7,false⟩,⟨6,14,2,7,true⟩,⟨3,6,2,7,true⟩,⟨11,8,3,8,false⟩,⟨13,11,3,8,true⟩,⟨8,13,3,8,true⟩],4⟩,
   []⟩
private def data : Renamed.Data := ⟨#[4,5,0,1,2,3,6,7,8,9,10,11,12,13,14],⟨#[4,5,0,1,2,3,6,7,8,9,10,11,12,14,13,15,17,16],#[2,3,4,5,0,1,6,7,8,9,10,11,12,14,13,15,17,16],#[false,false,false,false,false,false,false,false,false,false,false,false,true,true,true,true,true,true]⟩,#[(2,false),(0,false),(1,false),(3,false),(4,false),(5,false),(6,false),(7,false),(8,false),(9,false),(10,false)],#[.half,.anchor,(.cut 1),(.cut 3),(.cut 5),(.cut 7),(.cut 9),(.cut 11),(.cut 13)]⟩
private def inverse : Sites := #[2,3,4,5,0,1,6,7,8,9,10,11,12,13,14]

def arrow : ExclusionArrow 2 :=
  Renamed.graphArrow (src:=(2,72)) (dst:=(2,14)) (m:=sourceRecord.model)
    (t:=GroupArrows908e0d8623a9d01c.destination.model) (d:=data) (w:=inverse)
    (Original2P2Catalog.hit (by decide +kernel)) GroupArrows908e0d8623a9d01c.lookup_dst (by decide +kernel) (by decide +kernel)
    (by decide +kernel) (by decide +kernel) (Renamed.localGeometry_of_leaves (by decide +kernel)) (Renamed.banRows_of_signatures (by decide +kernel))

theorem transfer : IndexedExclusion 2 (2,14) → IndexedExclusion 2 (2,72) := arrow.pull

end PolygonDissection.ExteriorPortWords.Search.GroupArrows908e0d8623a9d01c.From2P2L72ToP2L14
#print axioms PolygonDissection.ExteriorPortWords.Search.GroupArrows908e0d8623a9d01c.From2P2L72ToP2L14.transfer

namespace PolygonDissection.ExteriorPortWords.Search.GroupArrows908e0d8623a9d01c.From2P2L77ToP2L14
open Renamed
set_option maxRecDepth 100000
set_option maxHeartbeats 0

private def sourceRecord : Record :=
  ⟨2,77,⟨#[⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,2,-6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,1,3⟩,⟨true,3,12⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨false,2,0⟩],[⟨0,1,0,0,false⟩,⟨1,2,0,0,false⟩,⟨2,3,0,1,false⟩,⟨3,4,0,1,false⟩,⟨4,5,0,2,false⟩,⟨5,0,0,2,false⟩,⟨7,8,1,3,false⟩,⟨8,9,1,3,false⟩,⟨9,10,1,4,false⟩,⟨10,11,1,5,false⟩,⟨11,12,1,5,false⟩,⟨12,7,1,6,false⟩,⟨14,5,2,7,false⟩,⟨6,14,2,7,true⟩,⟨5,6,2,7,true⟩,⟨8,11,3,8,false⟩,⟨13,8,3,8,true⟩,⟨11,13,3,8,true⟩],4⟩,
   []⟩
private def data : Renamed.Data := ⟨#[0,5,4,3,2,1,6,7,8,9,10,11,12,13,14],⟨#[5,4,3,2,1,0,6,7,8,9,10,11,12,14,13,15,16,17],#[5,4,3,2,1,0,6,7,8,9,10,11,12,14,13,15,16,17],#[true,true,true,true,true,true,false,false,false,false,false,false,true,true,true,false,false,false]⟩,#[(2,false),(1,false),(0,false),(3,false),(4,false),(5,false),(6,false),(7,false),(8,false),(9,false),(10,false)],#[.half,.anchor,(.cut 1),(.cut 3),(.cut 5),(.cut 7),(.cut 9),(.cut 11),(.cut 13)]⟩
private def inverse : Sites := #[0,5,4,3,2,1,6,7,8,9,10,11,12,13,14]

def arrow : ExclusionArrow 2 :=
  Renamed.graphArrow (src:=(2,77)) (dst:=(2,14)) (m:=sourceRecord.model)
    (t:=GroupArrows908e0d8623a9d01c.destination.model) (d:=data) (w:=inverse)
    (Original2P2Catalog.hit (by decide +kernel)) GroupArrows908e0d8623a9d01c.lookup_dst (by decide +kernel) (by decide +kernel)
    (by decide +kernel) (by decide +kernel) (Renamed.localGeometry_of_leaves (by decide +kernel)) (Renamed.banRows_of_signatures (by decide +kernel))

theorem transfer : IndexedExclusion 2 (2,14) → IndexedExclusion 2 (2,77) := arrow.pull

end PolygonDissection.ExteriorPortWords.Search.GroupArrows908e0d8623a9d01c.From2P2L77ToP2L14
#print axioms PolygonDissection.ExteriorPortWords.Search.GroupArrows908e0d8623a9d01c.From2P2L77ToP2L14.transfer

namespace PolygonDissection.ExteriorPortWords.Search.GroupArrows908e0d8623a9d01c.From2P2L79ToP2L14
open Renamed
set_option maxRecDepth 100000
set_option maxHeartbeats 0

private def sourceRecord : Record :=
  ⟨2,79,⟨#[⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,2,-6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,1,3⟩,⟨true,3,12⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨false,2,0⟩],[⟨0,1,0,0,false⟩,⟨1,2,0,0,false⟩,⟨2,3,0,1,false⟩,⟨3,4,0,1,false⟩,⟨4,5,0,2,false⟩,⟨5,0,0,2,false⟩,⟨7,8,1,3,false⟩,⟨8,9,1,3,false⟩,⟨9,10,1,4,false⟩,⟨10,11,1,5,false⟩,⟨11,12,1,5,false⟩,⟨12,7,1,6,false⟩,⟨14,5,2,7,false⟩,⟨6,14,2,7,true⟩,⟨5,6,2,7,true⟩,⟨11,8,3,8,false⟩,⟨13,11,3,8,true⟩,⟨8,13,3,8,true⟩],4⟩,
   []⟩
private def data : Renamed.Data := ⟨#[0,5,4,3,2,1,6,7,8,9,10,11,12,13,14],⟨#[5,4,3,2,1,0,6,7,8,9,10,11,12,14,13,15,17,16],#[5,4,3,2,1,0,6,7,8,9,10,11,12,14,13,15,17,16],#[true,true,true,true,true,true,false,false,false,false,false,false,true,true,true,true,true,true]⟩,#[(2,false),(1,false),(0,false),(3,false),(4,false),(5,false),(6,false),(7,false),(8,false),(9,false),(10,false)],#[.half,.anchor,(.cut 1),(.cut 3),(.cut 5),(.cut 7),(.cut 9),(.cut 11),(.cut 13)]⟩
private def inverse : Sites := #[0,5,4,3,2,1,6,7,8,9,10,11,12,13,14]

def arrow : ExclusionArrow 2 :=
  Renamed.graphArrow (src:=(2,79)) (dst:=(2,14)) (m:=sourceRecord.model)
    (t:=GroupArrows908e0d8623a9d01c.destination.model) (d:=data) (w:=inverse)
    (Original2P2Catalog.hit (by decide +kernel)) GroupArrows908e0d8623a9d01c.lookup_dst (by decide +kernel) (by decide +kernel)
    (by decide +kernel) (by decide +kernel) (Renamed.localGeometry_of_leaves (by decide +kernel)) (Renamed.banRows_of_signatures (by decide +kernel))

theorem transfer : IndexedExclusion 2 (2,14) → IndexedExclusion 2 (2,79) := arrow.pull

end PolygonDissection.ExteriorPortWords.Search.GroupArrows908e0d8623a9d01c.From2P2L79ToP2L14
#print axioms PolygonDissection.ExteriorPortWords.Search.GroupArrows908e0d8623a9d01c.From2P2L79ToP2L14.transfer
