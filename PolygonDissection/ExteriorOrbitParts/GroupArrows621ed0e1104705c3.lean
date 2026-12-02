import PolygonDissection.ExteriorBanSignatures
import PolygonDissection.ExteriorIndexedArrow
import PolygonDissection.ExteriorLeafTransportCheck
import PolygonDissection.ExteriorOrbitParts.Original2P1Catalog
namespace PolygonDissection.ExteriorPortWords.Search.GroupArrows621ed0e1104705c3
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def destination : Record :=
  ⟨1,26,⟨#[⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,2,-6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,3,6⟩,⟨false,2,0⟩],[⟨0,1,0,0,false⟩,⟨1,2,0,0,false⟩,⟨2,3,0,1,false⟩,⟨3,4,0,1,false⟩,⟨4,5,0,2,false⟩,⟨5,0,0,2,false⟩,⟨7,8,1,3,false⟩,⟨8,9,1,3,false⟩,⟨9,10,1,4,false⟩,⟨10,11,1,5,false⟩,⟨11,12,1,5,false⟩,⟨12,7,1,6,false⟩,⟨1,15,2,7,false⟩,⟨6,1,2,7,true⟩,⟨15,6,2,7,true⟩,⟨8,11,3,8,false⟩,⟨13,8,3,8,true⟩,⟨11,13,3,8,true⟩],4⟩,
   []⟩
theorem lookup_dst : lookup 2 1 26=some destination.model := Original2P1Catalog.hit (by decide +kernel)
end PolygonDissection.ExteriorPortWords.Search.GroupArrows621ed0e1104705c3

namespace PolygonDissection.ExteriorPortWords.Search.GroupArrows621ed0e1104705c3.From2P1L29ToP1L26
open Renamed
set_option maxRecDepth 100000
set_option maxHeartbeats 0

private def sourceRecord : Record :=
  ⟨1,29,⟨#[⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,2,-6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,3,6⟩,⟨false,2,0⟩],[⟨0,1,0,0,false⟩,⟨1,2,0,0,false⟩,⟨2,3,0,1,false⟩,⟨3,4,0,1,false⟩,⟨4,5,0,2,false⟩,⟨5,0,0,2,false⟩,⟨7,8,1,3,false⟩,⟨8,9,1,3,false⟩,⟨9,10,1,4,false⟩,⟨10,11,1,5,false⟩,⟨11,12,1,5,false⟩,⟨12,7,1,6,false⟩,⟨1,15,2,7,false⟩,⟨6,1,2,7,true⟩,⟨15,6,2,7,true⟩,⟨11,8,3,8,false⟩,⟨13,11,3,8,true⟩,⟨8,13,3,8,true⟩],4⟩,
   []⟩
private def data : Renamed.Data := ⟨#[0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15],⟨#[0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,17,16],#[0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,17,16],#[false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,true,true,true]⟩,#[(0,false),(1,false),(2,false),(3,false),(4,false),(5,false),(6,false),(7,false),(8,false),(9,false),(10,false)],#[.half,.anchor,(.cut 1),(.cut 3),(.cut 5),(.cut 7),(.cut 9),(.cut 11),(.cut 13)]⟩
private def inverse : Sites := #[0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15]

def arrow : ExclusionArrow 2 :=
  Renamed.graphArrow (src:=(1,29)) (dst:=(1,26)) (m:=sourceRecord.model)
    (t:=GroupArrows621ed0e1104705c3.destination.model) (d:=data) (w:=inverse)
    (Original2P1Catalog.hit (by decide +kernel)) GroupArrows621ed0e1104705c3.lookup_dst (by decide +kernel) (by decide +kernel)
    (by decide +kernel) (by decide +kernel) (Renamed.localGeometry_of_leaves (by decide +kernel)) (Renamed.banRows_of_signatures (by decide +kernel))

theorem transfer : IndexedExclusion 2 (1,26) → IndexedExclusion 2 (1,29) := arrow.pull

end PolygonDissection.ExteriorPortWords.Search.GroupArrows621ed0e1104705c3.From2P1L29ToP1L26
#print axioms PolygonDissection.ExteriorPortWords.Search.GroupArrows621ed0e1104705c3.From2P1L29ToP1L26.transfer

