import PolygonDissection.ExteriorBanSignatures
import PolygonDissection.ExteriorIndexedArrow
import PolygonDissection.ExteriorLeafTransportCheck
import PolygonDissection.ExteriorOrbitParts.Original2P1Catalog
namespace PolygonDissection.ExteriorPortWords.Search.GroupArrowsbc1bfb4d5b23ba5e
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def destination : Record :=
  ⟨1,8,⟨#[⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,2,-6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,3,6⟩,⟨true,2,0⟩],[⟨0,1,0,0,false⟩,⟨1,2,0,0,false⟩,⟨2,3,0,1,false⟩,⟨3,4,0,1,false⟩,⟨4,5,0,2,false⟩,⟨5,0,0,2,false⟩,⟨7,8,1,3,false⟩,⟨8,9,1,3,false⟩,⟨9,10,1,4,false⟩,⟨10,11,1,5,false⟩,⟨11,12,1,5,false⟩,⟨12,7,1,6,false⟩,⟨1,3,2,7,false⟩,⟨6,1,2,7,true⟩,⟨3,6,2,7,true⟩,⟨14,15,3,8,false⟩,⟨13,14,3,8,true⟩,⟨15,13,3,8,true⟩],4⟩,
   []⟩
theorem lookup_dst : lookup 2 1 8=some destination.model := Original2P1Catalog.hit (by decide +kernel)
end PolygonDissection.ExteriorPortWords.Search.GroupArrowsbc1bfb4d5b23ba5e

namespace PolygonDissection.ExteriorPortWords.Search.GroupArrowsbc1bfb4d5b23ba5e.From2P1L11ToP1L8
open Renamed
set_option maxRecDepth 100000
set_option maxHeartbeats 0

private def sourceRecord : Record :=
  ⟨1,11,⟨#[⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,2,-6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,3,6⟩,⟨true,2,0⟩],[⟨0,1,0,0,false⟩,⟨1,2,0,0,false⟩,⟨2,3,0,1,false⟩,⟨3,4,0,1,false⟩,⟨4,5,0,2,false⟩,⟨5,0,0,2,false⟩,⟨7,8,1,3,false⟩,⟨8,9,1,3,false⟩,⟨9,10,1,4,false⟩,⟨10,11,1,5,false⟩,⟨11,12,1,5,false⟩,⟨12,7,1,6,false⟩,⟨1,3,2,7,false⟩,⟨6,1,2,7,true⟩,⟨3,6,2,7,true⟩,⟨15,14,3,8,false⟩,⟨13,15,3,8,true⟩,⟨14,13,3,8,true⟩],4⟩,
   []⟩
private def data : Renamed.Data := ⟨#[0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15],⟨#[0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,17,16],#[0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,17,16],#[false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,true,true,true]⟩,#[(0,false),(1,false),(2,false),(3,false),(4,false),(5,false),(6,false),(7,false),(8,false),(9,false),(10,false)],#[.half,.anchor,(.cut 1),(.cut 3),(.cut 5),(.cut 7),(.cut 9),(.cut 11),(.cut 13)]⟩
private def inverse : Sites := #[0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15]

def arrow : ExclusionArrow 2 :=
  Renamed.graphArrow (src:=(1,11)) (dst:=(1,8)) (m:=sourceRecord.model)
    (t:=GroupArrowsbc1bfb4d5b23ba5e.destination.model) (d:=data) (w:=inverse)
    (Original2P1Catalog.hit (by decide +kernel)) GroupArrowsbc1bfb4d5b23ba5e.lookup_dst (by decide +kernel) (by decide +kernel)
    (by decide +kernel) (by decide +kernel) (Renamed.localGeometry_of_leaves (by decide +kernel)) (Renamed.banRows_of_signatures (by decide +kernel))

theorem transfer : IndexedExclusion 2 (1,8) → IndexedExclusion 2 (1,11) := arrow.pull

end PolygonDissection.ExteriorPortWords.Search.GroupArrowsbc1bfb4d5b23ba5e.From2P1L11ToP1L8
#print axioms PolygonDissection.ExteriorPortWords.Search.GroupArrowsbc1bfb4d5b23ba5e.From2P1L11ToP1L8.transfer

