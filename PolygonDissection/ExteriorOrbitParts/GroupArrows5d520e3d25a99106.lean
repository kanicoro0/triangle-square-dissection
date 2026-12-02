import PolygonDissection.ExteriorBanSignatures
import PolygonDissection.ExteriorIndexedArrow
import PolygonDissection.ExteriorLeafTransportCheck
namespace PolygonDissection.ExteriorPortWords.Search.GroupArrows5d520e3d25a99106
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def destination : Record :=
  ⟨14,2,⟨#[⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,2,-6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,3,6⟩,⟨false,2,0⟩],[⟨0,1,0,0,false⟩,⟨1,2,0,0,false⟩,⟨2,3,0,1,false⟩,⟨3,4,0,1,false⟩,⟨4,5,0,2,false⟩,⟨5,0,0,2,false⟩,⟨7,8,1,3,false⟩,⟨8,9,1,3,false⟩,⟨9,10,1,4,false⟩,⟨10,11,1,4,false⟩,⟨11,12,1,5,false⟩,⟨12,13,1,5,false⟩,⟨13,7,1,6,false⟩,⟨1,15,2,7,false⟩,⟨6,1,2,7,true⟩,⟨15,6,2,7,true⟩],3⟩,
   []⟩
theorem lookup_dst : lookup 1 14 2=some destination.model := by decide +kernel
end PolygonDissection.ExteriorPortWords.Search.GroupArrows5d520e3d25a99106

namespace PolygonDissection.ExteriorPortWords.Search.GroupArrows5d520e3d25a99106.From1P14L5ToP14L2
open Renamed
set_option maxRecDepth 100000
set_option maxHeartbeats 0

private def sourceRecord : Record :=
  ⟨14,5,⟨#[⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,2,-6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,3,6⟩,⟨false,2,0⟩],[⟨0,1,0,0,false⟩,⟨1,2,0,0,false⟩,⟨2,3,0,1,false⟩,⟨3,4,0,1,false⟩,⟨4,5,0,2,false⟩,⟨5,0,0,2,false⟩,⟨7,8,1,3,false⟩,⟨8,9,1,3,false⟩,⟨9,10,1,4,false⟩,⟨10,11,1,4,false⟩,⟨11,12,1,5,false⟩,⟨12,13,1,5,false⟩,⟨13,7,1,6,false⟩,⟨3,15,2,7,false⟩,⟨6,3,2,7,true⟩,⟨15,6,2,7,true⟩],3⟩,
   []⟩
private def data : Renamed.Data := ⟨#[4,5,0,1,2,3,6,7,8,9,10,11,12,13,14,15],⟨#[4,5,0,1,2,3,6,7,8,9,10,11,12,13,14,15],#[2,3,4,5,0,1,6,7,8,9,10,11,12,13,14,15],#[false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false]⟩,#[(2,false),(0,false),(1,false),(3,false),(4,false),(5,false),(6,false),(7,false),(8,false),(9,false)],#[.half,.anchor,(.cut 1),(.cut 3),(.cut 5)]⟩
private def inverse : Sites := #[2,3,4,5,0,1,6,7,8,9,10,11,12,13,14,15]

def arrow : ExclusionArrow 1 :=
  Renamed.graphArrow (src:=(14,5)) (dst:=(14,2)) (m:=sourceRecord.model)
    (t:=GroupArrows5d520e3d25a99106.destination.model) (d:=data) (w:=inverse)
    (by decide +kernel) GroupArrows5d520e3d25a99106.lookup_dst (by decide +kernel) (by decide +kernel)
    (by decide +kernel) (by decide +kernel) (Renamed.localGeometry_of_leaves (by decide +kernel)) (Renamed.banRows_of_signatures (by decide +kernel))

theorem transfer : IndexedExclusion 1 (14,2) → IndexedExclusion 1 (14,5) := arrow.pull

end PolygonDissection.ExteriorPortWords.Search.GroupArrows5d520e3d25a99106.From1P14L5ToP14L2
#print axioms PolygonDissection.ExteriorPortWords.Search.GroupArrows5d520e3d25a99106.From1P14L5ToP14L2.transfer

namespace PolygonDissection.ExteriorPortWords.Search.GroupArrows5d520e3d25a99106.From1P14L8ToP14L2
open Renamed
set_option maxRecDepth 100000
set_option maxHeartbeats 0

private def sourceRecord : Record :=
  ⟨14,8,⟨#[⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,2,-6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,3,6⟩,⟨false,2,0⟩],[⟨0,1,0,0,false⟩,⟨1,2,0,0,false⟩,⟨2,3,0,1,false⟩,⟨3,4,0,1,false⟩,⟨4,5,0,2,false⟩,⟨5,0,0,2,false⟩,⟨7,8,1,3,false⟩,⟨8,9,1,3,false⟩,⟨9,10,1,4,false⟩,⟨10,11,1,4,false⟩,⟨11,12,1,5,false⟩,⟨12,13,1,5,false⟩,⟨13,7,1,6,false⟩,⟨5,15,2,7,false⟩,⟨6,5,2,7,true⟩,⟨15,6,2,7,true⟩],3⟩,
   []⟩
