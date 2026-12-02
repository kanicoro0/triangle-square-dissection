import PolygonDissection.ExteriorBanSignatures
import PolygonDissection.ExteriorIndexedArrow
import PolygonDissection.ExteriorLeafTransportCheck
namespace PolygonDissection.ExteriorPortWords.Search.GroupArrows3c93571e918f400b
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def destination : Record :=
  ⟨15,0,⟨#[⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,2,-6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,3,12⟩,⟨true,1,3⟩],[⟨0,1,0,0,false⟩,⟨1,2,0,0,false⟩,⟨2,3,0,1,false⟩,⟨3,4,0,1,false⟩,⟨4,5,0,2,false⟩,⟨5,0,0,2,false⟩,⟨7,8,1,3,false⟩,⟨8,9,1,3,false⟩,⟨9,10,1,4,false⟩,⟨10,11,1,4,false⟩,⟨11,12,1,5,false⟩,⟨12,13,1,5,false⟩,⟨13,7,1,6,false⟩,⟨1,3,2,7,false⟩,⟨6,1,2,7,true⟩,⟨3,6,2,7,true⟩],3⟩,
   []⟩
theorem lookup_dst : lookup 1 15 0=some destination.model := by decide +kernel
end PolygonDissection.ExteriorPortWords.Search.GroupArrows3c93571e918f400b

namespace PolygonDissection.ExteriorPortWords.Search.GroupArrows3c93571e918f400b.From1P15L1ToP15L0
open Renamed
set_option maxRecDepth 100000
set_option maxHeartbeats 0

private def sourceRecord : Record :=
  ⟨15,1,⟨#[⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,2,-6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,3,12⟩,⟨true,1,3⟩],[⟨0,1,0,0,false⟩,⟨1,2,0,0,false⟩,⟨2,3,0,1,false⟩,⟨3,4,0,1,false⟩,⟨4,5,0,2,false⟩,⟨5,0,0,2,false⟩,⟨7,8,1,3,false⟩,⟨8,9,1,3,false⟩,⟨9,10,1,4,false⟩,⟨10,11,1,4,false⟩,⟨11,12,1,5,false⟩,⟨12,13,1,5,false⟩,⟨13,7,1,6,false⟩,⟨1,5,2,7,false⟩,⟨6,1,2,7,true⟩,⟨5,6,2,7,true⟩],3⟩,
   []⟩
private def data : Renamed.Data := ⟨#[2,3,4,5,0,1,6,7,8,9,10,11,12,13],⟨#[2,3,4,5,0,1,6,7,8,9,10,11,12,13,15,14],#[4,5,0,1,2,3,6,7,8,9,10,11,12,13,15,14],#[false,false,false,false,false,false,false,false,false,false,false,false,false,true,true,true]⟩,#[(1,false),(2,false),(0,false),(3,false),(4,false),(5,false),(6,false),(7,false),(8,false),(9,false)],#[.half,.anchor,(.cut 1),(.cut 3),(.cut 5)]⟩
private def inverse : Sites := #[4,5,0,1,2,3,6,7,8,9,10,11,12,13]

def arrow : ExclusionArrow 1 :=
  Renamed.graphArrow (src:=(15,1)) (dst:=(15,0)) (m:=sourceRecord.model)
    (t:=GroupArrows3c93571e918f400b.destination.model) (d:=data) (w:=inverse)
    (by decide +kernel) GroupArrows3c93571e918f400b.lookup_dst (by decide +kernel) (by decide +kernel)
    (by decide +kernel) (by decide +kernel) (Renamed.localGeometry_of_leaves (by decide +kernel)) (Renamed.banRows_of_signatures (by decide +kernel))

theorem transfer : IndexedExclusion 1 (15,0) → IndexedExclusion 1 (15,1) := arrow.pull

end PolygonDissection.ExteriorPortWords.Search.GroupArrows3c93571e918f400b.From1P15L1ToP15L0
#print axioms PolygonDissection.ExteriorPortWords.Search.GroupArrows3c93571e918f400b.From1P15L1ToP15L0.transfer

namespace PolygonDissection.ExteriorPortWords.Search.GroupArrows3c93571e918f400b.From1P15L4ToP15L0
open Renamed
set_option maxRecDepth 100000
set_option maxHeartbeats 0

