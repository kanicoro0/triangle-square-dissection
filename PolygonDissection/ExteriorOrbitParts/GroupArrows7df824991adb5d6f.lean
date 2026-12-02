import PolygonDissection.ExteriorBanSignatures
import PolygonDissection.ExteriorIndexedArrow
import PolygonDissection.ExteriorLeafTransportCheck
import PolygonDissection.ExteriorOrbitParts.Original2P0Catalog
namespace PolygonDissection.ExteriorPortWords.Search.GroupArrows7df824991adb5d6f
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def destination : Record :=
  ⟨0,183,⟨#[⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,3,-6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,2,6⟩,⟨true,2,0⟩,⟨true,2,0⟩],[⟨0,1,0,0,false⟩,⟨1,2,0,0,false⟩,⟨2,3,0,1,false⟩,⟨3,4,0,1,false⟩,⟨4,5,0,2,false⟩,⟨5,0,0,2,false⟩,⟨7,8,1,3,false⟩,⟨8,9,1,3,false⟩,⟨9,10,1,4,false⟩,⟨10,11,1,5,false⟩,⟨11,12,1,5,false⟩,⟨12,7,1,6,false⟩,⟨15,13,2,7,false⟩,⟨13,14,2,7,false⟩,⟨14,16,2,7,false⟩,⟨16,15,2,7,true⟩],3⟩,
   []⟩
theorem lookup_dst : lookup 2 0 183=some destination.model := Original2P0Catalog.hit (by decide +kernel)
end PolygonDissection.ExteriorPortWords.Search.GroupArrows7df824991adb5d6f

namespace PolygonDissection.ExteriorPortWords.Search.GroupArrows7df824991adb5d6f.From2P0L186ToP0L183
open Renamed
set_option maxRecDepth 100000
set_option maxHeartbeats 0

private def sourceRecord : Record :=
  ⟨0,186,⟨#[⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,3,-6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,2,6⟩,⟨true,2,0⟩,⟨true,2,0⟩],[⟨0,1,0,0,false⟩,⟨1,2,0,0,false⟩,⟨2,3,0,1,false⟩,⟨3,4,0,1,false⟩,⟨4,5,0,2,false⟩,⟨5,0,0,2,false⟩,⟨7,8,1,3,false⟩,⟨8,9,1,3,false⟩,⟨9,10,1,4,false⟩,⟨10,11,1,5,false⟩,⟨11,12,1,5,false⟩,⟨12,7,1,6,false⟩,⟨15,16,2,7,false⟩,⟨13,15,2,7,true⟩,⟨14,13,2,7,true⟩,⟨16,14,2,7,true⟩],3⟩,
   []⟩
private def data : Renamed.Data := ⟨#[0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16],⟨#[0,1,2,3,4,5,6,7,8,9,10,11,15,12,13,14],#[0,1,2,3,4,5,6,7,8,9,10,11,13,14,15,12],#[false,false,false,false,false,false,false,false,false,false,false,false,true,true,true,true]⟩,#[(0,false),(1,false),(2,false),(3,false),(4,false),(5,false),(6,false),(7,true),(8,false),(9,false)],#[.half,.anchor,(.cut 1),(.cut 3),(.cut 5)]⟩
private def inverse : Sites := #[0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16]

def arrow : ExclusionArrow 2 :=
  Renamed.graphArrow (src:=(0,186)) (dst:=(0,183)) (m:=sourceRecord.model)
    (t:=GroupArrows7df824991adb5d6f.destination.model) (d:=data) (w:=inverse)
    (Original2P0Catalog.hit (by decide +kernel)) GroupArrows7df824991adb5d6f.lookup_dst (by decide +kernel) (by decide +kernel)
    (by decide +kernel) (by decide +kernel) (Renamed.localGeometry_of_leaves (by decide +kernel)) (Renamed.banRows_of_signatures (by decide +kernel))

theorem transfer : IndexedExclusion 2 (0,183) → IndexedExclusion 2 (0,186) := arrow.pull

end PolygonDissection.ExteriorPortWords.Search.GroupArrows7df824991adb5d6f.From2P0L186ToP0L183
#print axioms PolygonDissection.ExteriorPortWords.Search.GroupArrows7df824991adb5d6f.From2P0L186ToP0L183.transfer

namespace PolygonDissection.ExteriorPortWords.Search.GroupArrows7df824991adb5d6f.From2P0L211ToP0L183
open Renamed
set_option maxRecDepth 100000
set_option maxHeartbeats 0