private def data : Renamed.Data := ⟨#[0,5,4,3,2,1,6,7,8,9,10,11,12,13,14,15],⟨#[5,4,3,2,1,0,6,7,8,9,10,11,12,13,14,15],#[5,4,3,2,1,0,6,7,8,9,10,11,12,13,14,15],#[true,true,true,true,true,true,false,false,false,false,false,false,false,false,false,false]⟩,#[(2,false),(1,false),(0,false),(3,false),(4,false),(5,false),(6,false),(7,false),(8,false),(9,false)],#[.half,.anchor,(.cut 1),(.cut 3),(.cut 5)]⟩
private def inverse : Sites := #[0,5,4,3,2,1,6,7,8,9,10,11,12,13,14,15]

def arrow : ExclusionArrow 1 :=
  Renamed.graphArrow (src:=(14,8)) (dst:=(14,2)) (m:=sourceRecord.model)
    (t:=GroupArrows5d520e3d25a99106.destination.model) (d:=data) (w:=inverse)
    (by decide +kernel) GroupArrows5d520e3d25a99106.lookup_dst (by decide +kernel) (by decide +kernel)
    (by decide +kernel) (by decide +kernel) (Renamed.localGeometry_of_leaves (by decide +kernel)) (Renamed.banRows_of_signatures (by decide +kernel))

theorem transfer : IndexedExclusion 1 (14,2) → IndexedExclusion 1 (14,8) := arrow.pull

end PolygonDissection.ExteriorPortWords.Search.GroupArrows5d520e3d25a99106.From1P14L8ToP14L2
#print axioms PolygonDissection.ExteriorPortWords.Search.GroupArrows5d520e3d25a99106.From1P14L8ToP14L2.transfer

namespace PolygonDissection.ExteriorPortWords.Search.GroupArrows5d520e3d25a99106.From1P14L9ToP14L2
open Renamed
set_option maxRecDepth 100000
set_option maxHeartbeats 0

private def sourceRecord : Record :=
  ⟨14,9,⟨#[⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,2,-6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,3,6⟩,⟨false,2,0⟩],[⟨0,1,0,0,false⟩,⟨1,2,0,0,false⟩,⟨2,3,0,1,false⟩,⟨3,4,0,1,false⟩,⟨4,5,0,2,false⟩,⟨5,0,0,2,false⟩,⟨7,8,1,3,false⟩,⟨8,9,1,3,false⟩,⟨9,10,1,4,false⟩,⟨10,11,1,4,false⟩,⟨11,12,1,5,false⟩,⟨12,13,1,5,false⟩,⟨13,7,1,6,false⟩,⟨15,1,2,7,false⟩,⟨6,15,2,7,true⟩,⟨1,6,2,7,true⟩],3⟩,
   []⟩
private def data : Renamed.Data := ⟨#[0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15],⟨#[0,1,2,3,4,5,6,7,8,9,10,11,12,13,15,14],#[0,1,2,3,4,5,6,7,8,9,10,11,12,13,15,14],#[false,false,false,false,false,false,false,false,false,false,false,false,false,true,true,true]⟩,#[(0,false),(1,false),(2,false),(3,false),(4,false),(5,false),(6,false),(7,false),(8,false),(9,false)],#[.half,.anchor,(.cut 1),(.cut 3),(.cut 5)]⟩
private def inverse : Sites := #[0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15]

def arrow : ExclusionArrow 1 :=
  Renamed.graphArrow (src:=(14,9)) (dst:=(14,2)) (m:=sourceRecord.model)
    (t:=GroupArrows5d520e3d25a99106.destination.model) (d:=data) (w:=inverse)
    (by decide +kernel) GroupArrows5d520e3d25a99106.lookup_dst (by decide +kernel) (by decide +kernel)
    (by decide +kernel) (by decide +kernel) (Renamed.localGeometry_of_leaves (by decide +kernel)) (Renamed.banRows_of_signatures (by decide +kernel))

theorem transfer : IndexedExclusion 1 (14,2) → IndexedExclusion 1 (14,9) := arrow.pull

end PolygonDissection.ExteriorPortWords.Search.GroupArrows5d520e3d25a99106.From1P14L9ToP14L2
#print axioms PolygonDissection.ExteriorPortWords.Search.GroupArrows5d520e3d25a99106.From1P14L9ToP14L2.transfer

namespace PolygonDissection.ExteriorPortWords.Search.GroupArrows5d520e3d25a99106.From1P14L10ToP14L2
open Renamed
set_option maxRecDepth 100000
set_option maxHeartbeats 0

