import PolygonDissection.ExteriorBanSignatures
import PolygonDissection.ExteriorIndexedArrow
import PolygonDissection.ExteriorLeafTransportCheck
import PolygonDissection.ExteriorOrbitParts.Original2P1Catalog
namespace PolygonDissection.ExteriorPortWords.Search.GroupArrowsfa4f40d2eef2122d
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def destination : Record :=
  ⟨1,12,⟨#[⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,2,-6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,3,6⟩,⟨true,2,0⟩,⟨true,2,0⟩],[⟨0,1,0,0,false⟩,⟨1,2,0,0,false⟩,⟨2,3,0,1,false⟩,⟨3,4,0,1,false⟩,⟨4,5,0,2,false⟩,⟨5,0,0,2,false⟩,⟨7,8,1,3,false⟩,⟨8,9,1,3,false⟩,⟨9,10,1,4,false⟩,⟨10,11,1,5,false⟩,⟨11,12,1,5,false⟩,⟨12,7,1,6,false⟩,⟨1,3,2,7,false⟩,⟨6,1,2,7,true⟩,⟨3,6,2,7,true⟩,⟨15,16,3,8,false⟩,⟨13,15,3,8,true⟩,⟨16,13,3,8,true⟩],4⟩,
   []⟩
theorem lookup_dst : lookup 2 1 12=some destination.model := Original2P1Catalog.hit (by decide +kernel)
end PolygonDissection.ExteriorPortWords.Search.GroupArrowsfa4f40d2eef2122d

namespace PolygonDissection.ExteriorPortWords.Search.GroupArrowsfa4f40d2eef2122d.From2P1L25ToP1L12
open Renamed
set_option maxRecDepth 100000
set_option maxHeartbeats 0

private def sourceRecord : Record :=
  ⟨1,25,⟨#[⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,2,-6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,3,6⟩,⟨true,2,0⟩,⟨true,2,0⟩],[⟨0,1,0,0,false⟩,⟨1,2,0,0,false⟩,⟨2,3,0,1,false⟩,⟨3,4,0,1,false⟩,⟨4,5,0,2,false⟩,⟨5,0,0,2,false⟩,⟨7,8,1,3,false⟩,⟨8,9,1,3,false⟩,⟨9,10,1,4,false⟩,⟨10,11,1,5,false⟩,⟨11,12,1,5,false⟩,⟨12,7,1,6,false⟩,⟨1,5,2,7,false⟩,⟨6,1,2,7,true⟩,⟨5,6,2,7,true⟩,⟨15,16,3,8,false⟩,⟨13,15,3,8,true⟩,⟨16,13,3,8,true⟩],4⟩,
   []⟩
private def data : Renamed.Data := ⟨#[2,3,4,5,0,1,6,7,8,9,10,11,12,13,14,15,16],⟨#[2,3,4,5,0,1,6,7,8,9,10,11,12,14,13,15,16,17],#[4,5,0,1,2,3,6,7,8,9,10,11,12,14,13,15,16,17],#[false,false,false,false,false,false,false,false,false,false,false,false,true,true,true,false,false,false]⟩,#[(1,false),(2,false),(0,false),(3,false),(4,false),(5,false),(6,false),(7,false),(8,false),(9,false),(10,false)],#[.half,.anchor,(.cut 1),(.cut 3),(.cut 5),(.cut 7),(.cut 9),(.cut 11),(.cut 13)]⟩
private def inverse : Sites := #[4,5,0,1,2,3,6,7,8,9,10,11,12,13,14,15,16]

def arrow : ExclusionArrow 2 :=
  Renamed.graphArrow (src:=(1,25)) (dst:=(1,12)) (m:=sourceRecord.model)
    (t:=GroupArrowsfa4f40d2eef2122d.destination.model) (d:=data) (w:=inverse)
    (Original2P1Catalog.hit (by decide +kernel)) GroupArrowsfa4f40d2eef2122d.lookup_dst (by decide +kernel) (by decide +kernel)
    (by decide +kernel) (by decide +kernel) (Renamed.localGeometry_of_leaves (by decide +kernel)) (Renamed.banRows_of_signatures (by decide +kernel))

