import PolygonDissection.ExteriorBanSignatures
import PolygonDissection.ExteriorIndexedArrow
import PolygonDissection.ExteriorLeafTransportCheck
import PolygonDissection.ExteriorOrbitParts.Original2P2Catalog
namespace PolygonDissection.ExteriorPortWords.Search.GroupArrowse1cd12ff0999f641
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def destination : Record :=
  ⟨2,15,⟨#[⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,2,-6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,1,3⟩,⟨true,3,12⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨false,2,0⟩,⟨true,2,0⟩],[⟨0,1,0,0,false⟩,⟨1,2,0,0,false⟩,⟨2,3,0,1,false⟩,⟨3,4,0,1,false⟩,⟨4,5,0,2,false⟩,⟨5,0,0,2,false⟩,⟨7,8,1,3,false⟩,⟨8,9,1,3,false⟩,⟨9,10,1,4,false⟩,⟨10,11,1,5,false⟩,⟨11,12,1,5,false⟩,⟨12,7,1,6,false⟩,⟨1,14,2,7,false⟩,⟨6,1,2,7,true⟩,⟨14,6,2,7,true⟩,⟨8,15,3,8,false⟩,⟨13,8,3,8,true⟩,⟨15,13,3,8,true⟩],4⟩,
   []⟩
theorem lookup_dst : lookup 2 2 15=some destination.model := Original2P2Catalog.hit (by decide +kernel)
end PolygonDissection.ExteriorPortWords.Search.GroupArrowse1cd12ff0999f641

namespace PolygonDissection.ExteriorPortWords.Search.GroupArrowse1cd12ff0999f641.From2P2L18ToP2L15
open Renamed
set_option maxRecDepth 100000
set_option maxHeartbeats 0

private def sourceRecord : Record :=
  ⟨2,18,⟨#[⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,2,-6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,1,3⟩,⟨true,3,12⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨false,2,0⟩,⟨true,2,0⟩],[⟨0,1,0,0,false⟩,⟨1,2,0,0,false⟩,⟨2,3,0,1,false⟩,⟨3,4,0,1,false⟩,⟨4,5,0,2,false⟩,⟨5,0,0,2,false⟩,⟨7,8,1,3,false⟩,⟨8,9,1,3,false⟩,⟨9,10,1,4,false⟩,⟨10,11,1,5,false⟩,⟨11,12,1,5,false⟩,⟨12,7,1,6,false⟩,⟨1,14,2,7,false⟩,⟨6,1,2,7,true⟩,⟨14,6,2,7,true⟩,⟨15,8,3,8,false⟩,⟨13,15,3,8,true⟩,⟨8,13,3,8,true⟩],4⟩,
   []⟩
private def data : Renamed.Data := ⟨#[0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15],⟨#[0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,17,16],#[0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,17,16],#[false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,true,true,true]⟩,#[(0,false),(1,false),(2,false),(3,false),(4,false),(5,false),(6,false),(7,false),(8,false),(9,false),(10,false)],#[.half,.anchor,(.cut 1),(.cut 3),(.cut 5),(.cut 7),(.cut 9),(.cut 11),(.cut 13)]⟩
private def inverse : Sites := #[0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15]

def arrow : ExclusionArrow 2 :=
  Renamed.graphArrow (src:=(2,18)) (dst:=(2,15)) (m:=sourceRecord.model)
    (t:=GroupArrowse1cd12ff0999f641.destination.model) (d:=data) (w:=inverse)
    (Original2P2Catalog.hit (by decide +kernel)) GroupArrowse1cd12ff0999f641.lookup_dst (by decide +kernel) (by decide +kernel)
    (by decide +kernel) (by decide +kernel) (Renamed.localGeometry_of_leaves (by decide +kernel)) (Renamed.banRows_of_signatures (by decide +kernel))

theorem transfer : IndexedExclusion 2 (2,15) → IndexedExclusion 2 (2,18) := arrow.pull

end PolygonDissection.ExteriorPortWords.Search.GroupArrowse1cd12ff0999f641.From2P2L18ToP2L15
#print axioms PolygonDissection.ExteriorPortWords.Search.GroupArrowse1cd12ff0999f641.From2P2L18ToP2L15.transfer