namespace PolygonDissection.ExteriorPortWords.Search.GroupArrowsbc1bfb4d5b23ba5e.From2P1L21ToP1L8
open Renamed
set_option maxRecDepth 100000
set_option maxHeartbeats 0

private def sourceRecord : Record :=
  ⟨1,21,⟨#[⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,2,-6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,3,6⟩,⟨true,2,0⟩],[⟨0,1,0,0,false⟩,⟨1,2,0,0,false⟩,⟨2,3,0,1,false⟩,⟨3,4,0,1,false⟩,⟨4,5,0,2,false⟩,⟨5,0,0,2,false⟩,⟨7,8,1,3,false⟩,⟨8,9,1,3,false⟩,⟨9,10,1,4,false⟩,⟨10,11,1,5,false⟩,⟨11,12,1,5,false⟩,⟨12,7,1,6,false⟩,⟨1,5,2,7,false⟩,⟨6,1,2,7,true⟩,⟨5,6,2,7,true⟩,⟨14,15,3,8,false⟩,⟨13,14,3,8,true⟩,⟨15,13,3,8,true⟩],4⟩,
   []⟩
private def data : Renamed.Data := ⟨#[2,3,4,5,0,1,6,7,8,9,10,11,12,13,14,15],⟨#[2,3,4,5,0,1,6,7,8,9,10,11,12,14,13,15,16,17],#[4,5,0,1,2,3,6,7,8,9,10,11,12,14,13,15,16,17],#[false,false,false,false,false,false,false,false,false,false,false,false,true,true,true,false,false,false]⟩,#[(1,false),(2,false),(0,false),(3,false),(4,false),(5,false),(6,false),(7,false),(8,false),(9,false),(10,false)],#[.half,.anchor,(.cut 1),(.cut 3),(.cut 5),(.cut 7),(.cut 9),(.cut 11),(.cut 13)]⟩
private def inverse : Sites := #[4,5,0,1,2,3,6,7,8,9,10,11,12,13,14,15]

def arrow : ExclusionArrow 2 :=
  Renamed.graphArrow (src:=(1,21)) (dst:=(1,8)) (m:=sourceRecord.model)
    (t:=GroupArrowsbc1bfb4d5b23ba5e.destination.model) (d:=data) (w:=inverse)
    (Original2P1Catalog.hit (by decide +kernel)) GroupArrowsbc1bfb4d5b23ba5e.lookup_dst (by decide +kernel) (by decide +kernel)
    (by decide +kernel) (by decide +kernel) (Renamed.localGeometry_of_leaves (by decide +kernel)) (Renamed.banRows_of_signatures (by decide +kernel))

theorem transfer : IndexedExclusion 2 (1,8) → IndexedExclusion 2 (1,21) := arrow.pull

end PolygonDissection.ExteriorPortWords.Search.GroupArrowsbc1bfb4d5b23ba5e.From2P1L21ToP1L8
#print axioms PolygonDissection.ExteriorPortWords.Search.GroupArrowsbc1bfb4d5b23ba5e.From2P1L21ToP1L8.transfer

namespace PolygonDissection.ExteriorPortWords.Search.GroupArrowsbc1bfb4d5b23ba5e.From2P1L24ToP1L8
open Renamed
set_option maxRecDepth 100000
set_option maxHeartbeats 0

private def sourceRecord : Record :=
  ⟨1,24,⟨#[⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,2,-6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,3,6⟩,⟨true,2,0⟩],[⟨0,1,0,0,false⟩,⟨1,2,0,0,false⟩,⟨2,3,0,1,false⟩,⟨3,4,0,1,false⟩,⟨4,5,0,2,false⟩,⟨5,0,0,2,false⟩,⟨7,8,1,3,false⟩,⟨8,9,1,3,false⟩,⟨9,10,1,4,false⟩,⟨10,11,1,5,false⟩,⟨11,12,1,5,false⟩,⟨12,7,1,6,false⟩,⟨1,5,2,7,false⟩,⟨6,1,2,7,true⟩,⟨5,6,2,7,true⟩,⟨15,14,3,8,false⟩,⟨13,15,3,8,true⟩,⟨14,13,3,8,true⟩],4⟩,
   []⟩
