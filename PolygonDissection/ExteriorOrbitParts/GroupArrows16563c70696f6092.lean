import PolygonDissection.ExteriorBanSignatures
import PolygonDissection.ExteriorIndexedArrow
import PolygonDissection.ExteriorLeafTransportCheck
import PolygonDissection.ExteriorOrbitParts.Original2P1Catalog
namespace PolygonDissection.ExteriorPortWords.Search.GroupArrows16563c70696f6092
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def destination : Record :=
  ⟨1,28,⟨#[⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,2,-6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,3,6⟩,⟨false,2,0⟩,⟨true,2,0⟩],[⟨0,1,0,0,false⟩,⟨1,2,0,0,false⟩,⟨2,3,0,1,false⟩,⟨3,4,0,1,false⟩,⟨4,5,0,2,false⟩,⟨5,0,0,2,false⟩,⟨7,8,1,3,false⟩,⟨8,9,1,3,false⟩,⟨9,10,1,4,false⟩,⟨10,11,1,5,false⟩,⟨11,12,1,5,false⟩,⟨12,7,1,6,false⟩,⟨1,15,2,7,false⟩,⟨6,1,2,7,true⟩,⟨15,6,2,7,true⟩,⟨8,16,3,8,false⟩,⟨13,8,3,8,true⟩,⟨16,13,3,8,true⟩],4⟩,
   []⟩
theorem lookup_dst : lookup 2 1 28=some destination.model := Original2P1Catalog.hit (by decide +kernel)
end PolygonDissection.ExteriorPortWords.Search.GroupArrows16563c70696f6092

namespace PolygonDissection.ExteriorPortWords.Search.GroupArrows16563c70696f6092.From2P1L31ToP1L28
open Renamed
set_option maxRecDepth 100000
set_option maxHeartbeats 0

private def sourceRecord : Record :=
  ⟨1,31,⟨#[⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,2,-6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,3,6⟩,⟨false,2,0⟩,⟨true,2,0⟩],[⟨0,1,0,0,false⟩,⟨1,2,0,0,false⟩,⟨2,3,0,1,false⟩,⟨3,4,0,1,false⟩,⟨4,5,0,2,false⟩,⟨5,0,0,2,false⟩,⟨7,8,1,3,false⟩,⟨8,9,1,3,false⟩,⟨9,10,1,4,false⟩,⟨10,11,1,5,false⟩,⟨11,12,1,5,false⟩,⟨12,7,1,6,false⟩,⟨1,15,2,7,false⟩,⟨6,1,2,7,true⟩,⟨15,6,2,7,true⟩,⟨11,16,3,8,false⟩,⟨13,11,3,8,true⟩,⟨16,13,3,8,true⟩],4⟩,
   []⟩
private def data : Renamed.Data := ⟨#[0,1,2,3,4,5,6,10,11,12,7,8,9,13,14,15,16],⟨#[0,1,2,3,4,5,9,10,11,6,7,8,12,13,14,15,16,17],#[0,1,2,3,4,5,9,10,11,6,7,8,12,13,14,15,16,17],#[false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false]⟩,#[(0,false),(1,false),(2,false),(5,false),(6,false),(3,false),(4,false),(7,false),(8,false),(9,false),(10,false)],#[.half,.anchor,(.cut 1),(.cut 3),(.cut 5),(.cut 7),(.cut 9),(.cut 11),(.cut 13)]⟩
private def inverse : Sites := #[0,1,2,3,4,5,6,10,11,12,7,8,9,13,14,15,16]

def arrow : ExclusionArrow 2 :=
  Renamed.graphArrow (src:=(1,31)) (dst:=(1,28)) (m:=sourceRecord.model)
    (t:=GroupArrows16563c70696f6092.destination.model) (d:=data) (w:=inverse)
    (Original2P1Catalog.hit (by decide +kernel)) GroupArrows16563c70696f6092.lookup_dst (by decide +kernel) (by decide +kernel)
    (by decide +kernel) (by decide +kernel) (Renamed.localGeometry_of_leaves (by decide +kernel)) (Renamed.banRows_of_signatures (by decide +kernel))

theorem transfer : IndexedExclusion 2 (1,28) → IndexedExclusion 2 (1,31) := arrow.pull

end PolygonDissection.ExteriorPortWords.Search.GroupArrows16563c70696f6092.From2P1L31ToP1L28
#print axioms PolygonDissection.ExteriorPortWords.Search.GroupArrows16563c70696f6092.From2P1L31ToP1L28.transfer

