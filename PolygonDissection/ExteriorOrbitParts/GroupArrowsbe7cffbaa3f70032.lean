import PolygonDissection.ExteriorBanSignatures
import PolygonDissection.ExteriorIndexedArrow
import PolygonDissection.ExteriorLeafTransportCheck
namespace PolygonDissection.ExteriorPortWords.Search.GroupArrowsbe7cffbaa3f70032
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def destination : Record :=
  ⟨14,0,⟨#[⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,2,-6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,3,6⟩],[⟨0,1,0,0,false⟩,⟨1,2,0,0,false⟩,⟨2,3,0,1,false⟩,⟨3,4,0,1,false⟩,⟨4,5,0,2,false⟩,⟨5,0,0,2,false⟩,⟨7,8,1,3,false⟩,⟨8,9,1,3,false⟩,⟨9,10,1,4,false⟩,⟨10,11,1,4,false⟩,⟨11,12,1,5,false⟩,⟨12,13,1,5,false⟩,⟨13,7,1,6,false⟩,⟨1,3,2,7,false⟩,⟨6,1,2,7,true⟩,⟨3,6,2,7,true⟩],3⟩,
   []⟩
theorem lookup_dst : lookup 1 14 0=some destination.model := by decide +kernel
end PolygonDissection.ExteriorPortWords.Search.GroupArrowsbe7cffbaa3f70032

namespace PolygonDissection.ExteriorPortWords.Search.GroupArrowsbe7cffbaa3f70032.From1P14L1ToP14L0
open Renamed
set_option maxRecDepth 100000
set_option maxHeartbeats 0

private def sourceRecord : Record :=
  ⟨14,1,⟨#[⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,2,-6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,3,6⟩],[⟨0,1,0,0,false⟩,⟨1,2,0,0,false⟩,⟨2,3,0,1,false⟩,⟨3,4,0,1,false⟩,⟨4,5,0,2,false⟩,⟨5,0,0,2,false⟩,⟨7,8,1,3,false⟩,⟨8,9,1,3,false⟩,⟨9,10,1,4,false⟩,⟨10,11,1,4,false⟩,⟨11,12,1,5,false⟩,⟨12,13,1,5,false⟩,⟨13,7,1,6,false⟩,⟨1,5,2,7,false⟩,⟨6,1,2,7,true⟩,⟨5,6,2,7,true⟩],3⟩,
   []⟩
private def data : Renamed.Data := ⟨#[2,3,4,5,0,1,6,7,8,9,10,11,12,13,14],⟨#[2,3,4,5,0,1,6,7,8,9,10,11,12,13,15,14],#[4,5,0,1,2,3,6,7,8,9,10,11,12,13,15,14],#[false,false,false,false,false,false,false,false,false,false,false,false,false,true,true,true]⟩,#[(1,false),(2,false),(0,false),(3,false),(4,false),(5,false),(6,false),(7,false),(8,false),(9,false)],#[.half,.anchor,(.cut 1),(.cut 3),(.cut 5)]⟩
private def inverse : Sites := #[4,5,0,1,2,3,6,7,8,9,10,11,12,13,14]

def arrow : ExclusionArrow 1 :=
  Renamed.graphArrow (src:=(14,1)) (dst:=(14,0)) (m:=sourceRecord.model)
    (t:=GroupArrowsbe7cffbaa3f70032.destination.model) (d:=data) (w:=inverse)
    (by decide +kernel) GroupArrowsbe7cffbaa3f70032.lookup_dst (by decide +kernel) (by decide +kernel)
    (by decide +kernel) (by decide +kernel) (Renamed.localGeometry_of_leaves (by decide +kernel)) (Renamed.banRows_of_signatures (by decide +kernel))

theorem transfer : IndexedExclusion 1 (14,0) → IndexedExclusion 1 (14,1) := arrow.pull

end PolygonDissection.ExteriorPortWords.Search.GroupArrowsbe7cffbaa3f70032.From1P14L1ToP14L0
#print axioms PolygonDissection.ExteriorPortWords.Search.GroupArrowsbe7cffbaa3f70032.From1P14L1ToP14L0.transfer

namespace PolygonDissection.ExteriorPortWords.Search.GroupArrowsbe7cffbaa3f70032.From1P14L3ToP14L0
open Renamed
set_option maxRecDepth 100000
set_option maxHeartbeats 0

private def sourceRecord : Record :=
  ⟨14,3,⟨#[⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,2,-6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,3,6⟩],[⟨0,1,0,0,false⟩,⟨1,2,0,0,false⟩,⟨2,3,0,1,false⟩,⟨3,4,0,1,false⟩,⟨4,5,0,2,false⟩,⟨5,0,0,2,false⟩,⟨7,8,1,3,false⟩,⟨8,9,1,3,false⟩,⟨9,10,1,4,false⟩,⟨10,11,1,4,false⟩,⟨11,12,1,5,false⟩,⟨12,13,1,5,false⟩,⟨13,7,1,6,false⟩,⟨3,1,2,7,false⟩,⟨6,3,2,7,true⟩,⟨1,6,2,7,true⟩],3⟩,
   []⟩