namespace PolygonDissection.ExteriorPortWords.Search.GroupArrowse1cd12ff0999f641.From2P2L36ToP2L15
open Renamed
set_option maxRecDepth 100000
set_option maxHeartbeats 0

private def sourceRecord : Record :=
  ⟨2,36,⟨#[⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,2,-6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,1,3⟩,⟨true,3,12⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨false,2,0⟩,⟨true,2,0⟩],[⟨0,1,0,0,false⟩,⟨1,2,0,0,false⟩,⟨2,3,0,1,false⟩,⟨3,4,0,1,false⟩,⟨4,5,0,2,false⟩,⟨5,0,0,2,false⟩,⟨7,8,1,3,false⟩,⟨8,9,1,3,false⟩,⟨9,10,1,4,false⟩,⟨10,11,1,5,false⟩,⟨11,12,1,5,false⟩,⟨12,7,1,6,false⟩,⟨3,14,2,7,false⟩,⟨6,3,2,7,true⟩,⟨14,6,2,7,true⟩,⟨8,15,3,8,false⟩,⟨13,8,3,8,true⟩,⟨15,13,3,8,true⟩],4⟩,
   []⟩
private def data : Renamed.Data := ⟨#[4,5,0,1,2,3,6,7,8,9,10,11,12,13,14,15],⟨#[4,5,0,1,2,3,6,7,8,9,10,11,12,13,14,15,16,17],#[2,3,4,5,0,1,6,7,8,9,10,11,12,13,14,15,16,17],#[false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false]⟩,#[(2,false),(0,false),(1,false),(3,false),(4,false),(5,false),(6,false),(7,false),(8,false),(9,false),(10,false)],#[.half,.anchor,(.cut 1),(.cut 3),(.cut 5),(.cut 7),(.cut 9),(.cut 11),(.cut 13)]⟩
private def inverse : Sites := #[2,3,4,5,0,1,6,7,8,9,10,11,12,13,14,15]

def arrow : ExclusionArrow 2 :=
  Renamed.graphArrow (src:=(2,36)) (dst:=(2,15)) (m:=sourceRecord.model)
    (t:=GroupArrowse1cd12ff0999f641.destination.model) (d:=data) (w:=inverse)
    (Original2P2Catalog.hit (by decide +kernel)) GroupArrowse1cd12ff0999f641.lookup_dst (by decide +kernel) (by decide +kernel)
    (by decide +kernel) (by decide +kernel) (Renamed.localGeometry_of_leaves (by decide +kernel)) (Renamed.banRows_of_signatures (by decide +kernel))

theorem transfer : IndexedExclusion 2 (2,15) → IndexedExclusion 2 (2,36) := arrow.pull

end PolygonDissection.ExteriorPortWords.Search.GroupArrowse1cd12ff0999f641.From2P2L36ToP2L15
#print axioms PolygonDissection.ExteriorPortWords.Search.GroupArrowse1cd12ff0999f641.From2P2L36ToP2L15.transfer

namespace PolygonDissection.ExteriorPortWords.Search.GroupArrowse1cd12ff0999f641.From2P2L39ToP2L15
open Renamed
set_option maxRecDepth 100000
set_option maxHeartbeats 0

private def sourceRecord : Record :=
  ⟨2,39,⟨#[⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,2,-6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,1,3⟩,⟨true,3,12⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨false,2,0⟩,⟨true,2,0⟩],[⟨0,1,0,0,false⟩,⟨1,2,0,0,false⟩,⟨2,3,0,1,false⟩,⟨3,4,0,1,false⟩,⟨4,5,0,2,false⟩,⟨5,0,0,2,false⟩,⟨7,8,1,3,false⟩,⟨8,9,1,3,false⟩,⟨9,10,1,4,false⟩,⟨10,11,1,5,false⟩,⟨11,12,1,5,false⟩,⟨12,7,1,6,false⟩,⟨3,14,2,7,false⟩,⟨6,3,2,7,true⟩,⟨14,6,2,7,true⟩,⟨15,8,3,8,false⟩,⟨13,15,3,8,true⟩,⟨8,13,3,8,true⟩],4⟩,
   []⟩