private def data : Renamed.Data := ⟨#[2,3,4,5,0,1,6,7,8,9,10,11,12,13,14,15],⟨#[2,3,4,5,0,1,6,7,8,9,10,11,12,14,13,15,17,16],#[4,5,0,1,2,3,6,7,8,9,10,11,12,14,13,15,17,16],#[false,false,false,false,false,false,false,false,false,false,false,false,true,true,true,true,true,true]⟩,#[(1,false),(2,false),(0,false),(3,false),(4,false),(5,false),(6,false),(7,false),(8,false),(9,false),(10,false)],#[.half,.anchor,(.cut 1),(.cut 3),(.cut 5),(.cut 7),(.cut 9),(.cut 11),(.cut 13)]⟩
private def inverse : Sites := #[4,5,0,1,2,3,6,7,8,9,10,11,12,13,14,15]

def arrow : ExclusionArrow 2 :=
  Renamed.graphArrow (src:=(1,24)) (dst:=(1,8)) (m:=sourceRecord.model)
    (t:=GroupArrowsbc1bfb4d5b23ba5e.destination.model) (d:=data) (w:=inverse)
    (Original2P1Catalog.hit (by decide +kernel)) GroupArrowsbc1bfb4d5b23ba5e.lookup_dst (by decide +kernel) (by decide +kernel)
    (by decide +kernel) (by decide +kernel) (Renamed.localGeometry_of_leaves (by decide +kernel)) (Renamed.banRows_of_signatures (by decide +kernel))

theorem transfer : IndexedExclusion 2 (1,8) → IndexedExclusion 2 (1,24) := arrow.pull

end PolygonDissection.ExteriorPortWords.Search.GroupArrowsbc1bfb4d5b23ba5e.From2P1L24ToP1L8
#print axioms PolygonDissection.ExteriorPortWords.Search.GroupArrowsbc1bfb4d5b23ba5e.From2P1L24ToP1L8.transfer

namespace PolygonDissection.ExteriorPortWords.Search.GroupArrowsbc1bfb4d5b23ba5e.From2P1L47ToP1L8
open Renamed
set_option maxRecDepth 100000
set_option maxHeartbeats 0

private def sourceRecord : Record :=
  ⟨1,47,⟨#[⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,2,-6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,3,6⟩,⟨true,2,0⟩],[⟨0,1,0,0,false⟩,⟨1,2,0,0,false⟩,⟨2,3,0,1,false⟩,⟨3,4,0,1,false⟩,⟨4,5,0,2,false⟩,⟨5,0,0,2,false⟩,⟨7,8,1,3,false⟩,⟨8,9,1,3,false⟩,⟨9,10,1,4,false⟩,⟨10,11,1,5,false⟩,⟨11,12,1,5,false⟩,⟨12,7,1,6,false⟩,⟨3,1,2,7,false⟩,⟨6,3,2,7,true⟩,⟨1,6,2,7,true⟩,⟨14,15,3,8,false⟩,⟨13,14,3,8,true⟩,⟨15,13,3,8,true⟩],4⟩,
   []⟩
private def data : Renamed.Data := ⟨#[0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15],⟨#[0,1,2,3,4,5,6,7,8,9,10,11,12,14,13,15,16,17],#[0,1,2,3,4,5,6,7,8,9,10,11,12,14,13,15,16,17],#[false,false,false,false,false,false,false,false,false,false,false,false,true,true,true,false,false,false]⟩,#[(0,false),(1,false),(2,false),(3,false),(4,false),(5,false),(6,false),(7,false),(8,false),(9,false),(10,false)],#[.half,.anchor,(.cut 1),(.cut 3),(.cut 5),(.cut 7),(.cut 9),(.cut 11),(.cut 13)]⟩
private def inverse : Sites := #[0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15]

def arrow : ExclusionArrow 2 :=
  Renamed.graphArrow (src:=(1,47)) (dst:=(1,8)) (m:=sourceRecord.model)
    (t:=GroupArrowsbc1bfb4d5b23ba5e.destination.model) (d:=data) (w:=inverse)
    (Original2P1Catalog.hit (by decide +kernel)) GroupArrowsbc1bfb4d5b23ba5e.lookup_dst (by decide +kernel) (by decide +kernel)
    (by decide +kernel) (by decide +kernel) (Renamed.localGeometry_of_leaves (by decide +kernel)) (Renamed.banRows_of_signatures (by decide +kernel))

theorem transfer : IndexedExclusion 2 (1,8) → IndexedExclusion 2 (1,47) := arrow.pull