namespace PolygonDissection.ExteriorPortWords.Search.GroupArrows16563c70696f6092.From2P1L35ToP1L28
open Renamed
set_option maxRecDepth 100000
set_option maxHeartbeats 0

private def sourceRecord : Record :=
  ⟨1,35,⟨#[⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,2,-6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,3,6⟩,⟨false,2,0⟩,⟨true,2,0⟩],[⟨0,1,0,0,false⟩,⟨1,2,0,0,false⟩,⟨2,3,0,1,false⟩,⟨3,4,0,1,false⟩,⟨4,5,0,2,false⟩,⟨5,0,0,2,false⟩,⟨7,8,1,3,false⟩,⟨8,9,1,3,false⟩,⟨9,10,1,4,false⟩,⟨10,11,1,5,false⟩,⟨11,12,1,5,false⟩,⟨12,7,1,6,false⟩,⟨1,15,2,7,false⟩,⟨6,1,2,7,true⟩,⟨15,6,2,7,true⟩,⟨16,8,3,8,false⟩,⟨13,16,3,8,true⟩,⟨8,13,3,8,true⟩],4⟩,
   []⟩
private def data : Renamed.Data := ⟨#[0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16],⟨#[0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,17,16],#[0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,17,16],#[false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,true,true,true]⟩,#[(0,false),(1,false),(2,false),(3,false),(4,false),(5,false),(6,false),(7,false),(8,false),(9,false),(10,false)],#[.half,.anchor,(.cut 1),(.cut 3),(.cut 5),(.cut 7),(.cut 9),(.cut 11),(.cut 13)]⟩
private def inverse : Sites := #[0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16]

def arrow : ExclusionArrow 2 :=
  Renamed.graphArrow (src:=(1,35)) (dst:=(1,28)) (m:=sourceRecord.model)
    (t:=GroupArrows16563c70696f6092.destination.model) (d:=data) (w:=inverse)
    (Original2P1Catalog.hit (by decide +kernel)) GroupArrows16563c70696f6092.lookup_dst (by decide +kernel) (by decide +kernel)
    (by decide +kernel) (by decide +kernel) (Renamed.localGeometry_of_leaves (by decide +kernel)) (Renamed.banRows_of_signatures (by decide +kernel))

theorem transfer : IndexedExclusion 2 (1,28) → IndexedExclusion 2 (1,35) := arrow.pull

end PolygonDissection.ExteriorPortWords.Search.GroupArrows16563c70696f6092.From2P1L35ToP1L28
#print axioms PolygonDissection.ExteriorPortWords.Search.GroupArrows16563c70696f6092.From2P1L35ToP1L28.transfer

namespace PolygonDissection.ExteriorPortWords.Search.GroupArrows16563c70696f6092.From2P1L36ToP1L28
open Renamed
set_option maxRecDepth 100000
set_option maxHeartbeats 0

private def sourceRecord : Record :=
  ⟨1,36,⟨#[⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,2,-6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,3,6⟩,⟨false,2,0⟩,⟨true,2,0⟩],[⟨0,1,0,0,false⟩,⟨1,2,0,0,false⟩,⟨2,3,0,1,false⟩,⟨3,4,0,1,false⟩,⟨4,5,0,2,false⟩,⟨5,0,0,2,false⟩,⟨7,8,1,3,false⟩,⟨8,9,1,3,false⟩,⟨9,10,1,4,false⟩,⟨10,11,1,5,false⟩,⟨11,12,1,5,false⟩,⟨12,7,1,6,false⟩,⟨1,15,2,7,false⟩,⟨6,1,2,7,true⟩,⟨15,6,2,7,true⟩,⟨16,11,3,8,false⟩,⟨13,16,3,8,true⟩,⟨11,13,3,8,true⟩],4⟩,
   []⟩
private def data : Renamed.Data := ⟨#[0,1,2,3,4,5,6,10,11,12,7,8,9,13,14,15,16],⟨#[0,1,2,3,4,5,9,10,11,6,7,8,12,13,14,15,17,16],#[0,1,2,3,4,5,9,10,11,6,7,8,12,13,14,15,17,16],#[false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,true,true,true]⟩,#[(0,false),(1,false),(2,false),(5,false),(6,false),(3,false),(4,false),(7,false),(8,false),(9,false),(10,false)],#[.half,.anchor,(.cut 1),(.cut 3),(.cut 5),(.cut 7),(.cut 9),(.cut 11),(.cut 13)]⟩
private def inverse : Sites := #[0,1,2,3,4,5,6,10,11,12,7,8,9,13,14,15,16]