private def data : Renamed.Data := ⟨#[4,5,0,1,2,3,6,7,8,9,10,11,12,13,14,15],⟨#[4,5,0,1,2,3,6,7,8,9,10,11,12,13,14,15,17,16],#[2,3,4,5,0,1,6,7,8,9,10,11,12,13,14,15,17,16],#[false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,true,true,true]⟩,#[(2,false),(0,false),(1,false),(3,false),(4,false),(5,false),(6,false),(7,false),(8,false),(9,false),(10,false)],#[.half,.anchor,(.cut 1),(.cut 3),(.cut 5),(.cut 7),(.cut 9),(.cut 11),(.cut 13)]⟩
private def inverse : Sites := #[2,3,4,5,0,1,6,7,8,9,10,11,12,13,14,15]

def arrow : ExclusionArrow 2 :=
  Renamed.graphArrow (src:=(2,39)) (dst:=(2,15)) (m:=sourceRecord.model)
    (t:=GroupArrowse1cd12ff0999f641.destination.model) (d:=data) (w:=inverse)
    (Original2P2Catalog.hit (by decide +kernel)) GroupArrowse1cd12ff0999f641.lookup_dst (by decide +kernel) (by decide +kernel)
    (by decide +kernel) (by decide +kernel) (Renamed.localGeometry_of_leaves (by decide +kernel)) (Renamed.banRows_of_signatures (by decide +kernel))

theorem transfer : IndexedExclusion 2 (2,15) → IndexedExclusion 2 (2,39) := arrow.pull

end PolygonDissection.ExteriorPortWords.Search.GroupArrowse1cd12ff0999f641.From2P2L39ToP2L15
#print axioms PolygonDissection.ExteriorPortWords.Search.GroupArrowse1cd12ff0999f641.From2P2L39ToP2L15.transfer

namespace PolygonDissection.ExteriorPortWords.Search.GroupArrowse1cd12ff0999f641.From2P2L57ToP2L15
open Renamed
set_option maxRecDepth 100000
set_option maxHeartbeats 0

private def sourceRecord : Record :=
  ⟨2,57,⟨#[⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,2,-6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,1,3⟩,⟨true,3,12⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨false,2,0⟩,⟨true,2,0⟩],[⟨0,1,0,0,false⟩,⟨1,2,0,0,false⟩,⟨2,3,0,1,false⟩,⟨3,4,0,1,false⟩,⟨4,5,0,2,false⟩,⟨5,0,0,2,false⟩,⟨7,8,1,3,false⟩,⟨8,9,1,3,false⟩,⟨9,10,1,4,false⟩,⟨10,11,1,5,false⟩,⟨11,12,1,5,false⟩,⟨12,7,1,6,false⟩,⟨5,14,2,7,false⟩,⟨6,5,2,7,true⟩,⟨14,6,2,7,true⟩,⟨8,15,3,8,false⟩,⟨13,8,3,8,true⟩,⟨15,13,3,8,true⟩],4⟩,
   []⟩
private def data : Renamed.Data := ⟨#[0,5,4,3,2,1,6,7,8,9,10,11,12,13,14,15],⟨#[5,4,3,2,1,0,6,7,8,9,10,11,12,13,14,15,16,17],#[5,4,3,2,1,0,6,7,8,9,10,11,12,13,14,15,16,17],#[true,true,true,true,true,true,false,false,false,false,false,false,false,false,false,false,false,false]⟩,#[(2,false),(1,false),(0,false),(3,false),(4,false),(5,false),(6,false),(7,false),(8,false),(9,false),(10,false)],#[.half,.anchor,(.cut 1),(.cut 3),(.cut 5),(.cut 7),(.cut 9),(.cut 11),(.cut 13)]⟩
private def inverse : Sites := #[0,5,4,3,2,1,6,7,8,9,10,11,12,13,14,15]

def arrow : ExclusionArrow 2 :=
  Renamed.graphArrow (src:=(2,57)) (dst:=(2,15)) (m:=sourceRecord.model)
    (t:=GroupArrowse1cd12ff0999f641.destination.model) (d:=data) (w:=inverse)
    (Original2P2Catalog.hit (by decide +kernel)) GroupArrowse1cd12ff0999f641.lookup_dst (by decide +kernel) (by decide +kernel)
    (by decide +kernel) (by decide +kernel) (Renamed.localGeometry_of_leaves (by decide +kernel)) (Renamed.banRows_of_signatures (by decide +kernel))