namespace PolygonDissection.ExteriorPortWords.Search.GroupArrows621ed0e1104705c3.From2P1L65ToP1L26
open Renamed
set_option maxRecDepth 100000
set_option maxHeartbeats 0

private def sourceRecord : Record :=
  ⟨1,65,⟨#[⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,2,-6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,3,6⟩,⟨false,2,0⟩],[⟨0,1,0,0,false⟩,⟨1,2,0,0,false⟩,⟨2,3,0,1,false⟩,⟨3,4,0,1,false⟩,⟨4,5,0,2,false⟩,⟨5,0,0,2,false⟩,⟨7,8,1,3,false⟩,⟨8,9,1,3,false⟩,⟨9,10,1,4,false⟩,⟨10,11,1,5,false⟩,⟨11,12,1,5,false⟩,⟨12,7,1,6,false⟩,⟨3,15,2,7,false⟩,⟨6,3,2,7,true⟩,⟨15,6,2,7,true⟩,⟨8,11,3,8,false⟩,⟨13,8,3,8,true⟩,⟨11,13,3,8,true⟩],4⟩,
   []⟩
private def data : Renamed.Data := ⟨#[4,5,0,1,2,3,6,7,8,9,10,11,12,13,14,15],⟨#[4,5,0,1,2,3,6,7,8,9,10,11,12,13,14,15,16,17],#[2,3,4,5,0,1,6,7,8,9,10,11,12,13,14,15,16,17],#[false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false]⟩,#[(2,false),(0,false),(1,false),(3,false),(4,false),(5,false),(6,false),(7,false),(8,false),(9,false),(10,false)],#[.half,.anchor,(.cut 1),(.cut 3),(.cut 5),(.cut 7),(.cut 9),(.cut 11),(.cut 13)]⟩
private def inverse : Sites := #[2,3,4,5,0,1,6,7,8,9,10,11,12,13,14,15]

def arrow : ExclusionArrow 2 :=
  Renamed.graphArrow (src:=(1,65)) (dst:=(1,26)) (m:=sourceRecord.model)
    (t:=GroupArrows621ed0e1104705c3.destination.model) (d:=data) (w:=inverse)
    (Original2P1Catalog.hit (by decide +kernel)) GroupArrows621ed0e1104705c3.lookup_dst (by decide +kernel) (by decide +kernel)
    (by decide +kernel) (by decide +kernel) (Renamed.localGeometry_of_leaves (by decide +kernel)) (Renamed.banRows_of_signatures (by decide +kernel))

theorem transfer : IndexedExclusion 2 (1,26) → IndexedExclusion 2 (1,65) := arrow.pull

end PolygonDissection.ExteriorPortWords.Search.GroupArrows621ed0e1104705c3.From2P1L65ToP1L26
#print axioms PolygonDissection.ExteriorPortWords.Search.GroupArrows621ed0e1104705c3.From2P1L65ToP1L26.transfer

namespace PolygonDissection.ExteriorPortWords.Search.GroupArrows621ed0e1104705c3.From2P1L68ToP1L26
open Renamed
set_option maxRecDepth 100000
set_option maxHeartbeats 0

private def sourceRecord : Record :=
  ⟨1,68,⟨#[⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,2,-6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,3,6⟩,⟨false,2,0⟩],[⟨0,1,0,0,false⟩,⟨1,2,0,0,false⟩,⟨2,3,0,1,false⟩,⟨3,4,0,1,false⟩,⟨4,5,0,2,false⟩,⟨5,0,0,2,false⟩,⟨7,8,1,3,false⟩,⟨8,9,1,3,false⟩,⟨9,10,1,4,false⟩,⟨10,11,1,5,false⟩,⟨11,12,1,5,false⟩,⟨12,7,1,6,false⟩,⟨3,15,2,7,false⟩,⟨6,3,2,7,true⟩,⟨15,6,2,7,true⟩,⟨11,8,3,8,false⟩,⟨13,11,3,8,true⟩,⟨8,13,3,8,true⟩],4⟩,
   []⟩