def arrow : ExclusionArrow 2 :=
  Renamed.graphArrow (src:=(1,36)) (dst:=(1,28)) (m:=sourceRecord.model)
    (t:=GroupArrows16563c70696f6092.destination.model) (d:=data) (w:=inverse)
    (Original2P1Catalog.hit (by decide +kernel)) GroupArrows16563c70696f6092.lookup_dst (by decide +kernel) (by decide +kernel)
    (by decide +kernel) (by decide +kernel) (Renamed.localGeometry_of_leaves (by decide +kernel)) (Renamed.banRows_of_signatures (by decide +kernel))

theorem transfer : IndexedExclusion 2 (1,28) → IndexedExclusion 2 (1,36) := arrow.pull

end PolygonDissection.ExteriorPortWords.Search.GroupArrows16563c70696f6092.From2P1L36ToP1L28
#print axioms PolygonDissection.ExteriorPortWords.Search.GroupArrows16563c70696f6092.From2P1L36ToP1L28.transfer

namespace PolygonDissection.ExteriorPortWords.Search.GroupArrows16563c70696f6092.From2P1L67ToP1L28
open Renamed
set_option maxRecDepth 100000
set_option maxHeartbeats 0

private def sourceRecord : Record :=
  ⟨1,67,⟨#[⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,2,-6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,3,6⟩,⟨false,2,0⟩,⟨true,2,0⟩],[⟨0,1,0,0,false⟩,⟨1,2,0,0,false⟩,⟨2,3,0,1,false⟩,⟨3,4,0,1,false⟩,⟨4,5,0,2,false⟩,⟨5,0,0,2,false⟩,⟨7,8,1,3,false⟩,⟨8,9,1,3,false⟩,⟨9,10,1,4,false⟩,⟨10,11,1,5,false⟩,⟨11,12,1,5,false⟩,⟨12,7,1,6,false⟩,⟨3,15,2,7,false⟩,⟨6,3,2,7,true⟩,⟨15,6,2,7,true⟩,⟨8,16,3,8,false⟩,⟨13,8,3,8,true⟩,⟨16,13,3,8,true⟩],4⟩,
   []⟩
private def data : Renamed.Data := ⟨#[4,5,0,1,2,3,6,7,8,9,10,11,12,13,14,15,16],⟨#[4,5,0,1,2,3,6,7,8,9,10,11,12,13,14,15,16,17],#[2,3,4,5,0,1,6,7,8,9,10,11,12,13,14,15,16,17],#[false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false]⟩,#[(2,false),(0,false),(1,false),(3,false),(4,false),(5,false),(6,false),(7,false),(8,false),(9,false),(10,false)],#[.half,.anchor,(.cut 1),(.cut 3),(.cut 5),(.cut 7),(.cut 9),(.cut 11),(.cut 13)]⟩
private def inverse : Sites := #[2,3,4,5,0,1,6,7,8,9,10,11,12,13,14,15,16]

def arrow : ExclusionArrow 2 :=
  Renamed.graphArrow (src:=(1,67)) (dst:=(1,28)) (m:=sourceRecord.model)
    (t:=GroupArrows16563c70696f6092.destination.model) (d:=data) (w:=inverse)
    (Original2P1Catalog.hit (by decide +kernel)) GroupArrows16563c70696f6092.lookup_dst (by decide +kernel) (by decide +kernel)
    (by decide +kernel) (by decide +kernel) (Renamed.localGeometry_of_leaves (by decide +kernel)) (Renamed.banRows_of_signatures (by decide +kernel))

theorem transfer : IndexedExclusion 2 (1,28) → IndexedExclusion 2 (1,67) := arrow.pull

end PolygonDissection.ExteriorPortWords.Search.GroupArrows16563c70696f6092.From2P1L67ToP1L28
#print axioms PolygonDissection.ExteriorPortWords.Search.GroupArrows16563c70696f6092.From2P1L67ToP1L28.transfer

namespace PolygonDissection.ExteriorPortWords.Search.GroupArrows16563c70696f6092.From2P1L70ToP1L28
open Renamed
set_option maxRecDepth 100000
set_option maxHeartbeats 0

private def sourceRecord : Record :=
  ⟨1,70,⟨#[⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,2,-6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,3,6⟩,⟨false,2,0⟩,⟨true,2,0⟩],[⟨0,1,0,0,false⟩,⟨1,2,0,0,false⟩,⟨2,3,0,1,false⟩,⟨3,4,0,1,false⟩,⟨4,5,0,2,false⟩,⟨5,0,0,2,false⟩,⟨7,8,1,3,false⟩,⟨8,9,1,3,false⟩,⟨9,10,1,4,false⟩,⟨10,11,1,5,false⟩,⟨11,12,1,5,false⟩,⟨12,7,1,6,false⟩,⟨3,15,2,7,false⟩,⟨6,3,2,7,true⟩,⟨15,6,2,7,true⟩,⟨11,16,3,8,false⟩,⟨13,11,3,8,true⟩,⟨16,13,3,8,true⟩],4⟩,
   []⟩