private def data : Renamed.Data := ⟨#[0,1,2,3,4,5,6,7,8,9,10,11,12,13,14],⟨#[0,1,2,3,4,5,6,7,8,9,10,11,12,13,15,14],#[0,1,2,3,4,5,6,7,8,9,10,11,12,13,15,14],#[false,false,false,false,false,false,false,false,false,false,false,false,false,true,true,true]⟩,#[(0,false),(1,false),(2,false),(3,false),(4,false),(5,false),(6,false),(7,false),(8,false),(9,false)],#[.half,.anchor,(.cut 1),(.cut 3),(.cut 5)]⟩
private def inverse : Sites := #[0,1,2,3,4,5,6,7,8,9,10,11,12,13,14]

def arrow : ExclusionArrow 1 :=
  Renamed.graphArrow (src:=(14,3)) (dst:=(14,0)) (m:=sourceRecord.model)
    (t:=GroupArrowsbe7cffbaa3f70032.destination.model) (d:=data) (w:=inverse)
    (by decide +kernel) GroupArrowsbe7cffbaa3f70032.lookup_dst (by decide +kernel) (by decide +kernel)
    (by decide +kernel) (by decide +kernel) (Renamed.localGeometry_of_leaves (by decide +kernel)) (Renamed.banRows_of_signatures (by decide +kernel))

theorem transfer : IndexedExclusion 1 (14,0) → IndexedExclusion 1 (14,3) := arrow.pull

end PolygonDissection.ExteriorPortWords.Search.GroupArrowsbe7cffbaa3f70032.From1P14L3ToP14L0
#print axioms PolygonDissection.ExteriorPortWords.Search.GroupArrowsbe7cffbaa3f70032.From1P14L3ToP14L0.transfer

namespace PolygonDissection.ExteriorPortWords.Search.GroupArrowsbe7cffbaa3f70032.From1P14L4ToP14L0
open Renamed
set_option maxRecDepth 100000
set_option maxHeartbeats 0

private def sourceRecord : Record :=
  ⟨14,4,⟨#[⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,2,-6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,3,6⟩],[⟨0,1,0,0,false⟩,⟨1,2,0,0,false⟩,⟨2,3,0,1,false⟩,⟨3,4,0,1,false⟩,⟨4,5,0,2,false⟩,⟨5,0,0,2,false⟩,⟨7,8,1,3,false⟩,⟨8,9,1,3,false⟩,⟨9,10,1,4,false⟩,⟨10,11,1,4,false⟩,⟨11,12,1,5,false⟩,⟨12,13,1,5,false⟩,⟨13,7,1,6,false⟩,⟨3,5,2,7,false⟩,⟨6,3,2,7,true⟩,⟨5,6,2,7,true⟩],3⟩,
   []⟩
private def data : Renamed.Data := ⟨#[0,5,4,3,2,1,6,7,8,9,10,11,12,13,14],⟨#[5,4,3,2,1,0,6,7,8,9,10,11,12,13,15,14],#[5,4,3,2,1,0,6,7,8,9,10,11,12,13,15,14],#[true,true,true,true,true,true,false,false,false,false,false,false,false,true,true,true]⟩,#[(2,false),(1,false),(0,false),(3,false),(4,false),(5,false),(6,false),(7,false),(8,false),(9,false)],#[.half,.anchor,(.cut 1),(.cut 3),(.cut 5)]⟩
private def inverse : Sites := #[0,5,4,3,2,1,6,7,8,9,10,11,12,13,14]

def arrow : ExclusionArrow 1 :=
  Renamed.graphArrow (src:=(14,4)) (dst:=(14,0)) (m:=sourceRecord.model)
    (t:=GroupArrowsbe7cffbaa3f70032.destination.model) (d:=data) (w:=inverse)
    (by decide +kernel) GroupArrowsbe7cffbaa3f70032.lookup_dst (by decide +kernel) (by decide +kernel)
    (by decide +kernel) (by decide +kernel) (Renamed.localGeometry_of_leaves (by decide +kernel)) (Renamed.banRows_of_signatures (by decide +kernel))

theorem transfer : IndexedExclusion 1 (14,0) → IndexedExclusion 1 (14,4) := arrow.pull

end PolygonDissection.ExteriorPortWords.Search.GroupArrowsbe7cffbaa3f70032.From1P14L4ToP14L0
#print axioms PolygonDissection.ExteriorPortWords.Search.GroupArrowsbe7cffbaa3f70032.From1P14L4ToP14L0.transfer

namespace PolygonDissection.ExteriorPortWords.Search.GroupArrowsbe7cffbaa3f70032.From1P14L6ToP14L0
open Renamed
set_option maxRecDepth 100000
set_option maxHeartbeats 0