private def data : Renamed.Data := ⟨#[4,5,0,1,2,3,6,7,8,9,10,11,12,13,14,15],⟨#[4,5,0,1,2,3,6,7,8,9,10,11,12,13,14,15,17,16],#[2,3,4,5,0,1,6,7,8,9,10,11,12,13,14,15,17,16],#[false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,true,true,true]⟩,#[(2,false),(0,false),(1,false),(3,false),(4,false),(5,false),(6,false),(7,false),(8,false),(9,false),(10,false)],#[.half,.anchor,(.cut 1),(.cut 3),(.cut 5),(.cut 7),(.cut 9),(.cut 11),(.cut 13)]⟩
private def inverse : Sites := #[2,3,4,5,0,1,6,7,8,9,10,11,12,13,14,15]

def arrow : ExclusionArrow 2 :=
  Renamed.graphArrow (src:=(1,68)) (dst:=(1,26)) (m:=sourceRecord.model)
    (t:=GroupArrows621ed0e1104705c3.destination.model) (d:=data) (w:=inverse)
    (Original2P1Catalog.hit (by decide +kernel)) GroupArrows621ed0e1104705c3.lookup_dst (by decide +kernel) (by decide +kernel)
    (by decide +kernel) (by decide +kernel) (Renamed.localGeometry_of_leaves (by decide +kernel)) (Renamed.banRows_of_signatures (by decide +kernel))

theorem transfer : IndexedExclusion 2 (1,26) → IndexedExclusion 2 (1,68) := arrow.pull

end PolygonDissection.ExteriorPortWords.Search.GroupArrows621ed0e1104705c3.From2P1L68ToP1L26
#print axioms PolygonDissection.ExteriorPortWords.Search.GroupArrows621ed0e1104705c3.From2P1L68ToP1L26.transfer

namespace PolygonDissection.ExteriorPortWords.Search.GroupArrows621ed0e1104705c3.From2P1L104ToP1L26
open Renamed
set_option maxRecDepth 100000
set_option maxHeartbeats 0

private def sourceRecord : Record :=
  ⟨1,104,⟨#[⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,2,-6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,3,6⟩,⟨false,2,0⟩],[⟨0,1,0,0,false⟩,⟨1,2,0,0,false⟩,⟨2,3,0,1,false⟩,⟨3,4,0,1,false⟩,⟨4,5,0,2,false⟩,⟨5,0,0,2,false⟩,⟨7,8,1,3,false⟩,⟨8,9,1,3,false⟩,⟨9,10,1,4,false⟩,⟨10,11,1,5,false⟩,⟨11,12,1,5,false⟩,⟨12,7,1,6,false⟩,⟨5,15,2,7,false⟩,⟨6,5,2,7,true⟩,⟨15,6,2,7,true⟩,⟨8,11,3,8,false⟩,⟨13,8,3,8,true⟩,⟨11,13,3,8,true⟩],4⟩,
   []⟩
private def data : Renamed.Data := ⟨#[0,5,4,3,2,1,6,7,8,9,10,11,12,13,14,15],⟨#[5,4,3,2,1,0,6,7,8,9,10,11,12,13,14,15,16,17],#[5,4,3,2,1,0,6,7,8,9,10,11,12,13,14,15,16,17],#[true,true,true,true,true,true,false,false,false,false,false,false,false,false,false,false,false,false]⟩,#[(2,false),(1,false),(0,false),(3,false),(4,false),(5,false),(6,false),(7,false),(8,false),(9,false),(10,false)],#[.half,.anchor,(.cut 1),(.cut 3),(.cut 5),(.cut 7),(.cut 9),(.cut 11),(.cut 13)]⟩
private def inverse : Sites := #[0,5,4,3,2,1,6,7,8,9,10,11,12,13,14,15]

def arrow : ExclusionArrow 2 :=
  Renamed.graphArrow (src:=(1,104)) (dst:=(1,26)) (m:=sourceRecord.model)
    (t:=GroupArrows621ed0e1104705c3.destination.model) (d:=data) (w:=inverse)
    (Original2P1Catalog.hit (by decide +kernel)) GroupArrows621ed0e1104705c3.lookup_dst (by decide +kernel) (by decide +kernel)
    (by decide +kernel) (by decide +kernel) (Renamed.localGeometry_of_leaves (by decide +kernel)) (Renamed.banRows_of_signatures (by decide +kernel))