private def data : Renamed.Data := ⟨#[4,5,0,1,2,3,6,10,11,12,7,8,9,13,14,15,16],⟨#[4,5,0,1,2,3,9,10,11,6,7,8,12,13,14,15,16,17],#[2,3,4,5,0,1,9,10,11,6,7,8,12,13,14,15,16,17],#[false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false]⟩,#[(2,false),(0,false),(1,false),(5,false),(6,false),(3,false),(4,false),(7,false),(8,false),(9,false),(10,false)],#[.half,.anchor,(.cut 1),(.cut 3),(.cut 5),(.cut 7),(.cut 9),(.cut 11),(.cut 13)]⟩
private def inverse : Sites := #[2,3,4,5,0,1,6,10,11,12,7,8,9,13,14,15,16]

def arrow : ExclusionArrow 2 :=
  Renamed.graphArrow (src:=(1,70)) (dst:=(1,28)) (m:=sourceRecord.model)
    (t:=GroupArrows16563c70696f6092.destination.model) (d:=data) (w:=inverse)
    (Original2P1Catalog.hit (by decide +kernel)) GroupArrows16563c70696f6092.lookup_dst (by decide +kernel) (by decide +kernel)
    (by decide +kernel) (by decide +kernel) (Renamed.localGeometry_of_leaves (by decide +kernel)) (Renamed.banRows_of_signatures (by decide +kernel))

theorem transfer : IndexedExclusion 2 (1,28) → IndexedExclusion 2 (1,70) := arrow.pull

end PolygonDissection.ExteriorPortWords.Search.GroupArrows16563c70696f6092.From2P1L70ToP1L28
#print axioms PolygonDissection.ExteriorPortWords.Search.GroupArrows16563c70696f6092.From2P1L70ToP1L28.transfer

namespace PolygonDissection.ExteriorPortWords.Search.GroupArrows16563c70696f6092.From2P1L74ToP1L28
open Renamed
set_option maxRecDepth 100000
set_option maxHeartbeats 0

private def sourceRecord : Record :=
  ⟨1,74,⟨#[⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,2,-6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,3,6⟩,⟨false,2,0⟩,⟨true,2,0⟩],[⟨0,1,0,0,false⟩,⟨1,2,0,0,false⟩,⟨2,3,0,1,false⟩,⟨3,4,0,1,false⟩,⟨4,5,0,2,false⟩,⟨5,0,0,2,false⟩,⟨7,8,1,3,false⟩,⟨8,9,1,3,false⟩,⟨9,10,1,4,false⟩,⟨10,11,1,5,false⟩,⟨11,12,1,5,false⟩,⟨12,7,1,6,false⟩,⟨3,15,2,7,false⟩,⟨6,3,2,7,true⟩,⟨15,6,2,7,true⟩,⟨16,8,3,8,false⟩,⟨13,16,3,8,true⟩,⟨8,13,3,8,true⟩],4⟩,
   []⟩
private def data : Renamed.Data := ⟨#[4,5,0,1,2,3,6,7,8,9,10,11,12,13,14,15,16],⟨#[4,5,0,1,2,3,6,7,8,9,10,11,12,13,14,15,17,16],#[2,3,4,5,0,1,6,7,8,9,10,11,12,13,14,15,17,16],#[false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,true,true,true]⟩,#[(2,false),(0,false),(1,false),(3,false),(4,false),(5,false),(6,false),(7,false),(8,false),(9,false),(10,false)],#[.half,.anchor,(.cut 1),(.cut 3),(.cut 5),(.cut 7),(.cut 9),(.cut 11),(.cut 13)]⟩
private def inverse : Sites := #[2,3,4,5,0,1,6,7,8,9,10,11,12,13,14,15,16]

def arrow : ExclusionArrow 2 :=
  Renamed.graphArrow (src:=(1,74)) (dst:=(1,28)) (m:=sourceRecord.model)
    (t:=GroupArrows16563c70696f6092.destination.model) (d:=data) (w:=inverse)
    (Original2P1Catalog.hit (by decide +kernel)) GroupArrows16563c70696f6092.lookup_dst (by decide +kernel) (by decide +kernel)
    (by decide +kernel) (by decide +kernel) (Renamed.localGeometry_of_leaves (by decide +kernel)) (Renamed.banRows_of_signatures (by decide +kernel))