end PolygonDissection.ExteriorPortWords.Search.GroupArrowsbc1bfb4d5b23ba5e.From2P1L47ToP1L8
#print axioms PolygonDissection.ExteriorPortWords.Search.GroupArrowsbc1bfb4d5b23ba5e.From2P1L47ToP1L8.transfer

namespace PolygonDissection.ExteriorPortWords.Search.GroupArrowsbc1bfb4d5b23ba5e.From2P1L50ToP1L8
open Renamed
set_option maxRecDepth 100000
set_option maxHeartbeats 0

private def sourceRecord : Record :=
  ⟨1,50,⟨#[⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,2,-6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,3,6⟩,⟨true,2,0⟩],[⟨0,1,0,0,false⟩,⟨1,2,0,0,false⟩,⟨2,3,0,1,false⟩,⟨3,4,0,1,false⟩,⟨4,5,0,2,false⟩,⟨5,0,0,2,false⟩,⟨7,8,1,3,false⟩,⟨8,9,1,3,false⟩,⟨9,10,1,4,false⟩,⟨10,11,1,5,false⟩,⟨11,12,1,5,false⟩,⟨12,7,1,6,false⟩,⟨3,1,2,7,false⟩,⟨6,3,2,7,true⟩,⟨1,6,2,7,true⟩,⟨15,14,3,8,false⟩,⟨13,15,3,8,true⟩,⟨14,13,3,8,true⟩],4⟩,
   []⟩
private def data : Renamed.Data := ⟨#[0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15],⟨#[0,1,2,3,4,5,6,7,8,9,10,11,12,14,13,15,17,16],#[0,1,2,3,4,5,6,7,8,9,10,11,12,14,13,15,17,16],#[false,false,false,false,false,false,false,false,false,false,false,false,true,true,true,true,true,true]⟩,#[(0,false),(1,false),(2,false),(3,false),(4,false),(5,false),(6,false),(7,false),(8,false),(9,false),(10,false)],#[.half,.anchor,(.cut 1),(.cut 3),(.cut 5),(.cut 7),(.cut 9),(.cut 11),(.cut 13)]⟩
private def inverse : Sites := #[0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15]

def arrow : ExclusionArrow 2 :=
  Renamed.graphArrow (src:=(1,50)) (dst:=(1,8)) (m:=sourceRecord.model)
    (t:=GroupArrowsbc1bfb4d5b23ba5e.destination.model) (d:=data) (w:=inverse)
    (Original2P1Catalog.hit (by decide +kernel)) GroupArrowsbc1bfb4d5b23ba5e.lookup_dst (by decide +kernel) (by decide +kernel)
    (by decide +kernel) (by decide +kernel) (Renamed.localGeometry_of_leaves (by decide +kernel)) (Renamed.banRows_of_signatures (by decide +kernel))

theorem transfer : IndexedExclusion 2 (1,8) → IndexedExclusion 2 (1,50) := arrow.pull

end PolygonDissection.ExteriorPortWords.Search.GroupArrowsbc1bfb4d5b23ba5e.From2P1L50ToP1L8
#print axioms PolygonDissection.ExteriorPortWords.Search.GroupArrowsbc1bfb4d5b23ba5e.From2P1L50ToP1L8.transfer

namespace PolygonDissection.ExteriorPortWords.Search.GroupArrowsbc1bfb4d5b23ba5e.From2P1L60ToP1L8
open Renamed
set_option maxRecDepth 100000
set_option maxHeartbeats 0

private def sourceRecord : Record :=
  ⟨1,60,⟨#[⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,2,-6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,3,6⟩,⟨true,2,0⟩],[⟨0,1,0,0,false⟩,⟨1,2,0,0,false⟩,⟨2,3,0,1,false⟩,⟨3,4,0,1,false⟩,⟨4,5,0,2,false⟩,⟨5,0,0,2,false⟩,⟨7,8,1,3,false⟩,⟨8,9,1,3,false⟩,⟨9,10,1,4,false⟩,⟨10,11,1,5,false⟩,⟨11,12,1,5,false⟩,⟨12,7,1,6,false⟩,⟨3,5,2,7,false⟩,⟨6,3,2,7,true⟩,⟨5,6,2,7,true⟩,⟨14,15,3,8,false⟩,⟨13,14,3,8,true⟩,⟨15,13,3,8,true⟩],4⟩,
   []⟩