theorem transfer : IndexedExclusion 2 (1,26) → IndexedExclusion 2 (1,104) := arrow.pull

end PolygonDissection.ExteriorPortWords.Search.GroupArrows621ed0e1104705c3.From2P1L104ToP1L26
#print axioms PolygonDissection.ExteriorPortWords.Search.GroupArrows621ed0e1104705c3.From2P1L104ToP1L26.transfer

namespace PolygonDissection.ExteriorPortWords.Search.GroupArrows621ed0e1104705c3.From2P1L107ToP1L26
open Renamed
set_option maxRecDepth 100000
set_option maxHeartbeats 0

private def sourceRecord : Record :=
  ⟨1,107,⟨#[⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,2,-6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,3,6⟩,⟨false,2,0⟩],[⟨0,1,0,0,false⟩,⟨1,2,0,0,false⟩,⟨2,3,0,1,false⟩,⟨3,4,0,1,false⟩,⟨4,5,0,2,false⟩,⟨5,0,0,2,false⟩,⟨7,8,1,3,false⟩,⟨8,9,1,3,false⟩,⟨9,10,1,4,false⟩,⟨10,11,1,5,false⟩,⟨11,12,1,5,false⟩,⟨12,7,1,6,false⟩,⟨5,15,2,7,false⟩,⟨6,5,2,7,true⟩,⟨15,6,2,7,true⟩,⟨11,8,3,8,false⟩,⟨13,11,3,8,true⟩,⟨8,13,3,8,true⟩],4⟩,
   []⟩
private def data : Renamed.Data := ⟨#[0,5,4,3,2,1,6,7,8,9,10,11,12,13,14,15],⟨#[5,4,3,2,1,0,6,7,8,9,10,11,12,13,14,15,17,16],#[5,4,3,2,1,0,6,7,8,9,10,11,12,13,14,15,17,16],#[true,true,true,true,true,true,false,false,false,false,false,false,false,false,false,true,true,true]⟩,#[(2,false),(1,false),(0,false),(3,false),(4,false),(5,false),(6,false),(7,false),(8,false),(9,false),(10,false)],#[.half,.anchor,(.cut 1),(.cut 3),(.cut 5),(.cut 7),(.cut 9),(.cut 11),(.cut 13)]⟩
private def inverse : Sites := #[0,5,4,3,2,1,6,7,8,9,10,11,12,13,14,15]

def arrow : ExclusionArrow 2 :=
  Renamed.graphArrow (src:=(1,107)) (dst:=(1,26)) (m:=sourceRecord.model)
    (t:=GroupArrows621ed0e1104705c3.destination.model) (d:=data) (w:=inverse)
    (Original2P1Catalog.hit (by decide +kernel)) GroupArrows621ed0e1104705c3.lookup_dst (by decide +kernel) (by decide +kernel)
    (by decide +kernel) (by decide +kernel) (Renamed.localGeometry_of_leaves (by decide +kernel)) (Renamed.banRows_of_signatures (by decide +kernel))

theorem transfer : IndexedExclusion 2 (1,26) → IndexedExclusion 2 (1,107) := arrow.pull

end PolygonDissection.ExteriorPortWords.Search.GroupArrows621ed0e1104705c3.From2P1L107ToP1L26
#print axioms PolygonDissection.ExteriorPortWords.Search.GroupArrows621ed0e1104705c3.From2P1L107ToP1L26.transfer

namespace PolygonDissection.ExteriorPortWords.Search.GroupArrows621ed0e1104705c3.From2P1L117ToP1L26
open Renamed
set_option maxRecDepth 100000
set_option maxHeartbeats 0

private def sourceRecord : Record :=
  ⟨1,117,⟨#[⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,2,-6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,3,6⟩,⟨false,2,0⟩],[⟨0,1,0,0,false⟩,⟨1,2,0,0,false⟩,⟨2,3,0,1,false⟩,⟨3,4,0,1,false⟩,⟨4,5,0,2,false⟩,⟨5,0,0,2,false⟩,⟨7,8,1,3,false⟩,⟨8,9,1,3,false⟩,⟨9,10,1,4,false⟩,⟨10,11,1,5,false⟩,⟨11,12,1,5,false⟩,⟨12,7,1,6,false⟩,⟨15,1,2,7,false⟩,⟨6,15,2,7,true⟩,⟨1,6,2,7,true⟩,⟨8,11,3,8,false⟩,⟨13,8,3,8,true⟩,⟨11,13,3,8,true⟩],4⟩,
   []⟩