theorem transfer : IndexedExclusion 2 (1,28) → IndexedExclusion 2 (1,74) := arrow.pull

end PolygonDissection.ExteriorPortWords.Search.GroupArrows16563c70696f6092.From2P1L74ToP1L28
#print axioms PolygonDissection.ExteriorPortWords.Search.GroupArrows16563c70696f6092.From2P1L74ToP1L28.transfer

namespace PolygonDissection.ExteriorPortWords.Search.GroupArrows16563c70696f6092.From2P1L75ToP1L28
open Renamed
set_option maxRecDepth 100000
set_option maxHeartbeats 0

private def sourceRecord : Record :=
  ⟨1,75,⟨#[⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,2,-6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,3,6⟩,⟨false,2,0⟩,⟨true,2,0⟩],[⟨0,1,0,0,false⟩,⟨1,2,0,0,false⟩,⟨2,3,0,1,false⟩,⟨3,4,0,1,false⟩,⟨4,5,0,2,false⟩,⟨5,0,0,2,false⟩,⟨7,8,1,3,false⟩,⟨8,9,1,3,false⟩,⟨9,10,1,4,false⟩,⟨10,11,1,5,false⟩,⟨11,12,1,5,false⟩,⟨12,7,1,6,false⟩,⟨3,15,2,7,false⟩,⟨6,3,2,7,true⟩,⟨15,6,2,7,true⟩,⟨16,11,3,8,false⟩,⟨13,16,3,8,true⟩,⟨11,13,3,8,true⟩],4⟩,
   []⟩
private def data : Renamed.Data := ⟨#[4,5,0,1,2,3,6,10,11,12,7,8,9,13,14,15,16],⟨#[4,5,0,1,2,3,9,10,11,6,7,8,12,13,14,15,17,16],#[2,3,4,5,0,1,9,10,11,6,7,8,12,13,14,15,17,16],#[false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,true,true,true]⟩,#[(2,false),(0,false),(1,false),(5,false),(6,false),(3,false),(4,false),(7,false),(8,false),(9,false),(10,false)],#[.half,.anchor,(.cut 1),(.cut 3),(.cut 5),(.cut 7),(.cut 9),(.cut 11),(.cut 13)]⟩
private def inverse : Sites := #[2,3,4,5,0,1,6,10,11,12,7,8,9,13,14,15,16]

def arrow : ExclusionArrow 2 :=
  Renamed.graphArrow (src:=(1,75)) (dst:=(1,28)) (m:=sourceRecord.model)
    (t:=GroupArrows16563c70696f6092.destination.model) (d:=data) (w:=inverse)
    (Original2P1Catalog.hit (by decide +kernel)) GroupArrows16563c70696f6092.lookup_dst (by decide +kernel) (by decide +kernel)
    (by decide +kernel) (by decide +kernel) (Renamed.localGeometry_of_leaves (by decide +kernel)) (Renamed.banRows_of_signatures (by decide +kernel))

theorem transfer : IndexedExclusion 2 (1,28) → IndexedExclusion 2 (1,75) := arrow.pull

end PolygonDissection.ExteriorPortWords.Search.GroupArrows16563c70696f6092.From2P1L75ToP1L28
#print axioms PolygonDissection.ExteriorPortWords.Search.GroupArrows16563c70696f6092.From2P1L75ToP1L28.transfer

namespace PolygonDissection.ExteriorPortWords.Search.GroupArrows16563c70696f6092.From2P1L106ToP1L28
open Renamed
set_option maxRecDepth 100000
set_option maxHeartbeats 0

private def sourceRecord : Record :=
  ⟨1,106,⟨#[⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,2,-6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,3,6⟩,⟨false,2,0⟩,⟨true,2,0⟩],[⟨0,1,0,0,false⟩,⟨1,2,0,0,false⟩,⟨2,3,0,1,false⟩,⟨3,4,0,1,false⟩,⟨4,5,0,2,false⟩,⟨5,0,0,2,false⟩,⟨7,8,1,3,false⟩,⟨8,9,1,3,false⟩,⟨9,10,1,4,false⟩,⟨10,11,1,5,false⟩,⟨11,12,1,5,false⟩,⟨12,7,1,6,false⟩,⟨5,15,2,7,false⟩,⟨6,5,2,7,true⟩,⟨15,6,2,7,true⟩,⟨8,16,3,8,false⟩,⟨13,8,3,8,true⟩,⟨16,13,3,8,true⟩],4⟩,
   []⟩