private def sourceRecord : Record :=
  ⟨15,4,⟨#[⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,2,-6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,3,12⟩,⟨true,1,3⟩],[⟨0,1,0,0,false⟩,⟨1,2,0,0,false⟩,⟨2,3,0,1,false⟩,⟨3,4,0,1,false⟩,⟨4,5,0,2,false⟩,⟨5,0,0,2,false⟩,⟨7,8,1,3,false⟩,⟨8,9,1,3,false⟩,⟨9,10,1,4,false⟩,⟨10,11,1,4,false⟩,⟨11,12,1,5,false⟩,⟨12,13,1,5,false⟩,⟨13,7,1,6,false⟩,⟨3,5,2,7,false⟩,⟨6,3,2,7,true⟩,⟨5,6,2,7,true⟩],3⟩,
   []⟩
private def data : Renamed.Data := ⟨#[0,5,4,3,2,1,6,7,8,9,10,11,12,13],⟨#[5,4,3,2,1,0,6,7,8,9,10,11,12,13,15,14],#[5,4,3,2,1,0,6,7,8,9,10,11,12,13,15,14],#[true,true,true,true,true,true,false,false,false,false,false,false,false,true,true,true]⟩,#[(2,false),(1,false),(0,false),(3,false),(4,false),(5,false),(6,false),(7,false),(8,false),(9,false)],#[.half,.anchor,(.cut 1),(.cut 3),(.cut 5)]⟩
private def inverse : Sites := #[0,5,4,3,2,1,6,7,8,9,10,11,12,13]

def arrow : ExclusionArrow 1 :=
  Renamed.graphArrow (src:=(15,4)) (dst:=(15,0)) (m:=sourceRecord.model)
    (t:=GroupArrows3c93571e918f400b.destination.model) (d:=data) (w:=inverse)
    (by decide +kernel) GroupArrows3c93571e918f400b.lookup_dst (by decide +kernel) (by decide +kernel)
    (by decide +kernel) (by decide +kernel) (Renamed.localGeometry_of_leaves (by decide +kernel)) (Renamed.banRows_of_signatures (by decide +kernel))

theorem transfer : IndexedExclusion 1 (15,0) → IndexedExclusion 1 (15,4) := arrow.pull

end PolygonDissection.ExteriorPortWords.Search.GroupArrows3c93571e918f400b.From1P15L4ToP15L0
#print axioms PolygonDissection.ExteriorPortWords.Search.GroupArrows3c93571e918f400b.From1P15L4ToP15L0.transfer

namespace PolygonDissection.ExteriorPortWords.Search.GroupArrows3c93571e918f400b.From1P15L6ToP15L0
open Renamed
set_option maxRecDepth 100000
set_option maxHeartbeats 0

private def sourceRecord : Record :=
  ⟨15,6,⟨#[⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,2,-6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,3,12⟩,⟨true,1,3⟩],[⟨0,1,0,0,false⟩,⟨1,2,0,0,false⟩,⟨2,3,0,1,false⟩,⟨3,4,0,1,false⟩,⟨4,5,0,2,false⟩,⟨5,0,0,2,false⟩,⟨7,8,1,3,false⟩,⟨8,9,1,3,false⟩,⟨9,10,1,4,false⟩,⟨10,11,1,4,false⟩,⟨11,12,1,5,false⟩,⟨12,13,1,5,false⟩,⟨13,7,1,6,false⟩,⟨5,1,2,7,false⟩,⟨6,5,2,7,true⟩,⟨1,6,2,7,true⟩],3⟩,
   []⟩
private def data : Renamed.Data := ⟨#[2,3,4,5,0,1,6,7,8,9,10,11,12,13],⟨#[2,3,4,5,0,1,6,7,8,9,10,11,12,13,14,15],#[4,5,0,1,2,3,6,7,8,9,10,11,12,13,14,15],#[false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false]⟩,#[(1,false),(2,false),(0,false),(3,false),(4,false),(5,false),(6,false),(7,false),(8,false),(9,false)],#[.half,.anchor,(.cut 1),(.cut 3),(.cut 5)]⟩
private def inverse : Sites := #[4,5,0,1,2,3,6,7,8,9,10,11,12,13]

def arrow : ExclusionArrow 1 :=
  Renamed.graphArrow (src:=(15,6)) (dst:=(15,0)) (m:=sourceRecord.model)
    (t:=GroupArrows3c93571e918f400b.destination.model) (d:=data) (w:=inverse)
    (by decide +kernel) GroupArrows3c93571e918f400b.lookup_dst (by decide +kernel) (by decide +kernel)
    (by decide +kernel) (by decide +kernel) (Renamed.localGeometry_of_leaves (by decide +kernel)) (Renamed.banRows_of_signatures (by decide +kernel))

theorem transfer : IndexedExclusion 1 (15,0) → IndexedExclusion 1 (15,6) := arrow.pull