theorem transfer : IndexedExclusion 2 (1,12) → IndexedExclusion 2 (1,25) := arrow.pull

end PolygonDissection.ExteriorPortWords.Search.GroupArrowsfa4f40d2eef2122d.From2P1L25ToP1L12
#print axioms PolygonDissection.ExteriorPortWords.Search.GroupArrowsfa4f40d2eef2122d.From2P1L25ToP1L12.transfer

namespace PolygonDissection.ExteriorPortWords.Search.GroupArrowsfa4f40d2eef2122d.From2P1L51ToP1L12
open Renamed
set_option maxRecDepth 100000
set_option maxHeartbeats 0

private def sourceRecord : Record :=
  ⟨1,51,⟨#[⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,2,-6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,3,6⟩,⟨true,2,0⟩,⟨true,2,0⟩],[⟨0,1,0,0,false⟩,⟨1,2,0,0,false⟩,⟨2,3,0,1,false⟩,⟨3,4,0,1,false⟩,⟨4,5,0,2,false⟩,⟨5,0,0,2,false⟩,⟨7,8,1,3,false⟩,⟨8,9,1,3,false⟩,⟨9,10,1,4,false⟩,⟨10,11,1,5,false⟩,⟨11,12,1,5,false⟩,⟨12,7,1,6,false⟩,⟨3,1,2,7,false⟩,⟨6,3,2,7,true⟩,⟨1,6,2,7,true⟩,⟨15,16,3,8,false⟩,⟨13,15,3,8,true⟩,⟨16,13,3,8,true⟩],4⟩,
   []⟩
private def data : Renamed.Data := ⟨#[0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16],⟨#[0,1,2,3,4,5,6,7,8,9,10,11,12,14,13,15,16,17],#[0,1,2,3,4,5,6,7,8,9,10,11,12,14,13,15,16,17],#[false,false,false,false,false,false,false,false,false,false,false,false,true,true,true,false,false,false]⟩,#[(0,false),(1,false),(2,false),(3,false),(4,false),(5,false),(6,false),(7,false),(8,false),(9,false),(10,false)],#[.half,.anchor,(.cut 1),(.cut 3),(.cut 5),(.cut 7),(.cut 9),(.cut 11),(.cut 13)]⟩
private def inverse : Sites := #[0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16]

def arrow : ExclusionArrow 2 :=
  Renamed.graphArrow (src:=(1,51)) (dst:=(1,12)) (m:=sourceRecord.model)
    (t:=GroupArrowsfa4f40d2eef2122d.destination.model) (d:=data) (w:=inverse)
    (Original2P1Catalog.hit (by decide +kernel)) GroupArrowsfa4f40d2eef2122d.lookup_dst (by decide +kernel) (by decide +kernel)
    (by decide +kernel) (by decide +kernel) (Renamed.localGeometry_of_leaves (by decide +kernel)) (Renamed.banRows_of_signatures (by decide +kernel))

theorem transfer : IndexedExclusion 2 (1,12) → IndexedExclusion 2 (1,51) := arrow.pull

end PolygonDissection.ExteriorPortWords.Search.GroupArrowsfa4f40d2eef2122d.From2P1L51ToP1L12
#print axioms PolygonDissection.ExteriorPortWords.Search.GroupArrowsfa4f40d2eef2122d.From2P1L51ToP1L12.transfer

namespace PolygonDissection.ExteriorPortWords.Search.GroupArrowsfa4f40d2eef2122d.From2P1L64ToP1L12
open Renamed
set_option maxRecDepth 100000
set_option maxHeartbeats 0

private def sourceRecord : Record :=
  ⟨1,64,⟨#[⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,2,-6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,3,6⟩,⟨true,2,0⟩,⟨true,2,0⟩],[⟨0,1,0,0,false⟩,⟨1,2,0,0,false⟩,⟨2,3,0,1,false⟩,⟨3,4,0,1,false⟩,⟨4,5,0,2,false⟩,⟨5,0,0,2,false⟩,⟨7,8,1,3,false⟩,⟨8,9,1,3,false⟩,⟨9,10,1,4,false⟩,⟨10,11,1,5,false⟩,⟨11,12,1,5,false⟩,⟨12,7,1,6,false⟩,⟨3,5,2,7,false⟩,⟨6,3,2,7,true⟩,⟨5,6,2,7,true⟩,⟨15,16,3,8,false⟩,⟨13,15,3,8,true⟩,⟨16,13,3,8,true⟩],4⟩,
   []⟩