private def data : Renamed.Data := ⟨#[0,5,4,3,2,1,6,7,8,9,10,11,12,13,14,15,16],⟨#[5,4,3,2,1,0,6,7,8,9,10,11,12,13,14,15,16,17],#[5,4,3,2,1,0,6,7,8,9,10,11,12,13,14,15,16,17],#[true,true,true,true,true,true,false,false,false,false,false,false,false,false,false,false,false,false]⟩,#[(2,false),(1,false),(0,false),(3,false),(4,false),(5,false),(6,false),(7,false),(8,false),(9,false),(10,false)],#[.half,.anchor,(.cut 1),(.cut 3),(.cut 5),(.cut 7),(.cut 9),(.cut 11),(.cut 13)]⟩
private def inverse : Sites := #[0,5,4,3,2,1,6,7,8,9,10,11,12,13,14,15,16]

def arrow : ExclusionArrow 2 :=
  Renamed.graphArrow (src:=(1,106)) (dst:=(1,28)) (m:=sourceRecord.model)
    (t:=GroupArrows16563c70696f6092.destination.model) (d:=data) (w:=inverse)
    (Original2P1Catalog.hit (by decide +kernel)) GroupArrows16563c70696f6092.lookup_dst (by decide +kernel) (by decide +kernel)
    (by decide +kernel) (by decide +kernel) (Renamed.localGeometry_of_leaves (by decide +kernel)) (Renamed.banRows_of_signatures (by decide +kernel))

theorem transfer : IndexedExclusion 2 (1,28) → IndexedExclusion 2 (1,106) := arrow.pull

end PolygonDissection.ExteriorPortWords.Search.GroupArrows16563c70696f6092.From2P1L106ToP1L28
#print axioms PolygonDissection.ExteriorPortWords.Search.GroupArrows16563c70696f6092.From2P1L106ToP1L28.transfer

namespace PolygonDissection.ExteriorPortWords.Search.GroupArrows16563c70696f6092.From2P1L109ToP1L28
open Renamed
set_option maxRecDepth 100000
set_option maxHeartbeats 0

private def sourceRecord : Record :=
  ⟨1,109,⟨#[⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,2,-6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,3,6⟩,⟨false,2,0⟩,⟨true,2,0⟩],[⟨0,1,0,0,false⟩,⟨1,2,0,0,false⟩,⟨2,3,0,1,false⟩,⟨3,4,0,1,false⟩,⟨4,5,0,2,false⟩,⟨5,0,0,2,false⟩,⟨7,8,1,3,false⟩,⟨8,9,1,3,false⟩,⟨9,10,1,4,false⟩,⟨10,11,1,5,false⟩,⟨11,12,1,5,false⟩,⟨12,7,1,6,false⟩,⟨5,15,2,7,false⟩,⟨6,5,2,7,true⟩,⟨15,6,2,7,true⟩,⟨11,16,3,8,false⟩,⟨13,11,3,8,true⟩,⟨16,13,3,8,true⟩],4⟩,
   []⟩
private def data : Renamed.Data := ⟨#[0,5,4,3,2,1,6,10,11,12,7,8,9,13,14,15,16],⟨#[5,4,3,2,1,0,9,10,11,6,7,8,12,13,14,15,16,17],#[5,4,3,2,1,0,9,10,11,6,7,8,12,13,14,15,16,17],#[true,true,true,true,true,true,false,false,false,false,false,false,false,false,false,false,false,false]⟩,#[(2,false),(1,false),(0,false),(5,false),(6,false),(3,false),(4,false),(7,false),(8,false),(9,false),(10,false)],#[.half,.anchor,(.cut 1),(.cut 3),(.cut 5),(.cut 7),(.cut 9),(.cut 11),(.cut 13)]⟩
private def inverse : Sites := #[0,5,4,3,2,1,6,10,11,12,7,8,9,13,14,15,16]

def arrow : ExclusionArrow 2 :=
  Renamed.graphArrow (src:=(1,109)) (dst:=(1,28)) (m:=sourceRecord.model)
    (t:=GroupArrows16563c70696f6092.destination.model) (d:=data) (w:=inverse)
    (Original2P1Catalog.hit (by decide +kernel)) GroupArrows16563c70696f6092.lookup_dst (by decide +kernel) (by decide +kernel)
    (by decide +kernel) (by decide +kernel) (Renamed.localGeometry_of_leaves (by decide +kernel)) (Renamed.banRows_of_signatures (by decide +kernel))

theorem transfer : IndexedExclusion 2 (1,28) → IndexedExclusion 2 (1,109) := arrow.pull