end PolygonDissection.ExteriorPortWords.Search.GroupArrows3c93571e918f400b.From1P15L6ToP15L0
#print axioms PolygonDissection.ExteriorPortWords.Search.GroupArrows3c93571e918f400b.From1P15L6ToP15L0.transfer

namespace PolygonDissection.ExteriorPortWords.Search.GroupArrows3c93571e918f400b.From1P15L7ToP15L0
open Renamed
set_option maxRecDepth 100000
set_option maxHeartbeats 0

private def sourceRecord : Record :=
  ⟨15,7,⟨#[⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,2,-6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,3,12⟩,⟨true,1,3⟩],[⟨0,1,0,0,false⟩,⟨1,2,0,0,false⟩,⟨2,3,0,1,false⟩,⟨3,4,0,1,false⟩,⟨4,5,0,2,false⟩,⟨5,0,0,2,false⟩,⟨7,8,1,3,false⟩,⟨8,9,1,3,false⟩,⟨9,10,1,4,false⟩,⟨10,11,1,4,false⟩,⟨11,12,1,5,false⟩,⟨12,13,1,5,false⟩,⟨13,7,1,6,false⟩,⟨5,3,2,7,false⟩,⟨6,5,2,7,true⟩,⟨3,6,2,7,true⟩],3⟩,
   []⟩
private def data : Renamed.Data := ⟨#[0,5,4,3,2,1,6,7,8,9,10,11,12,13],⟨#[5,4,3,2,1,0,6,7,8,9,10,11,12,13,14,15],#[5,4,3,2,1,0,6,7,8,9,10,11,12,13,14,15],#[true,true,true,true,true,true,false,false,false,false,false,false,false,false,false,false]⟩,#[(2,false),(1,false),(0,false),(3,false),(4,false),(5,false),(6,false),(7,false),(8,false),(9,false)],#[.half,.anchor,(.cut 1),(.cut 3),(.cut 5)]⟩
private def inverse : Sites := #[0,5,4,3,2,1,6,7,8,9,10,11,12,13]

def arrow : ExclusionArrow 1 :=
  Renamed.graphArrow (src:=(15,7)) (dst:=(15,0)) (m:=sourceRecord.model)
    (t:=GroupArrows3c93571e918f400b.destination.model) (d:=data) (w:=inverse)
    (by decide +kernel) GroupArrows3c93571e918f400b.lookup_dst (by decide +kernel) (by decide +kernel)
    (by decide +kernel) (by decide +kernel) (Renamed.localGeometry_of_leaves (by decide +kernel)) (Renamed.banRows_of_signatures (by decide +kernel))

theorem transfer : IndexedExclusion 1 (15,0) → IndexedExclusion 1 (15,7) := arrow.pull

end PolygonDissection.ExteriorPortWords.Search.GroupArrows3c93571e918f400b.From1P15L7ToP15L0
#print axioms PolygonDissection.ExteriorPortWords.Search.GroupArrows3c93571e918f400b.From1P15L7ToP15L0.transfer

namespace PolygonDissection.ExteriorPortWords.Search.GroupArrows3c93571e918f400b.From1P19L0ToP15L0
open Renamed
set_option maxRecDepth 100000
set_option maxHeartbeats 0

private def sourceRecord : Record :=
  ⟨19,0,⟨#[⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,2,-6⟩,⟨true,1,3⟩,⟨true,3,12⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩],[⟨0,1,0,0,false⟩,⟨1,2,0,0,false⟩,⟨2,3,0,1,false⟩,⟨3,4,0,1,false⟩,⟨4,5,0,2,false⟩,⟨5,0,0,2,false⟩,⟨7,8,1,3,false⟩,⟨8,9,1,3,false⟩,⟨9,10,1,4,false⟩,⟨10,11,1,4,false⟩,⟨11,12,1,5,false⟩,⟨12,13,1,5,false⟩,⟨13,7,1,6,false⟩,⟨1,3,2,7,false⟩,⟨6,1,2,7,true⟩,⟨3,6,2,7,true⟩],3⟩,
   []⟩
private def data : Renamed.Data := ⟨#[0,1,2,3,4,5,6,13,12,11,10,9,8,7],⟨#[0,1,2,3,4,5,11,10,9,8,7,6,12,13,14,15],#[0,1,2,3,4,5,11,10,9,8,7,6,12,13,14,15],#[false,false,false,false,false,false,true,true,true,true,true,true,true,false,false,false]⟩,#[(0,false),(1,false),(2,false),(5,false),(4,false),(3,false),(6,false),(7,false),(8,false),(9,false)],#[.half,.anchor,(.cut 1),(.cut 3),(.cut 5)]⟩
private def inverse : Sites := #[0,1,2,3,4,5,6,13,12,11,10,9,8,7]