theorem transfer : IndexedExclusion 2 (2,15) → IndexedExclusion 2 (2,57) := arrow.pull

end PolygonDissection.ExteriorPortWords.Search.GroupArrowse1cd12ff0999f641.From2P2L57ToP2L15
#print axioms PolygonDissection.ExteriorPortWords.Search.GroupArrowse1cd12ff0999f641.From2P2L57ToP2L15.transfer

namespace PolygonDissection.ExteriorPortWords.Search.GroupArrowse1cd12ff0999f641.From2P2L60ToP2L15
open Renamed
set_option maxRecDepth 100000
set_option maxHeartbeats 0

private def sourceRecord : Record :=
  ⟨2,60,⟨#[⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,2,-6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,1,3⟩,⟨true,3,12⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨false,2,0⟩,⟨true,2,0⟩],[⟨0,1,0,0,false⟩,⟨1,2,0,0,false⟩,⟨2,3,0,1,false⟩,⟨3,4,0,1,false⟩,⟨4,5,0,2,false⟩,⟨5,0,0,2,false⟩,⟨7,8,1,3,false⟩,⟨8,9,1,3,false⟩,⟨9,10,1,4,false⟩,⟨10,11,1,5,false⟩,⟨11,12,1,5,false⟩,⟨12,7,1,6,false⟩,⟨5,14,2,7,false⟩,⟨6,5,2,7,true⟩,⟨14,6,2,7,true⟩,⟨15,8,3,8,false⟩,⟨13,15,3,8,true⟩,⟨8,13,3,8,true⟩],4⟩,
   []⟩
private def data : Renamed.Data := ⟨#[0,5,4,3,2,1,6,7,8,9,10,11,12,13,14,15],⟨#[5,4,3,2,1,0,6,7,8,9,10,11,12,13,14,15,17,16],#[5,4,3,2,1,0,6,7,8,9,10,11,12,13,14,15,17,16],#[true,true,true,true,true,true,false,false,false,false,false,false,false,false,false,true,true,true]⟩,#[(2,false),(1,false),(0,false),(3,false),(4,false),(5,false),(6,false),(7,false),(8,false),(9,false),(10,false)],#[.half,.anchor,(.cut 1),(.cut 3),(.cut 5),(.cut 7),(.cut 9),(.cut 11),(.cut 13)]⟩
private def inverse : Sites := #[0,5,4,3,2,1,6,7,8,9,10,11,12,13,14,15]

def arrow : ExclusionArrow 2 :=
  Renamed.graphArrow (src:=(2,60)) (dst:=(2,15)) (m:=sourceRecord.model)
    (t:=GroupArrowse1cd12ff0999f641.destination.model) (d:=data) (w:=inverse)
    (Original2P2Catalog.hit (by decide +kernel)) GroupArrowse1cd12ff0999f641.lookup_dst (by decide +kernel) (by decide +kernel)
    (by decide +kernel) (by decide +kernel) (Renamed.localGeometry_of_leaves (by decide +kernel)) (Renamed.banRows_of_signatures (by decide +kernel))

theorem transfer : IndexedExclusion 2 (2,15) → IndexedExclusion 2 (2,60) := arrow.pull

end PolygonDissection.ExteriorPortWords.Search.GroupArrowse1cd12ff0999f641.From2P2L60ToP2L15
#print axioms PolygonDissection.ExteriorPortWords.Search.GroupArrowse1cd12ff0999f641.From2P2L60ToP2L15.transfer

namespace PolygonDissection.ExteriorPortWords.Search.GroupArrowse1cd12ff0999f641.From2P2L64ToP2L15
open Renamed
set_option maxRecDepth 100000
set_option maxHeartbeats 0

private def sourceRecord : Record :=
  ⟨2,64,⟨#[⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,2,-6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,1,3⟩,⟨true,3,12⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨false,2,0⟩,⟨true,2,0⟩],[⟨0,1,0,0,false⟩,⟨1,2,0,0,false⟩,⟨2,3,0,1,false⟩,⟨3,4,0,1,false⟩,⟨4,5,0,2,false⟩,⟨5,0,0,2,false⟩,⟨7,8,1,3,false⟩,⟨8,9,1,3,false⟩,⟨9,10,1,4,false⟩,⟨10,11,1,5,false⟩,⟨11,12,1,5,false⟩,⟨12,7,1,6,false⟩,⟨14,1,2,7,false⟩,⟨6,14,2,7,true⟩,⟨1,6,2,7,true⟩,⟨8,15,3,8,false⟩,⟨13,8,3,8,true⟩,⟨15,13,3,8,true⟩],4⟩,
   []⟩