private def data : Renamed.Data := ⟨#[0,5,4,3,2,1,6,7,8,9,10,11,12,13,14,15,16],⟨#[5,4,3,2,1,0,6,7,8,9,10,11,12,14,13,15,16,17],#[5,4,3,2,1,0,6,7,8,9,10,11,12,14,13,15,16,17],#[true,true,true,true,true,true,false,false,false,false,false,false,true,true,true,false,false,false]⟩,#[(2,false),(1,false),(0,false),(3,false),(4,false),(5,false),(6,false),(7,false),(8,false),(9,false),(10,false)],#[.half,.anchor,(.cut 1),(.cut 3),(.cut 5),(.cut 7),(.cut 9),(.cut 11),(.cut 13)]⟩
private def inverse : Sites := #[0,5,4,3,2,1,6,7,8,9,10,11,12,13,14,15,16]

def arrow : ExclusionArrow 2 :=
  Renamed.graphArrow (src:=(1,64)) (dst:=(1,12)) (m:=sourceRecord.model)
    (t:=GroupArrowsfa4f40d2eef2122d.destination.model) (d:=data) (w:=inverse)
    (Original2P1Catalog.hit (by decide +kernel)) GroupArrowsfa4f40d2eef2122d.lookup_dst (by decide +kernel) (by decide +kernel)
    (by decide +kernel) (by decide +kernel) (Renamed.localGeometry_of_leaves (by decide +kernel)) (Renamed.banRows_of_signatures (by decide +kernel))

theorem transfer : IndexedExclusion 2 (1,12) → IndexedExclusion 2 (1,64) := arrow.pull

end PolygonDissection.ExteriorPortWords.Search.GroupArrowsfa4f40d2eef2122d.From2P1L64ToP1L12
#print axioms PolygonDissection.ExteriorPortWords.Search.GroupArrowsfa4f40d2eef2122d.From2P1L64ToP1L12.transfer

namespace PolygonDissection.ExteriorPortWords.Search.GroupArrowsfa4f40d2eef2122d.From2P1L90ToP1L12
open Renamed
set_option maxRecDepth 100000
set_option maxHeartbeats 0

private def sourceRecord : Record :=
  ⟨1,90,⟨#[⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,2,-6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,3,6⟩,⟨true,2,0⟩,⟨true,2,0⟩],[⟨0,1,0,0,false⟩,⟨1,2,0,0,false⟩,⟨2,3,0,1,false⟩,⟨3,4,0,1,false⟩,⟨4,5,0,2,false⟩,⟨5,0,0,2,false⟩,⟨7,8,1,3,false⟩,⟨8,9,1,3,false⟩,⟨9,10,1,4,false⟩,⟨10,11,1,5,false⟩,⟨11,12,1,5,false⟩,⟨12,7,1,6,false⟩,⟨5,1,2,7,false⟩,⟨6,5,2,7,true⟩,⟨1,6,2,7,true⟩,⟨15,16,3,8,false⟩,⟨13,15,3,8,true⟩,⟨16,13,3,8,true⟩],4⟩,
   []⟩
private def data : Renamed.Data := ⟨#[2,3,4,5,0,1,6,7,8,9,10,11,12,13,14,15,16],⟨#[2,3,4,5,0,1,6,7,8,9,10,11,12,13,14,15,16,17],#[4,5,0,1,2,3,6,7,8,9,10,11,12,13,14,15,16,17],#[false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false]⟩,#[(1,false),(2,false),(0,false),(3,false),(4,false),(5,false),(6,false),(7,false),(8,false),(9,false),(10,false)],#[.half,.anchor,(.cut 1),(.cut 3),(.cut 5),(.cut 7),(.cut 9),(.cut 11),(.cut 13)]⟩
private def inverse : Sites := #[4,5,0,1,2,3,6,7,8,9,10,11,12,13,14,15,16]