private def data : Renamed.Data := ⟨#[0,5,4,3,2,1,6,7,8,9,10,11,12,13,14,15],⟨#[5,4,3,2,1,0,6,7,8,9,10,11,12,14,13,15,16,17],#[5,4,3,2,1,0,6,7,8,9,10,11,12,14,13,15,16,17],#[true,true,true,true,true,true,false,false,false,false,false,false,true,true,true,false,false,false]⟩,#[(2,false),(1,false),(0,false),(3,false),(4,false),(5,false),(6,false),(7,false),(8,false),(9,false),(10,false)],#[.half,.anchor,(.cut 1),(.cut 3),(.cut 5),(.cut 7),(.cut 9),(.cut 11),(.cut 13)]⟩
private def inverse : Sites := #[0,5,4,3,2,1,6,7,8,9,10,11,12,13,14,15]

def arrow : ExclusionArrow 2 :=
  Renamed.graphArrow (src:=(1,60)) (dst:=(1,8)) (m:=sourceRecord.model)
    (t:=GroupArrowsbc1bfb4d5b23ba5e.destination.model) (d:=data) (w:=inverse)
    (Original2P1Catalog.hit (by decide +kernel)) GroupArrowsbc1bfb4d5b23ba5e.lookup_dst (by decide +kernel) (by decide +kernel)
    (by decide +kernel) (by decide +kernel) (Renamed.localGeometry_of_leaves (by decide +kernel)) (Renamed.banRows_of_signatures (by decide +kernel))

theorem transfer : IndexedExclusion 2 (1,8) → IndexedExclusion 2 (1,60) := arrow.pull

end PolygonDissection.ExteriorPortWords.Search.GroupArrowsbc1bfb4d5b23ba5e.From2P1L60ToP1L8
#print axioms PolygonDissection.ExteriorPortWords.Search.GroupArrowsbc1bfb4d5b23ba5e.From2P1L60ToP1L8.transfer

namespace PolygonDissection.ExteriorPortWords.Search.GroupArrowsbc1bfb4d5b23ba5e.From2P1L63ToP1L8
open Renamed
set_option maxRecDepth 100000
set_option maxHeartbeats 0

private def sourceRecord : Record :=
  ⟨1,63,⟨#[⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,2,-6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,3,6⟩,⟨true,2,0⟩],[⟨0,1,0,0,false⟩,⟨1,2,0,0,false⟩,⟨2,3,0,1,false⟩,⟨3,4,0,1,false⟩,⟨4,5,0,2,false⟩,⟨5,0,0,2,false⟩,⟨7,8,1,3,false⟩,⟨8,9,1,3,false⟩,⟨9,10,1,4,false⟩,⟨10,11,1,5,false⟩,⟨11,12,1,5,false⟩,⟨12,7,1,6,false⟩,⟨3,5,2,7,false⟩,⟨6,3,2,7,true⟩,⟨5,6,2,7,true⟩,⟨15,14,3,8,false⟩,⟨13,15,3,8,true⟩,⟨14,13,3,8,true⟩],4⟩,
   []⟩
private def data : Renamed.Data := ⟨#[0,5,4,3,2,1,6,7,8,9,10,11,12,13,14,15],⟨#[5,4,3,2,1,0,6,7,8,9,10,11,12,14,13,15,17,16],#[5,4,3,2,1,0,6,7,8,9,10,11,12,14,13,15,17,16],#[true,true,true,true,true,true,false,false,false,false,false,false,true,true,true,true,true,true]⟩,#[(2,false),(1,false),(0,false),(3,false),(4,false),(5,false),(6,false),(7,false),(8,false),(9,false),(10,false)],#[.half,.anchor,(.cut 1),(.cut 3),(.cut 5),(.cut 7),(.cut 9),(.cut 11),(.cut 13)]⟩
private def inverse : Sites := #[0,5,4,3,2,1,6,7,8,9,10,11,12,13,14,15]