private def data : Renamed.Data := ⟨#[0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15],⟨#[0,1,2,3,4,5,6,7,8,9,10,11,12,14,13,15,16,17],#[0,1,2,3,4,5,6,7,8,9,10,11,12,14,13,15,16,17],#[false,false,false,false,false,false,false,false,false,false,false,false,true,true,true,false,false,false]⟩,#[(0,false),(1,false),(2,false),(3,false),(4,false),(5,false),(6,false),(7,false),(8,false),(9,false),(10,false)],#[.half,.anchor,(.cut 1),(.cut 3),(.cut 5),(.cut 7),(.cut 9),(.cut 11),(.cut 13)]⟩
private def inverse : Sites := #[0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15]

def arrow : ExclusionArrow 2 :=
  Renamed.graphArrow (src:=(2,64)) (dst:=(2,15)) (m:=sourceRecord.model)
    (t:=GroupArrowse1cd12ff0999f641.destination.model) (d:=data) (w:=inverse)
    (Original2P2Catalog.hit (by decide +kernel)) GroupArrowse1cd12ff0999f641.lookup_dst (by decide +kernel) (by decide +kernel)
    (by decide +kernel) (by decide +kernel) (Renamed.localGeometry_of_leaves (by decide +kernel)) (Renamed.banRows_of_signatures (by decide +kernel))

theorem transfer : IndexedExclusion 2 (2,15) → IndexedExclusion 2 (2,64) := arrow.pull

end PolygonDissection.ExteriorPortWords.Search.GroupArrowse1cd12ff0999f641.From2P2L64ToP2L15
#print axioms PolygonDissection.ExteriorPortWords.Search.GroupArrowse1cd12ff0999f641.From2P2L64ToP2L15.transfer

namespace PolygonDissection.ExteriorPortWords.Search.GroupArrowse1cd12ff0999f641.From2P2L67ToP2L15
open Renamed
set_option maxRecDepth 100000
set_option maxHeartbeats 0

private def sourceRecord : Record :=
  ⟨2,67,⟨#[⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,2,-6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,1,3⟩,⟨true,3,12⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨false,2,0⟩,⟨true,2,0⟩],[⟨0,1,0,0,false⟩,⟨1,2,0,0,false⟩,⟨2,3,0,1,false⟩,⟨3,4,0,1,false⟩,⟨4,5,0,2,false⟩,⟨5,0,0,2,false⟩,⟨7,8,1,3,false⟩,⟨8,9,1,3,false⟩,⟨9,10,1,4,false⟩,⟨10,11,1,5,false⟩,⟨11,12,1,5,false⟩,⟨12,7,1,6,false⟩,⟨14,1,2,7,false⟩,⟨6,14,2,7,true⟩,⟨1,6,2,7,true⟩,⟨15,8,3,8,false⟩,⟨13,15,3,8,true⟩,⟨8,13,3,8,true⟩],4⟩,
   []⟩
private def data : Renamed.Data := ⟨#[0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15],⟨#[0,1,2,3,4,5,6,7,8,9,10,11,12,14,13,15,17,16],#[0,1,2,3,4,5,6,7,8,9,10,11,12,14,13,15,17,16],#[false,false,false,false,false,false,false,false,false,false,false,false,true,true,true,true,true,true]⟩,#[(0,false),(1,false),(2,false),(3,false),(4,false),(5,false),(6,false),(7,false),(8,false),(9,false),(10,false)],#[.half,.anchor,(.cut 1),(.cut 3),(.cut 5),(.cut 7),(.cut 9),(.cut 11),(.cut 13)]⟩
private def inverse : Sites := #[0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15]

def arrow : ExclusionArrow 2 :=
  Renamed.graphArrow (src:=(2,67)) (dst:=(2,15)) (m:=sourceRecord.model)
    (t:=GroupArrowse1cd12ff0999f641.destination.model) (d:=data) (w:=inverse)
    (Original2P2Catalog.hit (by decide +kernel)) GroupArrowse1cd12ff0999f641.lookup_dst (by decide +kernel) (by decide +kernel)
    (by decide +kernel) (by decide +kernel) (Renamed.localGeometry_of_leaves (by decide +kernel)) (Renamed.banRows_of_signatures (by decide +kernel))