def arrow : ExclusionArrow 2 :=
  Renamed.graphArrow (src:=(1,90)) (dst:=(1,12)) (m:=sourceRecord.model)
    (t:=GroupArrowsfa4f40d2eef2122d.destination.model) (d:=data) (w:=inverse)
    (Original2P1Catalog.hit (by decide +kernel)) GroupArrowsfa4f40d2eef2122d.lookup_dst (by decide +kernel) (by decide +kernel)
    (by decide +kernel) (by decide +kernel) (Renamed.localGeometry_of_leaves (by decide +kernel)) (Renamed.banRows_of_signatures (by decide +kernel))

theorem transfer : IndexedExclusion 2 (1,12) → IndexedExclusion 2 (1,90) := arrow.pull

end PolygonDissection.ExteriorPortWords.Search.GroupArrowsfa4f40d2eef2122d.From2P1L90ToP1L12
#print axioms PolygonDissection.ExteriorPortWords.Search.GroupArrowsfa4f40d2eef2122d.From2P1L90ToP1L12.transfer

namespace PolygonDissection.ExteriorPortWords.Search.GroupArrowsfa4f40d2eef2122d.From2P1L103ToP1L12
open Renamed
set_option maxRecDepth 100000
set_option maxHeartbeats 0

private def sourceRecord : Record :=
  ⟨1,103,⟨#[⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,2,-6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,3,6⟩,⟨true,2,0⟩,⟨true,2,0⟩],[⟨0,1,0,0,false⟩,⟨1,2,0,0,false⟩,⟨2,3,0,1,false⟩,⟨3,4,0,1,false⟩,⟨4,5,0,2,false⟩,⟨5,0,0,2,false⟩,⟨7,8,1,3,false⟩,⟨8,9,1,3,false⟩,⟨9,10,1,4,false⟩,⟨10,11,1,5,false⟩,⟨11,12,1,5,false⟩,⟨12,7,1,6,false⟩,⟨5,3,2,7,false⟩,⟨6,5,2,7,true⟩,⟨3,6,2,7,true⟩,⟨15,16,3,8,false⟩,⟨13,15,3,8,true⟩,⟨16,13,3,8,true⟩],4⟩,
   []⟩
private def data : Renamed.Data := ⟨#[0,5,4,3,2,1,6,7,8,9,10,11,12,13,14,15,16],⟨#[5,4,3,2,1,0,6,7,8,9,10,11,12,13,14,15,16,17],#[5,4,3,2,1,0,6,7,8,9,10,11,12,13,14,15,16,17],#[true,true,true,true,true,true,false,false,false,false,false,false,false,false,false,false,false,false]⟩,#[(2,false),(1,false),(0,false),(3,false),(4,false),(5,false),(6,false),(7,false),(8,false),(9,false),(10,false)],#[.half,.anchor,(.cut 1),(.cut 3),(.cut 5),(.cut 7),(.cut 9),(.cut 11),(.cut 13)]⟩
private def inverse : Sites := #[0,5,4,3,2,1,6,7,8,9,10,11,12,13,14,15,16]

def arrow : ExclusionArrow 2 :=
  Renamed.graphArrow (src:=(1,103)) (dst:=(1,12)) (m:=sourceRecord.model)
    (t:=GroupArrowsfa4f40d2eef2122d.destination.model) (d:=data) (w:=inverse)
    (Original2P1Catalog.hit (by decide +kernel)) GroupArrowsfa4f40d2eef2122d.lookup_dst (by decide +kernel) (by decide +kernel)
    (by decide +kernel) (by decide +kernel) (Renamed.localGeometry_of_leaves (by decide +kernel)) (Renamed.banRows_of_signatures (by decide +kernel))

theorem transfer : IndexedExclusion 2 (1,12) → IndexedExclusion 2 (1,103) := arrow.pull

end PolygonDissection.ExteriorPortWords.Search.GroupArrowsfa4f40d2eef2122d.From2P1L103ToP1L12
#print axioms PolygonDissection.ExteriorPortWords.Search.GroupArrowsfa4f40d2eef2122d.From2P1L103ToP1L12.transfer