def arrow : ExclusionArrow 2 :=
  Renamed.graphArrow (src:=(1,63)) (dst:=(1,8)) (m:=sourceRecord.model)
    (t:=GroupArrowsbc1bfb4d5b23ba5e.destination.model) (d:=data) (w:=inverse)
    (Original2P1Catalog.hit (by decide +kernel)) GroupArrowsbc1bfb4d5b23ba5e.lookup_dst (by decide +kernel) (by decide +kernel)
    (by decide +kernel) (by decide +kernel) (Renamed.localGeometry_of_leaves (by decide +kernel)) (Renamed.banRows_of_signatures (by decide +kernel))

theorem transfer : IndexedExclusion 2 (1,8) → IndexedExclusion 2 (1,63) := arrow.pull

end PolygonDissection.ExteriorPortWords.Search.GroupArrowsbc1bfb4d5b23ba5e.From2P1L63ToP1L8
#print axioms PolygonDissection.ExteriorPortWords.Search.GroupArrowsbc1bfb4d5b23ba5e.From2P1L63ToP1L8.transfer

namespace PolygonDissection.ExteriorPortWords.Search.GroupArrowsbc1bfb4d5b23ba5e.From2P1L86ToP1L8
open Renamed
set_option maxRecDepth 100000
set_option maxHeartbeats 0

private def sourceRecord : Record :=
  ⟨1,86,⟨#[⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,2,-6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,3,6⟩,⟨true,2,0⟩],[⟨0,1,0,0,false⟩,⟨1,2,0,0,false⟩,⟨2,3,0,1,false⟩,⟨3,4,0,1,false⟩,⟨4,5,0,2,false⟩,⟨5,0,0,2,false⟩,⟨7,8,1,3,false⟩,⟨8,9,1,3,false⟩,⟨9,10,1,4,false⟩,⟨10,11,1,5,false⟩,⟨11,12,1,5,false⟩,⟨12,7,1,6,false⟩,⟨5,1,2,7,false⟩,⟨6,5,2,7,true⟩,⟨1,6,2,7,true⟩,⟨14,15,3,8,false⟩,⟨13,14,3,8,true⟩,⟨15,13,3,8,true⟩],4⟩,
   []⟩
private def data : Renamed.Data := ⟨#[2,3,4,5,0,1,6,7,8,9,10,11,12,13,14,15],⟨#[2,3,4,5,0,1,6,7,8,9,10,11,12,13,14,15,16,17],#[4,5,0,1,2,3,6,7,8,9,10,11,12,13,14,15,16,17],#[false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false]⟩,#[(1,false),(2,false),(0,false),(3,false),(4,false),(5,false),(6,false),(7,false),(8,false),(9,false),(10,false)],#[.half,.anchor,(.cut 1),(.cut 3),(.cut 5),(.cut 7),(.cut 9),(.cut 11),(.cut 13)]⟩
private def inverse : Sites := #[4,5,0,1,2,3,6,7,8,9,10,11,12,13,14,15]

def arrow : ExclusionArrow 2 :=
  Renamed.graphArrow (src:=(1,86)) (dst:=(1,8)) (m:=sourceRecord.model)
    (t:=GroupArrowsbc1bfb4d5b23ba5e.destination.model) (d:=data) (w:=inverse)
    (Original2P1Catalog.hit (by decide +kernel)) GroupArrowsbc1bfb4d5b23ba5e.lookup_dst (by decide +kernel) (by decide +kernel)
    (by decide +kernel) (by decide +kernel) (Renamed.localGeometry_of_leaves (by decide +kernel)) (Renamed.banRows_of_signatures (by decide +kernel))

theorem transfer : IndexedExclusion 2 (1,8) → IndexedExclusion 2 (1,86) := arrow.pull

end PolygonDissection.ExteriorPortWords.Search.GroupArrowsbc1bfb4d5b23ba5e.From2P1L86ToP1L8
#print axioms PolygonDissection.ExteriorPortWords.Search.GroupArrowsbc1bfb4d5b23ba5e.From2P1L86ToP1L8.transfer

namespace PolygonDissection.ExteriorPortWords.Search.GroupArrowsbc1bfb4d5b23ba5e.From2P1L89ToP1L8
open Renamed
set_option maxRecDepth 100000
set_option maxHeartbeats 0