private def data : Renamed.Data := ⟨#[0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15],⟨#[0,1,2,3,4,5,6,7,8,9,10,11,12,14,13,15,16,17],#[0,1,2,3,4,5,6,7,8,9,10,11,12,14,13,15,16,17],#[false,false,false,false,false,false,false,false,false,false,false,false,true,true,true,false,false,false]⟩,#[(0,false),(1,false),(2,false),(3,false),(4,false),(5,false),(6,false),(7,false),(8,false),(9,false),(10,false)],#[.half,.anchor,(.cut 1),(.cut 3),(.cut 5),(.cut 7),(.cut 9),(.cut 11),(.cut 13)]⟩
private def inverse : Sites := #[0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15]

def arrow : ExclusionArrow 2 :=
  Renamed.graphArrow (src:=(1,117)) (dst:=(1,26)) (m:=sourceRecord.model)
    (t:=GroupArrows621ed0e1104705c3.destination.model) (d:=data) (w:=inverse)
    (Original2P1Catalog.hit (by decide +kernel)) GroupArrows621ed0e1104705c3.lookup_dst (by decide +kernel) (by decide +kernel)
    (by decide +kernel) (by decide +kernel) (Renamed.localGeometry_of_leaves (by decide +kernel)) (Renamed.banRows_of_signatures (by decide +kernel))

theorem transfer : IndexedExclusion 2 (1,26) → IndexedExclusion 2 (1,117) := arrow.pull

end PolygonDissection.ExteriorPortWords.Search.GroupArrows621ed0e1104705c3.From2P1L117ToP1L26
#print axioms PolygonDissection.ExteriorPortWords.Search.GroupArrows621ed0e1104705c3.From2P1L117ToP1L26.transfer

namespace PolygonDissection.ExteriorPortWords.Search.GroupArrows621ed0e1104705c3.From2P1L120ToP1L26
open Renamed
set_option maxRecDepth 100000
set_option maxHeartbeats 0

private def sourceRecord : Record :=
  ⟨1,120,⟨#[⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,2,-6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,3,6⟩,⟨false,2,0⟩],[⟨0,1,0,0,false⟩,⟨1,2,0,0,false⟩,⟨2,3,0,1,false⟩,⟨3,4,0,1,false⟩,⟨4,5,0,2,false⟩,⟨5,0,0,2,false⟩,⟨7,8,1,3,false⟩,⟨8,9,1,3,false⟩,⟨9,10,1,4,false⟩,⟨10,11,1,5,false⟩,⟨11,12,1,5,false⟩,⟨12,7,1,6,false⟩,⟨15,1,2,7,false⟩,⟨6,15,2,7,true⟩,⟨1,6,2,7,true⟩,⟨11,8,3,8,false⟩,⟨13,11,3,8,true⟩,⟨8,13,3,8,true⟩],4⟩,
   []⟩
private def data : Renamed.Data := ⟨#[0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15],⟨#[0,1,2,3,4,5,6,7,8,9,10,11,12,14,13,15,17,16],#[0,1,2,3,4,5,6,7,8,9,10,11,12,14,13,15,17,16],#[false,false,false,false,false,false,false,false,false,false,false,false,true,true,true,true,true,true]⟩,#[(0,false),(1,false),(2,false),(3,false),(4,false),(5,false),(6,false),(7,false),(8,false),(9,false),(10,false)],#[.half,.anchor,(.cut 1),(.cut 3),(.cut 5),(.cut 7),(.cut 9),(.cut 11),(.cut 13)]⟩
private def inverse : Sites := #[0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15]

def arrow : ExclusionArrow 2 :=
  Renamed.graphArrow (src:=(1,120)) (dst:=(1,26)) (m:=sourceRecord.model)
    (t:=GroupArrows621ed0e1104705c3.destination.model) (d:=data) (w:=inverse)
    (Original2P1Catalog.hit (by decide +kernel)) GroupArrows621ed0e1104705c3.lookup_dst (by decide +kernel) (by decide +kernel)
    (by decide +kernel) (by decide +kernel) (Renamed.localGeometry_of_leaves (by decide +kernel)) (Renamed.banRows_of_signatures (by decide +kernel))