end PolygonDissection.ExteriorPortWords.Search.GroupArrows16563c70696f6092.From2P1L109ToP1L28
#print axioms PolygonDissection.ExteriorPortWords.Search.GroupArrows16563c70696f6092.From2P1L109ToP1L28.transfer

namespace PolygonDissection.ExteriorPortWords.Search.GroupArrows16563c70696f6092.From2P1L113ToP1L28
open Renamed
set_option maxRecDepth 100000
set_option maxHeartbeats 0

private def sourceRecord : Record :=
  ⟨1,113,⟨#[⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,2,-6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,3,6⟩,⟨false,2,0⟩,⟨true,2,0⟩],[⟨0,1,0,0,false⟩,⟨1,2,0,0,false⟩,⟨2,3,0,1,false⟩,⟨3,4,0,1,false⟩,⟨4,5,0,2,false⟩,⟨5,0,0,2,false⟩,⟨7,8,1,3,false⟩,⟨8,9,1,3,false⟩,⟨9,10,1,4,false⟩,⟨10,11,1,5,false⟩,⟨11,12,1,5,false⟩,⟨12,7,1,6,false⟩,⟨5,15,2,7,false⟩,⟨6,5,2,7,true⟩,⟨15,6,2,7,true⟩,⟨16,8,3,8,false⟩,⟨13,16,3,8,true⟩,⟨8,13,3,8,true⟩],4⟩,
   []⟩
private def data : Renamed.Data := ⟨#[0,5,4,3,2,1,6,7,8,9,10,11,12,13,14,15,16],⟨#[5,4,3,2,1,0,6,7,8,9,10,11,12,13,14,15,17,16],#[5,4,3,2,1,0,6,7,8,9,10,11,12,13,14,15,17,16],#[true,true,true,true,true,true,false,false,false,false,false,false,false,false,false,true,true,true]⟩,#[(2,false),(1,false),(0,false),(3,false),(4,false),(5,false),(6,false),(7,false),(8,false),(9,false),(10,false)],#[.half,.anchor,(.cut 1),(.cut 3),(.cut 5),(.cut 7),(.cut 9),(.cut 11),(.cut 13)]⟩
private def inverse : Sites := #[0,5,4,3,2,1,6,7,8,9,10,11,12,13,14,15,16]

def arrow : ExclusionArrow 2 :=
  Renamed.graphArrow (src:=(1,113)) (dst:=(1,28)) (m:=sourceRecord.model)
    (t:=GroupArrows16563c70696f6092.destination.model) (d:=data) (w:=inverse)
    (Original2P1Catalog.hit (by decide +kernel)) GroupArrows16563c70696f6092.lookup_dst (by decide +kernel) (by decide +kernel)
    (by decide +kernel) (by decide +kernel) (Renamed.localGeometry_of_leaves (by decide +kernel)) (Renamed.banRows_of_signatures (by decide +kernel))

theorem transfer : IndexedExclusion 2 (1,28) → IndexedExclusion 2 (1,113) := arrow.pull

end PolygonDissection.ExteriorPortWords.Search.GroupArrows16563c70696f6092.From2P1L113ToP1L28
#print axioms PolygonDissection.ExteriorPortWords.Search.GroupArrows16563c70696f6092.From2P1L113ToP1L28.transfer

namespace PolygonDissection.ExteriorPortWords.Search.GroupArrows16563c70696f6092.From2P1L114ToP1L28
open Renamed
set_option maxRecDepth 100000
set_option maxHeartbeats 0

private def sourceRecord : Record :=
  ⟨1,114,⟨#[⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,2,-6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,3,6⟩,⟨false,2,0⟩,⟨true,2,0⟩],[⟨0,1,0,0,false⟩,⟨1,2,0,0,false⟩,⟨2,3,0,1,false⟩,⟨3,4,0,1,false⟩,⟨4,5,0,2,false⟩,⟨5,0,0,2,false⟩,⟨7,8,1,3,false⟩,⟨8,9,1,3,false⟩,⟨9,10,1,4,false⟩,⟨10,11,1,5,false⟩,⟨11,12,1,5,false⟩,⟨12,7,1,6,false⟩,⟨5,15,2,7,false⟩,⟨6,5,2,7,true⟩,⟨15,6,2,7,true⟩,⟨16,11,3,8,false⟩,⟨13,16,3,8,true⟩,⟨11,13,3,8,true⟩],4⟩,
   []⟩