theorem transfer : IndexedExclusion 2 (2,15) → IndexedExclusion 2 (2,67) := arrow.pull

end PolygonDissection.ExteriorPortWords.Search.GroupArrowse1cd12ff0999f641.From2P2L67ToP2L15
#print axioms PolygonDissection.ExteriorPortWords.Search.GroupArrowse1cd12ff0999f641.From2P2L67ToP2L15.transfer

namespace PolygonDissection.ExteriorPortWords.Search.GroupArrowse1cd12ff0999f641.From2P2L71ToP2L15
open Renamed
set_option maxRecDepth 100000
set_option maxHeartbeats 0

private def sourceRecord : Record :=
  ⟨2,71,⟨#[⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,2,-6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,1,3⟩,⟨true,3,12⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨false,2,0⟩,⟨true,2,0⟩],[⟨0,1,0,0,false⟩,⟨1,2,0,0,false⟩,⟨2,3,0,1,false⟩,⟨3,4,0,1,false⟩,⟨4,5,0,2,false⟩,⟨5,0,0,2,false⟩,⟨7,8,1,3,false⟩,⟨8,9,1,3,false⟩,⟨9,10,1,4,false⟩,⟨10,11,1,5,false⟩,⟨11,12,1,5,false⟩,⟨12,7,1,6,false⟩,⟨14,3,2,7,false⟩,⟨6,14,2,7,true⟩,⟨3,6,2,7,true⟩,⟨8,15,3,8,false⟩,⟨13,8,3,8,true⟩,⟨15,13,3,8,true⟩],4⟩,
   []⟩
private def data : Renamed.Data := ⟨#[4,5,0,1,2,3,6,7,8,9,10,11,12,13,14,15],⟨#[4,5,0,1,2,3,6,7,8,9,10,11,12,14,13,15,16,17],#[2,3,4,5,0,1,6,7,8,9,10,11,12,14,13,15,16,17],#[false,false,false,false,false,false,false,false,false,false,false,false,true,true,true,false,false,false]⟩,#[(2,false),(0,false),(1,false),(3,false),(4,false),(5,false),(6,false),(7,false),(8,false),(9,false),(10,false)],#[.half,.anchor,(.cut 1),(.cut 3),(.cut 5),(.cut 7),(.cut 9),(.cut 11),(.cut 13)]⟩
private def inverse : Sites := #[2,3,4,5,0,1,6,7,8,9,10,11,12,13,14,15]

def arrow : ExclusionArrow 2 :=
  Renamed.graphArrow (src:=(2,71)) (dst:=(2,15)) (m:=sourceRecord.model)
    (t:=GroupArrowse1cd12ff0999f641.destination.model) (d:=data) (w:=inverse)
    (Original2P2Catalog.hit (by decide +kernel)) GroupArrowse1cd12ff0999f641.lookup_dst (by decide +kernel) (by decide +kernel)
    (by decide +kernel) (by decide +kernel) (Renamed.localGeometry_of_leaves (by decide +kernel)) (Renamed.banRows_of_signatures (by decide +kernel))

theorem transfer : IndexedExclusion 2 (2,15) → IndexedExclusion 2 (2,71) := arrow.pull

end PolygonDissection.ExteriorPortWords.Search.GroupArrowse1cd12ff0999f641.From2P2L71ToP2L15
#print axioms PolygonDissection.ExteriorPortWords.Search.GroupArrowse1cd12ff0999f641.From2P2L71ToP2L15.transfer

namespace PolygonDissection.ExteriorPortWords.Search.GroupArrowse1cd12ff0999f641.From2P2L74ToP2L15
open Renamed
set_option maxRecDepth 100000
set_option maxHeartbeats 0