theorem transfer : IndexedExclusion 2 (1,26) → IndexedExclusion 2 (1,120) := arrow.pull

end PolygonDissection.ExteriorPortWords.Search.GroupArrows621ed0e1104705c3.From2P1L120ToP1L26
#print axioms PolygonDissection.ExteriorPortWords.Search.GroupArrows621ed0e1104705c3.From2P1L120ToP1L26.transfer

namespace PolygonDissection.ExteriorPortWords.Search.GroupArrows621ed0e1104705c3.From2P1L130ToP1L26
open Renamed
set_option maxRecDepth 100000
set_option maxHeartbeats 0

private def sourceRecord : Record :=
  ⟨1,130,⟨#[⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,2,-6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,3,6⟩,⟨false,2,0⟩],[⟨0,1,0,0,false⟩,⟨1,2,0,0,false⟩,⟨2,3,0,1,false⟩,⟨3,4,0,1,false⟩,⟨4,5,0,2,false⟩,⟨5,0,0,2,false⟩,⟨7,8,1,3,false⟩,⟨8,9,1,3,false⟩,⟨9,10,1,4,false⟩,⟨10,11,1,5,false⟩,⟨11,12,1,5,false⟩,⟨12,7,1,6,false⟩,⟨15,3,2,7,false⟩,⟨6,15,2,7,true⟩,⟨3,6,2,7,true⟩,⟨8,11,3,8,false⟩,⟨13,8,3,8,true⟩,⟨11,13,3,8,true⟩],4⟩,
   []⟩
private def data : Renamed.Data := ⟨#[4,5,0,1,2,3,6,7,8,9,10,11,12,13,14,15],⟨#[4,5,0,1,2,3,6,7,8,9,10,11,12,14,13,15,16,17],#[2,3,4,5,0,1,6,7,8,9,10,11,12,14,13,15,16,17],#[false,false,false,false,false,false,false,false,false,false,false,false,true,true,true,false,false,false]⟩,#[(2,false),(0,false),(1,false),(3,false),(4,false),(5,false),(6,false),(7,false),(8,false),(9,false),(10,false)],#[.half,.anchor,(.cut 1),(.cut 3),(.cut 5),(.cut 7),(.cut 9),(.cut 11),(.cut 13)]⟩
private def inverse : Sites := #[2,3,4,5,0,1,6,7,8,9,10,11,12,13,14,15]

def arrow : ExclusionArrow 2 :=
  Renamed.graphArrow (src:=(1,130)) (dst:=(1,26)) (m:=sourceRecord.model)
    (t:=GroupArrows621ed0e1104705c3.destination.model) (d:=data) (w:=inverse)
    (Original2P1Catalog.hit (by decide +kernel)) GroupArrows621ed0e1104705c3.lookup_dst (by decide +kernel) (by decide +kernel)
    (by decide +kernel) (by decide +kernel) (Renamed.localGeometry_of_leaves (by decide +kernel)) (Renamed.banRows_of_signatures (by decide +kernel))

theorem transfer : IndexedExclusion 2 (1,26) → IndexedExclusion 2 (1,130) := arrow.pull

end PolygonDissection.ExteriorPortWords.Search.GroupArrows621ed0e1104705c3.From2P1L130ToP1L26
#print axioms PolygonDissection.ExteriorPortWords.Search.GroupArrows621ed0e1104705c3.From2P1L130ToP1L26.transfer

namespace PolygonDissection.ExteriorPortWords.Search.GroupArrows621ed0e1104705c3.From2P1L133ToP1L26
open Renamed
set_option maxRecDepth 100000
set_option maxHeartbeats 0