private def sourceRecord : Record :=
  ⟨1,89,⟨#[⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,2,-6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,3,6⟩,⟨true,2,0⟩],[⟨0,1,0,0,false⟩,⟨1,2,0,0,false⟩,⟨2,3,0,1,false⟩,⟨3,4,0,1,false⟩,⟨4,5,0,2,false⟩,⟨5,0,0,2,false⟩,⟨7,8,1,3,false⟩,⟨8,9,1,3,false⟩,⟨9,10,1,4,false⟩,⟨10,11,1,5,false⟩,⟨11,12,1,5,false⟩,⟨12,7,1,6,false⟩,⟨5,1,2,7,false⟩,⟨6,5,2,7,true⟩,⟨1,6,2,7,true⟩,⟨15,14,3,8,false⟩,⟨13,15,3,8,true⟩,⟨14,13,3,8,true⟩],4⟩,
   []⟩
private def data : Renamed.Data := ⟨#[2,3,4,5,0,1,6,7,8,9,10,11,12,13,14,15],⟨#[2,3,4,5,0,1,6,7,8,9,10,11,12,13,14,15,17,16],#[4,5,0,1,2,3,6,7,8,9,10,11,12,13,14,15,17,16],#[false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,true,true,true]⟩,#[(1,false),(2,false),(0,false),(3,false),(4,false),(5,false),(6,false),(7,false),(8,false),(9,false),(10,false)],#[.half,.anchor,(.cut 1),(.cut 3),(.cut 5),(.cut 7),(.cut 9),(.cut 11),(.cut 13)]⟩
private def inverse : Sites := #[4,5,0,1,2,3,6,7,8,9,10,11,12,13,14,15]

def arrow : ExclusionArrow 2 :=
  Renamed.graphArrow (src:=(1,89)) (dst:=(1,8)) (m:=sourceRecord.model)
    (t:=GroupArrowsbc1bfb4d5b23ba5e.destination.model) (d:=data) (w:=inverse)
    (Original2P1Catalog.hit (by decide +kernel)) GroupArrowsbc1bfb4d5b23ba5e.lookup_dst (by decide +kernel) (by decide +kernel)
    (by decide +kernel) (by decide +kernel) (Renamed.localGeometry_of_leaves (by decide +kernel)) (Renamed.banRows_of_signatures (by decide +kernel))

theorem transfer : IndexedExclusion 2 (1,8) → IndexedExclusion 2 (1,89) := arrow.pull

end PolygonDissection.ExteriorPortWords.Search.GroupArrowsbc1bfb4d5b23ba5e.From2P1L89ToP1L8
#print axioms PolygonDissection.ExteriorPortWords.Search.GroupArrowsbc1bfb4d5b23ba5e.From2P1L89ToP1L8.transfer

namespace PolygonDissection.ExteriorPortWords.Search.GroupArrowsbc1bfb4d5b23ba5e.From2P1L99ToP1L8
open Renamed
set_option maxRecDepth 100000
set_option maxHeartbeats 0

private def sourceRecord : Record :=
  ⟨1,99,⟨#[⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,2,-6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,3,6⟩,⟨true,2,0⟩],[⟨0,1,0,0,false⟩,⟨1,2,0,0,false⟩,⟨2,3,0,1,false⟩,⟨3,4,0,1,false⟩,⟨4,5,0,2,false⟩,⟨5,0,0,2,false⟩,⟨7,8,1,3,false⟩,⟨8,9,1,3,false⟩,⟨9,10,1,4,false⟩,⟨10,11,1,5,false⟩,⟨11,12,1,5,false⟩,⟨12,7,1,6,false⟩,⟨5,3,2,7,false⟩,⟨6,5,2,7,true⟩,⟨3,6,2,7,true⟩,⟨14,15,3,8,false⟩,⟨13,14,3,8,true⟩,⟨15,13,3,8,true⟩],4⟩,
   []⟩
private def data : Renamed.Data := ⟨#[0,5,4,3,2,1,6,7,8,9,10,11,12,13,14,15],⟨#[5,4,3,2,1,0,6,7,8,9,10,11,12,13,14,15,16,17],#[5,4,3,2,1,0,6,7,8,9,10,11,12,13,14,15,16,17],#[true,true,true,true,true,true,false,false,false,false,false,false,false,false,false,false,false,false]⟩,#[(2,false),(1,false),(0,false),(3,false),(4,false),(5,false),(6,false),(7,false),(8,false),(9,false),(10,false)],#[.half,.anchor,(.cut 1),(.cut 3),(.cut 5),(.cut 7),(.cut 9),(.cut 11),(.cut 13)]⟩
private def inverse : Sites := #[0,5,4,3,2,1,6,7,8,9,10,11,12,13,14,15]