private def sourceRecord : Record :=
  ⟨2,74,⟨#[⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,2,-6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,1,3⟩,⟨true,3,12⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨false,2,0⟩,⟨true,2,0⟩],[⟨0,1,0,0,false⟩,⟨1,2,0,0,false⟩,⟨2,3,0,1,false⟩,⟨3,4,0,1,false⟩,⟨4,5,0,2,false⟩,⟨5,0,0,2,false⟩,⟨7,8,1,3,false⟩,⟨8,9,1,3,false⟩,⟨9,10,1,4,false⟩,⟨10,11,1,5,false⟩,⟨11,12,1,5,false⟩,⟨12,7,1,6,false⟩,⟨14,3,2,7,false⟩,⟨6,14,2,7,true⟩,⟨3,6,2,7,true⟩,⟨15,8,3,8,false⟩,⟨13,15,3,8,true⟩,⟨8,13,3,8,true⟩],4⟩,
   []⟩
private def data : Renamed.Data := ⟨#[4,5,0,1,2,3,6,7,8,9,10,11,12,13,14,15],⟨#[4,5,0,1,2,3,6,7,8,9,10,11,12,14,13,15,17,16],#[2,3,4,5,0,1,6,7,8,9,10,11,12,14,13,15,17,16],#[false,false,false,false,false,false,false,false,false,false,false,false,true,true,true,true,true,true]⟩,#[(2,false),(0,false),(1,false),(3,false),(4,false),(5,false),(6,false),(7,false),(8,false),(9,false),(10,false)],#[.half,.anchor,(.cut 1),(.cut 3),(.cut 5),(.cut 7),(.cut 9),(.cut 11),(.cut 13)]⟩
private def inverse : Sites := #[2,3,4,5,0,1,6,7,8,9,10,11,12,13,14,15]

def arrow : ExclusionArrow 2 :=
  Renamed.graphArrow (src:=(2,74)) (dst:=(2,15)) (m:=sourceRecord.model)
    (t:=GroupArrowse1cd12ff0999f641.destination.model) (d:=data) (w:=inverse)
    (Original2P2Catalog.hit (by decide +kernel)) GroupArrowse1cd12ff0999f641.lookup_dst (by decide +kernel) (by decide +kernel)
    (by decide +kernel) (by decide +kernel) (Renamed.localGeometry_of_leaves (by decide +kernel)) (Renamed.banRows_of_signatures (by decide +kernel))

theorem transfer : IndexedExclusion 2 (2,15) → IndexedExclusion 2 (2,74) := arrow.pull

end PolygonDissection.ExteriorPortWords.Search.GroupArrowse1cd12ff0999f641.From2P2L74ToP2L15
#print axioms PolygonDissection.ExteriorPortWords.Search.GroupArrowse1cd12ff0999f641.From2P2L74ToP2L15.transfer

namespace PolygonDissection.ExteriorPortWords.Search.GroupArrowse1cd12ff0999f641.From2P2L78ToP2L15
open Renamed
set_option maxRecDepth 100000
set_option maxHeartbeats 0

private def sourceRecord : Record :=
  ⟨2,78,⟨#[⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,2,-6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,1,3⟩,⟨true,3,12⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨false,2,0⟩,⟨true,2,0⟩],[⟨0,1,0,0,false⟩,⟨1,2,0,0,false⟩,⟨2,3,0,1,false⟩,⟨3,4,0,1,false⟩,⟨4,5,0,2,false⟩,⟨5,0,0,2,false⟩,⟨7,8,1,3,false⟩,⟨8,9,1,3,false⟩,⟨9,10,1,4,false⟩,⟨10,11,1,5,false⟩,⟨11,12,1,5,false⟩,⟨12,7,1,6,false⟩,⟨14,5,2,7,false⟩,⟨6,14,2,7,true⟩,⟨5,6,2,7,true⟩,⟨8,15,3,8,false⟩,⟨13,8,3,8,true⟩,⟨15,13,3,8,true⟩],4⟩,
   []⟩
private def data : Renamed.Data := ⟨#[0,5,4,3,2,1,6,7,8,9,10,11,12,13,14,15],⟨#[5,4,3,2,1,0,6,7,8,9,10,11,12,14,13,15,16,17],#[5,4,3,2,1,0,6,7,8,9,10,11,12,14,13,15,16,17],#[true,true,true,true,true,true,false,false,false,false,false,false,true,true,true,false,false,false]⟩,#[(2,false),(1,false),(0,false),(3,false),(4,false),(5,false),(6,false),(7,false),(8,false),(9,false),(10,false)],#[.half,.anchor,(.cut 1),(.cut 3),(.cut 5),(.cut 7),(.cut 9),(.cut 11),(.cut 13)]⟩
private def inverse : Sites := #[0,5,4,3,2,1,6,7,8,9,10,11,12,13,14,15]