def arrow : ExclusionArrow 1 :=
  Renamed.graphArrow (src:=(19,0)) (dst:=(15,0)) (m:=sourceRecord.model)
    (t:=GroupArrows3c93571e918f400b.destination.model) (d:=data) (w:=inverse)
    (by decide +kernel) GroupArrows3c93571e918f400b.lookup_dst (by decide +kernel) (by decide +kernel)
    (by decide +kernel) (by decide +kernel) (Renamed.localGeometry_of_leaves (by decide +kernel)) (Renamed.banRows_of_signatures (by decide +kernel))

theorem transfer : IndexedExclusion 1 (15,0) → IndexedExclusion 1 (19,0) := arrow.pull

end PolygonDissection.ExteriorPortWords.Search.GroupArrows3c93571e918f400b.From1P19L0ToP15L0
#print axioms PolygonDissection.ExteriorPortWords.Search.GroupArrows3c93571e918f400b.From1P19L0ToP15L0.transfer

namespace PolygonDissection.ExteriorPortWords.Search.GroupArrows3c93571e918f400b.From1P19L1ToP15L0
open Renamed
set_option maxRecDepth 100000
set_option maxHeartbeats 0

private def sourceRecord : Record :=
  ⟨19,1,⟨#[⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,2,-6⟩,⟨true,1,3⟩,⟨true,3,12⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩],[⟨0,1,0,0,false⟩,⟨1,2,0,0,false⟩,⟨2,3,0,1,false⟩,⟨3,4,0,1,false⟩,⟨4,5,0,2,false⟩,⟨5,0,0,2,false⟩,⟨7,8,1,3,false⟩,⟨8,9,1,3,false⟩,⟨9,10,1,4,false⟩,⟨10,11,1,4,false⟩,⟨11,12,1,5,false⟩,⟨12,13,1,5,false⟩,⟨13,7,1,6,false⟩,⟨1,5,2,7,false⟩,⟨6,1,2,7,true⟩,⟨5,6,2,7,true⟩],3⟩,
   []⟩
private def data : Renamed.Data := ⟨#[2,3,4,5,0,1,6,13,12,11,10,9,8,7],⟨#[2,3,4,5,0,1,11,10,9,8,7,6,12,13,15,14],#[4,5,0,1,2,3,11,10,9,8,7,6,12,13,15,14],#[false,false,false,false,false,false,true,true,true,true,true,true,true,true,true,true]⟩,#[(1,false),(2,false),(0,false),(5,false),(4,false),(3,false),(6,false),(7,false),(8,false),(9,false)],#[.half,.anchor,(.cut 1),(.cut 3),(.cut 5)]⟩
private def inverse : Sites := #[4,5,0,1,2,3,6,13,12,11,10,9,8,7]

def arrow : ExclusionArrow 1 :=
  Renamed.graphArrow (src:=(19,1)) (dst:=(15,0)) (m:=sourceRecord.model)
    (t:=GroupArrows3c93571e918f400b.destination.model) (d:=data) (w:=inverse)
    (by decide +kernel) GroupArrows3c93571e918f400b.lookup_dst (by decide +kernel) (by decide +kernel)
    (by decide +kernel) (by decide +kernel) (Renamed.localGeometry_of_leaves (by decide +kernel)) (Renamed.banRows_of_signatures (by decide +kernel))

theorem transfer : IndexedExclusion 1 (15,0) → IndexedExclusion 1 (19,1) := arrow.pull

end PolygonDissection.ExteriorPortWords.Search.GroupArrows3c93571e918f400b.From1P19L1ToP15L0
#print axioms PolygonDissection.ExteriorPortWords.Search.GroupArrows3c93571e918f400b.From1P19L1ToP15L0.transfer

namespace PolygonDissection.ExteriorPortWords.Search.GroupArrows3c93571e918f400b.From1P19L3ToP15L0
open Renamed
set_option maxRecDepth 100000
set_option maxHeartbeats 0

private def sourceRecord : Record :=
  ⟨19,3,⟨#[⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,2,-6⟩,⟨true,1,3⟩,⟨true,3,12⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩],[⟨0,1,0,0,false⟩,⟨1,2,0,0,false⟩,⟨2,3,0,1,false⟩,⟨3,4,0,1,false⟩,⟨4,5,0,2,false⟩,⟨5,0,0,2,false⟩,⟨7,8,1,3,false⟩,⟨8,9,1,3,false⟩,⟨9,10,1,4,false⟩,⟨10,11,1,4,false⟩,⟨11,12,1,5,false⟩,⟨12,13,1,5,false⟩,⟨13,7,1,6,false⟩,⟨3,1,2,7,false⟩,⟨6,3,2,7,true⟩,⟨1,6,2,7,true⟩],3⟩,
   []⟩