private def data : Renamed.Data := ⟨#[0,5,4,3,2,1,6,10,11,12,7,8,9,13,14,15,16],⟨#[5,4,3,2,1,0,9,10,11,6,7,8,12,13,14,15,17,16],#[5,4,3,2,1,0,9,10,11,6,7,8,12,13,14,15,17,16],#[true,true,true,true,true,true,false,false,false,false,false,false,false,false,false,true,true,true]⟩,#[(2,false),(1,false),(0,false),(5,false),(6,false),(3,false),(4,false),(7,false),(8,false),(9,false),(10,false)],#[.half,.anchor,(.cut 1),(.cut 3),(.cut 5),(.cut 7),(.cut 9),(.cut 11),(.cut 13)]⟩
private def inverse : Sites := #[0,5,4,3,2,1,6,10,11,12,7,8,9,13,14,15,16]

def arrow : ExclusionArrow 2 :=
  Renamed.graphArrow (src:=(1,114)) (dst:=(1,28)) (m:=sourceRecord.model)
    (t:=GroupArrows16563c70696f6092.destination.model) (d:=data) (w:=inverse)
    (Original2P1Catalog.hit (by decide +kernel)) GroupArrows16563c70696f6092.lookup_dst (by decide +kernel) (by decide +kernel)
    (by decide +kernel) (by decide +kernel) (Renamed.localGeometry_of_leaves (by decide +kernel)) (Renamed.banRows_of_signatures (by decide +kernel))

theorem transfer : IndexedExclusion 2 (1,28) → IndexedExclusion 2 (1,114) := arrow.pull

end PolygonDissection.ExteriorPortWords.Search.GroupArrows16563c70696f6092.From2P1L114ToP1L28
#print axioms PolygonDissection.ExteriorPortWords.Search.GroupArrows16563c70696f6092.From2P1L114ToP1L28.transfer

namespace PolygonDissection.ExteriorPortWords.Search.GroupArrows16563c70696f6092.From2P1L119ToP1L28
open Renamed
set_option maxRecDepth 100000
set_option maxHeartbeats 0

private def sourceRecord : Record :=
  ⟨1,119,⟨#[⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,2,-6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,3,6⟩,⟨false,2,0⟩,⟨true,2,0⟩],[⟨0,1,0,0,false⟩,⟨1,2,0,0,false⟩,⟨2,3,0,1,false⟩,⟨3,4,0,1,false⟩,⟨4,5,0,2,false⟩,⟨5,0,0,2,false⟩,⟨7,8,1,3,false⟩,⟨8,9,1,3,false⟩,⟨9,10,1,4,false⟩,⟨10,11,1,5,false⟩,⟨11,12,1,5,false⟩,⟨12,7,1,6,false⟩,⟨15,1,2,7,false⟩,⟨6,15,2,7,true⟩,⟨1,6,2,7,true⟩,⟨8,16,3,8,false⟩,⟨13,8,3,8,true⟩,⟨16,13,3,8,true⟩],4⟩,
   []⟩
private def data : Renamed.Data := ⟨#[0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16],⟨#[0,1,2,3,4,5,6,7,8,9,10,11,12,14,13,15,16,17],#[0,1,2,3,4,5,6,7,8,9,10,11,12,14,13,15,16,17],#[false,false,false,false,false,false,false,false,false,false,false,false,true,true,true,false,false,false]⟩,#[(0,false),(1,false),(2,false),(3,false),(4,false),(5,false),(6,false),(7,false),(8,false),(9,false),(10,false)],#[.half,.anchor,(.cut 1),(.cut 3),(.cut 5),(.cut 7),(.cut 9),(.cut 11),(.cut 13)]⟩
private def inverse : Sites := #[0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16]

def arrow : ExclusionArrow 2 :=
  Renamed.graphArrow (src:=(1,119)) (dst:=(1,28)) (m:=sourceRecord.model)
    (t:=GroupArrows16563c70696f6092.destination.model) (d:=data) (w:=inverse)
    (Original2P1Catalog.hit (by decide +kernel)) GroupArrows16563c70696f6092.lookup_dst (by decide +kernel) (by decide +kernel)
    (by decide +kernel) (by decide +kernel) (Renamed.localGeometry_of_leaves (by decide +kernel)) (Renamed.banRows_of_signatures (by decide +kernel))

theorem transfer : IndexedExclusion 2 (1,28) → IndexedExclusion 2 (1,119) := arrow.pull

end PolygonDissection.ExteriorPortWords.Search.GroupArrows16563c70696f6092.From2P1L119ToP1L28
#print axioms PolygonDissection.ExteriorPortWords.Search.GroupArrows16563c70696f6092.From2P1L119ToP1L28.transfer