def arrow : ExclusionArrow 2 :=
  Renamed.graphArrow (src:=(2,78)) (dst:=(2,15)) (m:=sourceRecord.model)
    (t:=GroupArrowse1cd12ff0999f641.destination.model) (d:=data) (w:=inverse)
    (Original2P2Catalog.hit (by decide +kernel)) GroupArrowse1cd12ff0999f641.lookup_dst (by decide +kernel) (by decide +kernel)
    (by decide +kernel) (by decide +kernel) (Renamed.localGeometry_of_leaves (by decide +kernel)) (Renamed.banRows_of_signatures (by decide +kernel))

theorem transfer : IndexedExclusion 2 (2,15) → IndexedExclusion 2 (2,78) := arrow.pull

end PolygonDissection.ExteriorPortWords.Search.GroupArrowse1cd12ff0999f641.From2P2L78ToP2L15
#print axioms PolygonDissection.ExteriorPortWords.Search.GroupArrowse1cd12ff0999f641.From2P2L78ToP2L15.transfer

namespace PolygonDissection.ExteriorPortWords.Search.GroupArrowse1cd12ff0999f641.From2P2L81ToP2L15
open Renamed
set_option maxRecDepth 100000
set_option maxHeartbeats 0

private def sourceRecord : Record :=
  ⟨2,81,⟨#[⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,2,-6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,1,3⟩,⟨true,3,12⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨false,2,0⟩,⟨true,2,0⟩],[⟨0,1,0,0,false⟩,⟨1,2,0,0,false⟩,⟨2,3,0,1,false⟩,⟨3,4,0,1,false⟩,⟨4,5,0,2,false⟩,⟨5,0,0,2,false⟩,⟨7,8,1,3,false⟩,⟨8,9,1,3,false⟩,⟨9,10,1,4,false⟩,⟨10,11,1,5,false⟩,⟨11,12,1,5,false⟩,⟨12,7,1,6,false⟩,⟨14,5,2,7,false⟩,⟨6,14,2,7,true⟩,⟨5,6,2,7,true⟩,⟨15,8,3,8,false⟩,⟨13,15,3,8,true⟩,⟨8,13,3,8,true⟩],4⟩,
   []⟩
private def data : Renamed.Data := ⟨#[0,5,4,3,2,1,6,7,8,9,10,11,12,13,14,15],⟨#[5,4,3,2,1,0,6,7,8,9,10,11,12,14,13,15,17,16],#[5,4,3,2,1,0,6,7,8,9,10,11,12,14,13,15,17,16],#[true,true,true,true,true,true,false,false,false,false,false,false,true,true,true,true,true,true]⟩,#[(2,false),(1,false),(0,false),(3,false),(4,false),(5,false),(6,false),(7,false),(8,false),(9,false),(10,false)],#[.half,.anchor,(.cut 1),(.cut 3),(.cut 5),(.cut 7),(.cut 9),(.cut 11),(.cut 13)]⟩
private def inverse : Sites := #[0,5,4,3,2,1,6,7,8,9,10,11,12,13,14,15]

def arrow : ExclusionArrow 2 :=
  Renamed.graphArrow (src:=(2,81)) (dst:=(2,15)) (m:=sourceRecord.model)
    (t:=GroupArrowse1cd12ff0999f641.destination.model) (d:=data) (w:=inverse)
    (Original2P2Catalog.hit (by decide +kernel)) GroupArrowse1cd12ff0999f641.lookup_dst (by decide +kernel) (by decide +kernel)
    (by decide +kernel) (by decide +kernel) (Renamed.localGeometry_of_leaves (by decide +kernel)) (Renamed.banRows_of_signatures (by decide +kernel))

theorem transfer : IndexedExclusion 2 (2,15) → IndexedExclusion 2 (2,81) := arrow.pull

end PolygonDissection.ExteriorPortWords.Search.GroupArrowse1cd12ff0999f641.From2P2L81ToP2L15
#print axioms PolygonDissection.ExteriorPortWords.Search.GroupArrowse1cd12ff0999f641.From2P2L81ToP2L15.transfer