private def sourceRecord : Record :=
  ⟨14,10,⟨#[⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,2,-6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,3,6⟩,⟨false,2,0⟩],[⟨0,1,0,0,false⟩,⟨1,2,0,0,false⟩,⟨2,3,0,1,false⟩,⟨3,4,0,1,false⟩,⟨4,5,0,2,false⟩,⟨5,0,0,2,false⟩,⟨7,8,1,3,false⟩,⟨8,9,1,3,false⟩,⟨9,10,1,4,false⟩,⟨10,11,1,4,false⟩,⟨11,12,1,5,false⟩,⟨12,13,1,5,false⟩,⟨13,7,1,6,false⟩,⟨15,3,2,7,false⟩,⟨6,15,2,7,true⟩,⟨3,6,2,7,true⟩],3⟩,
   []⟩
private def data : Renamed.Data := ⟨#[4,5,0,1,2,3,6,7,8,9,10,11,12,13,14,15],⟨#[4,5,0,1,2,3,6,7,8,9,10,11,12,13,15,14],#[2,3,4,5,0,1,6,7,8,9,10,11,12,13,15,14],#[false,false,false,false,false,false,false,false,false,false,false,false,false,true,true,true]⟩,#[(2,false),(0,false),(1,false),(3,false),(4,false),(5,false),(6,false),(7,false),(8,false),(9,false)],#[.half,.anchor,(.cut 1),(.cut 3),(.cut 5)]⟩
private def inverse : Sites := #[2,3,4,5,0,1,6,7,8,9,10,11,12,13,14,15]

def arrow : ExclusionArrow 1 :=
  Renamed.graphArrow (src:=(14,10)) (dst:=(14,2)) (m:=sourceRecord.model)
    (t:=GroupArrows5d520e3d25a99106.destination.model) (d:=data) (w:=inverse)
    (by decide +kernel) GroupArrows5d520e3d25a99106.lookup_dst (by decide +kernel) (by decide +kernel)
    (by decide +kernel) (by decide +kernel) (Renamed.localGeometry_of_leaves (by decide +kernel)) (Renamed.banRows_of_signatures (by decide +kernel))

theorem transfer : IndexedExclusion 1 (14,2) → IndexedExclusion 1 (14,10) := arrow.pull

end PolygonDissection.ExteriorPortWords.Search.GroupArrows5d520e3d25a99106.From1P14L10ToP14L2
#print axioms PolygonDissection.ExteriorPortWords.Search.GroupArrows5d520e3d25a99106.From1P14L10ToP14L2.transfer

namespace PolygonDissection.ExteriorPortWords.Search.GroupArrows5d520e3d25a99106.From1P14L11ToP14L2
open Renamed
set_option maxRecDepth 100000
set_option maxHeartbeats 0

private def sourceRecord : Record :=
  ⟨14,11,⟨#[⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,2,-6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,3,6⟩,⟨false,2,0⟩],[⟨0,1,0,0,false⟩,⟨1,2,0,0,false⟩,⟨2,3,0,1,false⟩,⟨3,4,0,1,false⟩,⟨4,5,0,2,false⟩,⟨5,0,0,2,false⟩,⟨7,8,1,3,false⟩,⟨8,9,1,3,false⟩,⟨9,10,1,4,false⟩,⟨10,11,1,4,false⟩,⟨11,12,1,5,false⟩,⟨12,13,1,5,false⟩,⟨13,7,1,6,false⟩,⟨15,5,2,7,false⟩,⟨6,15,2,7,true⟩,⟨5,6,2,7,true⟩],3⟩,
   []⟩
private def data : Renamed.Data := ⟨#[0,5,4,3,2,1,6,7,8,9,10,11,12,13,14,15],⟨#[5,4,3,2,1,0,6,7,8,9,10,11,12,13,15,14],#[5,4,3,2,1,0,6,7,8,9,10,11,12,13,15,14],#[true,true,true,true,true,true,false,false,false,false,false,false,false,true,true,true]⟩,#[(2,false),(1,false),(0,false),(3,false),(4,false),(5,false),(6,false),(7,false),(8,false),(9,false)],#[.half,.anchor,(.cut 1),(.cut 3),(.cut 5)]⟩
private def inverse : Sites := #[0,5,4,3,2,1,6,7,8,9,10,11,12,13,14,15]

def arrow : ExclusionArrow 1 :=
  Renamed.graphArrow (src:=(14,11)) (dst:=(14,2)) (m:=sourceRecord.model)
    (t:=GroupArrows5d520e3d25a99106.destination.model) (d:=data) (w:=inverse)
    (by decide +kernel) GroupArrows5d520e3d25a99106.lookup_dst (by decide +kernel) (by decide +kernel)
    (by decide +kernel) (by decide +kernel) (Renamed.localGeometry_of_leaves (by decide +kernel)) (Renamed.banRows_of_signatures (by decide +kernel))

theorem transfer : IndexedExclusion 1 (14,2) → IndexedExclusion 1 (14,11) := arrow.pull

end PolygonDissection.ExteriorPortWords.Search.GroupArrows5d520e3d25a99106.From1P14L11ToP14L2
#print axioms PolygonDissection.ExteriorPortWords.Search.GroupArrows5d520e3d25a99106.From1P14L11ToP14L2.transfer