private def data : Renamed.Data := ⟨#[0,1,2,3,4,5,6,13,12,11,10,9,8,7],⟨#[0,1,2,3,4,5,11,10,9,8,7,6,12,13,15,14],#[0,1,2,3,4,5,11,10,9,8,7,6,12,13,15,14],#[false,false,false,false,false,false,true,true,true,true,true,true,true,true,true,true]⟩,#[(0,false),(1,false),(2,false),(5,false),(4,false),(3,false),(6,false),(7,false),(8,false),(9,false)],#[.half,.anchor,(.cut 1),(.cut 3),(.cut 5)]⟩
private def inverse : Sites := #[0,1,2,3,4,5,6,13,12,11,10,9,8,7]

def arrow : ExclusionArrow 1 :=
  Renamed.graphArrow (src:=(19,3)) (dst:=(15,0)) (m:=sourceRecord.model)
    (t:=GroupArrows3c93571e918f400b.destination.model) (d:=data) (w:=inverse)
    (by decide +kernel) GroupArrows3c93571e918f400b.lookup_dst (by decide +kernel) (by decide +kernel)
    (by decide +kernel) (by decide +kernel) (Renamed.localGeometry_of_leaves (by decide +kernel)) (Renamed.banRows_of_signatures (by decide +kernel))

theorem transfer : IndexedExclusion 1 (15,0) → IndexedExclusion 1 (19,3) := arrow.pull

end PolygonDissection.ExteriorPortWords.Search.GroupArrows3c93571e918f400b.From1P19L3ToP15L0
#print axioms PolygonDissection.ExteriorPortWords.Search.GroupArrows3c93571e918f400b.From1P19L3ToP15L0.transfer

namespace PolygonDissection.ExteriorPortWords.Search.GroupArrows3c93571e918f400b.From1P19L4ToP15L0
open Renamed
set_option maxRecDepth 100000
set_option maxHeartbeats 0

private def sourceRecord : Record :=
  ⟨19,4,⟨#[⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,2,-6⟩,⟨true,1,3⟩,⟨true,3,12⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩],[⟨0,1,0,0,false⟩,⟨1,2,0,0,false⟩,⟨2,3,0,1,false⟩,⟨3,4,0,1,false⟩,⟨4,5,0,2,false⟩,⟨5,0,0,2,false⟩,⟨7,8,1,3,false⟩,⟨8,9,1,3,false⟩,⟨9,10,1,4,false⟩,⟨10,11,1,4,false⟩,⟨11,12,1,5,false⟩,⟨12,13,1,5,false⟩,⟨13,7,1,6,false⟩,⟨3,5,2,7,false⟩,⟨6,3,2,7,true⟩,⟨5,6,2,7,true⟩],3⟩,
   []⟩
private def data : Renamed.Data := ⟨#[0,5,4,3,2,1,6,13,12,11,10,9,8,7],⟨#[5,4,3,2,1,0,11,10,9,8,7,6,12,13,15,14],#[5,4,3,2,1,0,11,10,9,8,7,6,12,13,15,14],#[true,true,true,true,true,true,true,true,true,true,true,true,true,true,true,true]⟩,#[(2,false),(1,false),(0,false),(5,false),(4,false),(3,false),(6,false),(7,false),(8,false),(9,false)],#[.half,.anchor,(.cut 1),(.cut 3),(.cut 5)]⟩
private def inverse : Sites := #[0,5,4,3,2,1,6,13,12,11,10,9,8,7]

def arrow : ExclusionArrow 1 :=
  Renamed.graphArrow (src:=(19,4)) (dst:=(15,0)) (m:=sourceRecord.model)
    (t:=GroupArrows3c93571e918f400b.destination.model) (d:=data) (w:=inverse)
    (by decide +kernel) GroupArrows3c93571e918f400b.lookup_dst (by decide +kernel) (by decide +kernel)
    (by decide +kernel) (by decide +kernel) (Renamed.localGeometry_of_leaves (by decide +kernel)) (Renamed.banRows_of_signatures (by decide +kernel))

theorem transfer : IndexedExclusion 1 (15,0) → IndexedExclusion 1 (19,4) := arrow.pull

end PolygonDissection.ExteriorPortWords.Search.GroupArrows3c93571e918f400b.From1P19L4ToP15L0
#print axioms PolygonDissection.ExteriorPortWords.Search.GroupArrows3c93571e918f400b.From1P19L4ToP15L0.transfer