private def sourceRecord : Record :=
  ⟨1,133,⟨#[⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,2,-6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,3,6⟩,⟨false,2,0⟩],[⟨0,1,0,0,false⟩,⟨1,2,0,0,false⟩,⟨2,3,0,1,false⟩,⟨3,4,0,1,false⟩,⟨4,5,0,2,false⟩,⟨5,0,0,2,false⟩,⟨7,8,1,3,false⟩,⟨8,9,1,3,false⟩,⟨9,10,1,4,false⟩,⟨10,11,1,5,false⟩,⟨11,12,1,5,false⟩,⟨12,7,1,6,false⟩,⟨15,3,2,7,false⟩,⟨6,15,2,7,true⟩,⟨3,6,2,7,true⟩,⟨11,8,3,8,false⟩,⟨13,11,3,8,true⟩,⟨8,13,3,8,true⟩],4⟩,
   []⟩
private def data : Renamed.Data := ⟨#[4,5,0,1,2,3,6,7,8,9,10,11,12,13,14,15],⟨#[4,5,0,1,2,3,6,7,8,9,10,11,12,14,13,15,17,16],#[2,3,4,5,0,1,6,7,8,9,10,11,12,14,13,15,17,16],#[false,false,false,false,false,false,false,false,false,false,false,false,true,true,true,true,true,true]⟩,#[(2,false),(0,false),(1,false),(3,false),(4,false),(5,false),(6,false),(7,false),(8,false),(9,false),(10,false)],#[.half,.anchor,(.cut 1),(.cut 3),(.cut 5),(.cut 7),(.cut 9),(.cut 11),(.cut 13)]⟩
private def inverse : Sites := #[2,3,4,5,0,1,6,7,8,9,10,11,12,13,14,15]

def arrow : ExclusionArrow 2 :=
  Renamed.graphArrow (src:=(1,133)) (dst:=(1,26)) (m:=sourceRecord.model)
    (t:=GroupArrows621ed0e1104705c3.destination.model) (d:=data) (w:=inverse)
    (Original2P1Catalog.hit (by decide +kernel)) GroupArrows621ed0e1104705c3.lookup_dst (by decide +kernel) (by decide +kernel)
    (by decide +kernel) (by decide +kernel) (Renamed.localGeometry_of_leaves (by decide +kernel)) (Renamed.banRows_of_signatures (by decide +kernel))

theorem transfer : IndexedExclusion 2 (1,26) → IndexedExclusion 2 (1,133) := arrow.pull

end PolygonDissection.ExteriorPortWords.Search.GroupArrows621ed0e1104705c3.From2P1L133ToP1L26
#print axioms PolygonDissection.ExteriorPortWords.Search.GroupArrows621ed0e1104705c3.From2P1L133ToP1L26.transfer

namespace PolygonDissection.ExteriorPortWords.Search.GroupArrows621ed0e1104705c3.From2P1L143ToP1L26
open Renamed
set_option maxRecDepth 100000
set_option maxHeartbeats 0

private def sourceRecord : Record :=
  ⟨1,143,⟨#[⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,2,-6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,3,6⟩,⟨false,2,0⟩],[⟨0,1,0,0,false⟩,⟨1,2,0,0,false⟩,⟨2,3,0,1,false⟩,⟨3,4,0,1,false⟩,⟨4,5,0,2,false⟩,⟨5,0,0,2,false⟩,⟨7,8,1,3,false⟩,⟨8,9,1,3,false⟩,⟨9,10,1,4,false⟩,⟨10,11,1,5,false⟩,⟨11,12,1,5,false⟩,⟨12,7,1,6,false⟩,⟨15,5,2,7,false⟩,⟨6,15,2,7,true⟩,⟨5,6,2,7,true⟩,⟨8,11,3,8,false⟩,⟨13,8,3,8,true⟩,⟨11,13,3,8,true⟩],4⟩,
   []⟩
private def data : Renamed.Data := ⟨#[0,5,4,3,2,1,6,7,8,9,10,11,12,13,14,15],⟨#[5,4,3,2,1,0,6,7,8,9,10,11,12,14,13,15,16,17],#[5,4,3,2,1,0,6,7,8,9,10,11,12,14,13,15,16,17],#[true,true,true,true,true,true,false,false,false,false,false,false,true,true,true,false,false,false]⟩,#[(2,false),(1,false),(0,false),(3,false),(4,false),(5,false),(6,false),(7,false),(8,false),(9,false),(10,false)],#[.half,.anchor,(.cut 1),(.cut 3),(.cut 5),(.cut 7),(.cut 9),(.cut 11),(.cut 13)]⟩
private def inverse : Sites := #[0,5,4,3,2,1,6,7,8,9,10,11,12,13,14,15]