def arrow : ExclusionArrow 2 :=
  Renamed.graphArrow (src:=(1,99)) (dst:=(1,8)) (m:=sourceRecord.model)
    (t:=GroupArrowsbc1bfb4d5b23ba5e.destination.model) (d:=data) (w:=inverse)
    (Original2P1Catalog.hit (by decide +kernel)) GroupArrowsbc1bfb4d5b23ba5e.lookup_dst (by decide +kernel) (by decide +kernel)
    (by decide +kernel) (by decide +kernel) (Renamed.localGeometry_of_leaves (by decide +kernel)) (Renamed.banRows_of_signatures (by decide +kernel))

theorem transfer : IndexedExclusion 2 (1,8) → IndexedExclusion 2 (1,99) := arrow.pull

end PolygonDissection.ExteriorPortWords.Search.GroupArrowsbc1bfb4d5b23ba5e.From2P1L99ToP1L8
#print axioms PolygonDissection.ExteriorPortWords.Search.GroupArrowsbc1bfb4d5b23ba5e.From2P1L99ToP1L8.transfer

namespace PolygonDissection.ExteriorPortWords.Search.GroupArrowsbc1bfb4d5b23ba5e.From2P1L102ToP1L8
open Renamed
set_option maxRecDepth 100000
set_option maxHeartbeats 0

private def sourceRecord : Record :=
  ⟨1,102,⟨#[⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,2,-6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,3,6⟩,⟨true,2,0⟩],[⟨0,1,0,0,false⟩,⟨1,2,0,0,false⟩,⟨2,3,0,1,false⟩,⟨3,4,0,1,false⟩,⟨4,5,0,2,false⟩,⟨5,0,0,2,false⟩,⟨7,8,1,3,false⟩,⟨8,9,1,3,false⟩,⟨9,10,1,4,false⟩,⟨10,11,1,5,false⟩,⟨11,12,1,5,false⟩,⟨12,7,1,6,false⟩,⟨5,3,2,7,false⟩,⟨6,5,2,7,true⟩,⟨3,6,2,7,true⟩,⟨15,14,3,8,false⟩,⟨13,15,3,8,true⟩,⟨14,13,3,8,true⟩],4⟩,
   []⟩
private def data : Renamed.Data := ⟨#[0,5,4,3,2,1,6,7,8,9,10,11,12,13,14,15],⟨#[5,4,3,2,1,0,6,7,8,9,10,11,12,13,14,15,17,16],#[5,4,3,2,1,0,6,7,8,9,10,11,12,13,14,15,17,16],#[true,true,true,true,true,true,false,false,false,false,false,false,false,false,false,true,true,true]⟩,#[(2,false),(1,false),(0,false),(3,false),(4,false),(5,false),(6,false),(7,false),(8,false),(9,false),(10,false)],#[.half,.anchor,(.cut 1),(.cut 3),(.cut 5),(.cut 7),(.cut 9),(.cut 11),(.cut 13)]⟩
private def inverse : Sites := #[0,5,4,3,2,1,6,7,8,9,10,11,12,13,14,15]

def arrow : ExclusionArrow 2 :=
  Renamed.graphArrow (src:=(1,102)) (dst:=(1,8)) (m:=sourceRecord.model)
    (t:=GroupArrowsbc1bfb4d5b23ba5e.destination.model) (d:=data) (w:=inverse)
    (Original2P1Catalog.hit (by decide +kernel)) GroupArrowsbc1bfb4d5b23ba5e.lookup_dst (by decide +kernel) (by decide +kernel)
    (by decide +kernel) (by decide +kernel) (Renamed.localGeometry_of_leaves (by decide +kernel)) (Renamed.banRows_of_signatures (by decide +kernel))

theorem transfer : IndexedExclusion 2 (1,8) → IndexedExclusion 2 (1,102) := arrow.pull

end PolygonDissection.ExteriorPortWords.Search.GroupArrowsbc1bfb4d5b23ba5e.From2P1L102ToP1L8
#print axioms PolygonDissection.ExteriorPortWords.Search.GroupArrowsbc1bfb4d5b23ba5e.From2P1L102ToP1L8.transfer