private def sourceRecord : Record :=
  ⟨0,211,⟨#[⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,3,-6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,2,6⟩,⟨true,2,0⟩,⟨true,2,0⟩],[⟨0,1,0,0,false⟩,⟨1,2,0,0,false⟩,⟨2,3,0,1,false⟩,⟨3,4,0,1,false⟩,⟨4,5,0,2,false⟩,⟨5,0,0,2,false⟩,⟨7,8,1,3,false⟩,⟨8,9,1,3,false⟩,⟨9,10,1,4,false⟩,⟨10,11,1,5,false⟩,⟨11,12,1,5,false⟩,⟨12,7,1,6,false⟩,⟨15,14,2,7,false⟩,⟨14,13,2,7,false⟩,⟨13,16,2,7,false⟩,⟨16,15,2,7,true⟩],3⟩,
   []⟩
private def data : Renamed.Data := ⟨#[0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,16,15],⟨#[0,1,2,3,4,5,6,7,8,9,10,11,14,13,12,15],#[0,1,2,3,4,5,6,7,8,9,10,11,14,13,12,15],#[false,false,false,false,false,false,false,false,false,false,false,false,true,true,true,true]⟩,#[(0,false),(1,false),(2,false),(3,false),(4,false),(5,false),(6,false),(7,false),(8,false),(9,false)],#[.half,.anchor,(.cut 1),(.cut 3),(.cut 5)]⟩
private def inverse : Sites := #[0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,16,15]

def arrow : ExclusionArrow 2 :=
  Renamed.graphArrow (src:=(0,211)) (dst:=(0,183)) (m:=sourceRecord.model)
    (t:=GroupArrows7df824991adb5d6f.destination.model) (d:=data) (w:=inverse)
    (Original2P0Catalog.hit (by decide +kernel)) GroupArrows7df824991adb5d6f.lookup_dst (by decide +kernel) (by decide +kernel)
    (by decide +kernel) (by decide +kernel) (Renamed.localGeometry_of_leaves (by decide +kernel)) (Renamed.banRows_of_signatures (by decide +kernel))

theorem transfer : IndexedExclusion 2 (0,183) → IndexedExclusion 2 (0,211) := arrow.pull

end PolygonDissection.ExteriorPortWords.Search.GroupArrows7df824991adb5d6f.From2P0L211ToP0L183
#print axioms PolygonDissection.ExteriorPortWords.Search.GroupArrows7df824991adb5d6f.From2P0L211ToP0L183.transfer

namespace PolygonDissection.ExteriorPortWords.Search.GroupArrows7df824991adb5d6f.From2P0L214ToP0L183
open Renamed
set_option maxRecDepth 100000
set_option maxHeartbeats 0

private def sourceRecord : Record :=
  ⟨0,214,⟨#[⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,3,-6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,2,6⟩,⟨true,2,0⟩,⟨true,2,0⟩],[⟨0,1,0,0,false⟩,⟨1,2,0,0,false⟩,⟨2,3,0,1,false⟩,⟨3,4,0,1,false⟩,⟨4,5,0,2,false⟩,⟨5,0,0,2,false⟩,⟨7,8,1,3,false⟩,⟨8,9,1,3,false⟩,⟨9,10,1,4,false⟩,⟨10,11,1,5,false⟩,⟨11,12,1,5,false⟩,⟨12,7,1,6,false⟩,⟨15,16,2,7,false⟩,⟨14,15,2,7,true⟩,⟨13,14,2,7,true⟩,⟨16,13,2,7,true⟩],3⟩,
   []⟩
private def data : Renamed.Data := ⟨#[0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,16,15],⟨#[0,1,2,3,4,5,6,7,8,9,10,11,15,14,13,12],#[0,1,2,3,4,5,6,7,8,9,10,11,15,14,13,12],#[false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false]⟩,#[(0,false),(1,false),(2,false),(3,false),(4,false),(5,false),(6,false),(7,true),(8,false),(9,false)],#[.half,.anchor,(.cut 1),(.cut 3),(.cut 5)]⟩
private def inverse : Sites := #[0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,16,15]

def arrow : ExclusionArrow 2 :=
  Renamed.graphArrow (src:=(0,214)) (dst:=(0,183)) (m:=sourceRecord.model)
    (t:=GroupArrows7df824991adb5d6f.destination.model) (d:=data) (w:=inverse)
    (Original2P0Catalog.hit (by decide +kernel)) GroupArrows7df824991adb5d6f.lookup_dst (by decide +kernel) (by decide +kernel)
    (by decide +kernel) (by decide +kernel) (Renamed.localGeometry_of_leaves (by decide +kernel)) (Renamed.banRows_of_signatures (by decide +kernel))

theorem transfer : IndexedExclusion 2 (0,183) → IndexedExclusion 2 (0,214) := arrow.pull

end PolygonDissection.ExteriorPortWords.Search.GroupArrows7df824991adb5d6f.From2P0L214ToP0L183
#print axioms PolygonDissection.ExteriorPortWords.Search.GroupArrows7df824991adb5d6f.From2P0L214ToP0L183.transfer