private def sourceRecord : Record :=
  ⟨14,6,⟨#[⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,2,-6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,3,6⟩],[⟨0,1,0,0,false⟩,⟨1,2,0,0,false⟩,⟨2,3,0,1,false⟩,⟨3,4,0,1,false⟩,⟨4,5,0,2,false⟩,⟨5,0,0,2,false⟩,⟨7,8,1,3,false⟩,⟨8,9,1,3,false⟩,⟨9,10,1,4,false⟩,⟨10,11,1,4,false⟩,⟨11,12,1,5,false⟩,⟨12,13,1,5,false⟩,⟨13,7,1,6,false⟩,⟨5,1,2,7,false⟩,⟨6,5,2,7,true⟩,⟨1,6,2,7,true⟩],3⟩,
   []⟩
private def data : Renamed.Data := ⟨#[2,3,4,5,0,1,6,7,8,9,10,11,12,13,14],⟨#[2,3,4,5,0,1,6,7,8,9,10,11,12,13,14,15],#[4,5,0,1,2,3,6,7,8,9,10,11,12,13,14,15],#[false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false]⟩,#[(1,false),(2,false),(0,false),(3,false),(4,false),(5,false),(6,false),(7,false),(8,false),(9,false)],#[.half,.anchor,(.cut 1),(.cut 3),(.cut 5)]⟩
private def inverse : Sites := #[4,5,0,1,2,3,6,7,8,9,10,11,12,13,14]

def arrow : ExclusionArrow 1 :=
  Renamed.graphArrow (src:=(14,6)) (dst:=(14,0)) (m:=sourceRecord.model)
    (t:=GroupArrowsbe7cffbaa3f70032.destination.model) (d:=data) (w:=inverse)
    (by decide +kernel) GroupArrowsbe7cffbaa3f70032.lookup_dst (by decide +kernel) (by decide +kernel)
    (by decide +kernel) (by decide +kernel) (Renamed.localGeometry_of_leaves (by decide +kernel)) (Renamed.banRows_of_signatures (by decide +kernel))

theorem transfer : IndexedExclusion 1 (14,0) → IndexedExclusion 1 (14,6) := arrow.pull

end PolygonDissection.ExteriorPortWords.Search.GroupArrowsbe7cffbaa3f70032.From1P14L6ToP14L0
#print axioms PolygonDissection.ExteriorPortWords.Search.GroupArrowsbe7cffbaa3f70032.From1P14L6ToP14L0.transfer

namespace PolygonDissection.ExteriorPortWords.Search.GroupArrowsbe7cffbaa3f70032.From1P14L7ToP14L0
open Renamed
set_option maxRecDepth 100000
set_option maxHeartbeats 0

private def sourceRecord : Record :=
  ⟨14,7,⟨#[⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,2,-6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,3,6⟩],[⟨0,1,0,0,false⟩,⟨1,2,0,0,false⟩,⟨2,3,0,1,false⟩,⟨3,4,0,1,false⟩,⟨4,5,0,2,false⟩,⟨5,0,0,2,false⟩,⟨7,8,1,3,false⟩,⟨8,9,1,3,false⟩,⟨9,10,1,4,false⟩,⟨10,11,1,4,false⟩,⟨11,12,1,5,false⟩,⟨12,13,1,5,false⟩,⟨13,7,1,6,false⟩,⟨5,3,2,7,false⟩,⟨6,5,2,7,true⟩,⟨3,6,2,7,true⟩],3⟩,
   []⟩
private def data : Renamed.Data := ⟨#[0,5,4,3,2,1,6,7,8,9,10,11,12,13,14],⟨#[5,4,3,2,1,0,6,7,8,9,10,11,12,13,14,15],#[5,4,3,2,1,0,6,7,8,9,10,11,12,13,14,15],#[true,true,true,true,true,true,false,false,false,false,false,false,false,false,false,false]⟩,#[(2,false),(1,false),(0,false),(3,false),(4,false),(5,false),(6,false),(7,false),(8,false),(9,false)],#[.half,.anchor,(.cut 1),(.cut 3),(.cut 5)]⟩
private def inverse : Sites := #[0,5,4,3,2,1,6,7,8,9,10,11,12,13,14]

def arrow : ExclusionArrow 1 :=
  Renamed.graphArrow (src:=(14,7)) (dst:=(14,0)) (m:=sourceRecord.model)
    (t:=GroupArrowsbe7cffbaa3f70032.destination.model) (d:=data) (w:=inverse)
    (by decide +kernel) GroupArrowsbe7cffbaa3f70032.lookup_dst (by decide +kernel) (by decide +kernel)
    (by decide +kernel) (by decide +kernel) (Renamed.localGeometry_of_leaves (by decide +kernel)) (Renamed.banRows_of_signatures (by decide +kernel))

theorem transfer : IndexedExclusion 1 (14,0) → IndexedExclusion 1 (14,7) := arrow.pull

end PolygonDissection.ExteriorPortWords.Search.GroupArrowsbe7cffbaa3f70032.From1P14L7ToP14L0
#print axioms PolygonDissection.ExteriorPortWords.Search.GroupArrowsbe7cffbaa3f70032.From1P14L7ToP14L0.transfer