def arrow : ExclusionArrow 2 :=
  Renamed.graphArrow (src:=(1,143)) (dst:=(1,26)) (m:=sourceRecord.model)
    (t:=GroupArrows621ed0e1104705c3.destination.model) (d:=data) (w:=inverse)
    (Original2P1Catalog.hit (by decide +kernel)) GroupArrows621ed0e1104705c3.lookup_dst (by decide +kernel) (by decide +kernel)
    (by decide +kernel) (by decide +kernel) (Renamed.localGeometry_of_leaves (by decide +kernel)) (Renamed.banRows_of_signatures (by decide +kernel))

theorem transfer : IndexedExclusion 2 (1,26) → IndexedExclusion 2 (1,143) := arrow.pull

end PolygonDissection.ExteriorPortWords.Search.GroupArrows621ed0e1104705c3.From2P1L143ToP1L26
#print axioms PolygonDissection.ExteriorPortWords.Search.GroupArrows621ed0e1104705c3.From2P1L143ToP1L26.transfer

namespace PolygonDissection.ExteriorPortWords.Search.GroupArrows621ed0e1104705c3.From2P1L146ToP1L26
open Renamed
set_option maxRecDepth 100000
set_option maxHeartbeats 0

private def sourceRecord : Record :=
  ⟨1,146,⟨#[⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,2,-6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,3,6⟩,⟨false,2,0⟩],[⟨0,1,0,0,false⟩,⟨1,2,0,0,false⟩,⟨2,3,0,1,false⟩,⟨3,4,0,1,false⟩,⟨4,5,0,2,false⟩,⟨5,0,0,2,false⟩,⟨7,8,1,3,false⟩,⟨8,9,1,3,false⟩,⟨9,10,1,4,false⟩,⟨10,11,1,5,false⟩,⟨11,12,1,5,false⟩,⟨12,7,1,6,false⟩,⟨15,5,2,7,false⟩,⟨6,15,2,7,true⟩,⟨5,6,2,7,true⟩,⟨11,8,3,8,false⟩,⟨13,11,3,8,true⟩,⟨8,13,3,8,true⟩],4⟩,
   []⟩
private def data : Renamed.Data := ⟨#[0,5,4,3,2,1,6,7,8,9,10,11,12,13,14,15],⟨#[5,4,3,2,1,0,6,7,8,9,10,11,12,14,13,15,17,16],#[5,4,3,2,1,0,6,7,8,9,10,11,12,14,13,15,17,16],#[true,true,true,true,true,true,false,false,false,false,false,false,true,true,true,true,true,true]⟩,#[(2,false),(1,false),(0,false),(3,false),(4,false),(5,false),(6,false),(7,false),(8,false),(9,false),(10,false)],#[.half,.anchor,(.cut 1),(.cut 3),(.cut 5),(.cut 7),(.cut 9),(.cut 11),(.cut 13)]⟩
private def inverse : Sites := #[0,5,4,3,2,1,6,7,8,9,10,11,12,13,14,15]

def arrow : ExclusionArrow 2 :=
  Renamed.graphArrow (src:=(1,146)) (dst:=(1,26)) (m:=sourceRecord.model)
    (t:=GroupArrows621ed0e1104705c3.destination.model) (d:=data) (w:=inverse)
    (Original2P1Catalog.hit (by decide +kernel)) GroupArrows621ed0e1104705c3.lookup_dst (by decide +kernel) (by decide +kernel)
    (by decide +kernel) (by decide +kernel) (Renamed.localGeometry_of_leaves (by decide +kernel)) (Renamed.banRows_of_signatures (by decide +kernel))

theorem transfer : IndexedExclusion 2 (1,26) → IndexedExclusion 2 (1,146) := arrow.pull

end PolygonDissection.ExteriorPortWords.Search.GroupArrows621ed0e1104705c3.From2P1L146ToP1L26
#print axioms PolygonDissection.ExteriorPortWords.Search.GroupArrows621ed0e1104705c3.From2P1L146ToP1L26.transfer
