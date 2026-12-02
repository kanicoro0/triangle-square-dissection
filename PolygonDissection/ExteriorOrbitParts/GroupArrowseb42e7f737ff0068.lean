import PolygonDissection.ExteriorBanSignatures
import PolygonDissection.ExteriorIndexedArrow
import PolygonDissection.ExteriorLeafTransportCheck
namespace PolygonDissection.ExteriorPortWords.Search.GroupArrowseb42e7f737ff0068
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def destination : Record :=
  ⟨9,2,⟨#[⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,2,-6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,3,12⟩,⟨true,1,3⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨false,2,0⟩],[⟨0,1,0,0,false⟩,⟨1,2,0,0,false⟩,⟨2,3,0,1,false⟩,⟨3,4,0,1,false⟩,⟨4,5,0,2,false⟩,⟨5,0,0,2,false⟩,⟨7,8,1,3,false⟩,⟨8,9,1,3,false⟩,⟨9,10,1,3,false⟩,⟨10,11,1,4,false⟩,⟨11,12,1,5,false⟩,⟨12,13,1,5,false⟩,⟨13,7,1,6,false⟩,⟨1,14,2,7,false⟩,⟨6,1,2,7,true⟩,⟨14,6,2,7,true⟩],3⟩,
   []⟩
theorem lookup_dst : lookup 1 9 2=some destination.model := by decide +kernel
end PolygonDissection.ExteriorPortWords.Search.GroupArrowseb42e7f737ff0068

namespace PolygonDissection.ExteriorPortWords.Search.GroupArrowseb42e7f737ff0068.From1P9L5ToP9L2
open Renamed
set_option maxRecDepth 100000
set_option maxHeartbeats 0

private def sourceRecord : Record :=
  ⟨9,5,⟨#[⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,2,-6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,3,12⟩,⟨true,1,3⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨false,2,0⟩],[⟨0,1,0,0,false⟩,⟨1,2,0,0,false⟩,⟨2,3,0,1,false⟩,⟨3,4,0,1,false⟩,⟨4,5,0,2,false⟩,⟨5,0,0,2,false⟩,⟨7,8,1,3,false⟩,⟨8,9,1,3,false⟩,⟨9,10,1,3,false⟩,⟨10,11,1,4,false⟩,⟨11,12,1,5,false⟩,⟨12,13,1,5,false⟩,⟨13,7,1,6,false⟩,⟨3,14,2,7,false⟩,⟨6,3,2,7,true⟩,⟨14,6,2,7,true⟩],3⟩,
   []⟩
private def data : Renamed.Data := ⟨#[4,5,0,1,2,3,6,7,8,9,10,11,12,13,14],⟨#[4,5,0,1,2,3,6,7,8,9,10,11,12,13,14,15],#[2,3,4,5,0,1,6,7,8,9,10,11,12,13,14,15],#[false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false]⟩,#[(2,false),(0,false),(1,false),(3,false),(4,false),(5,false),(6,false),(7,false),(8,false),(9,false)],#[.half,.anchor,(.cut 1),(.cut 3),(.cut 5)]⟩
private def inverse : Sites := #[2,3,4,5,0,1,6,7,8,9,10,11,12,13,14]

def arrow : ExclusionArrow 1 :=
  Renamed.graphArrow (src:=(9,5)) (dst:=(9,2)) (m:=sourceRecord.model)
    (t:=GroupArrowseb42e7f737ff0068.destination.model) (d:=data) (w:=inverse)
    (by decide +kernel) GroupArrowseb42e7f737ff0068.lookup_dst (by decide +kernel) (by decide +kernel)
    (by decide +kernel) (by decide +kernel) (Renamed.localGeometry_of_leaves (by decide +kernel)) (Renamed.banRows_of_signatures (by decide +kernel))

theorem transfer : IndexedExclusion 1 (9,2) → IndexedExclusion 1 (9,5) := arrow.pull

end PolygonDissection.ExteriorPortWords.Search.GroupArrowseb42e7f737ff0068.From1P9L5ToP9L2
#print axioms PolygonDissection.ExteriorPortWords.Search.GroupArrowseb42e7f737ff0068.From1P9L5ToP9L2.transfer

namespace PolygonDissection.ExteriorPortWords.Search.GroupArrowseb42e7f737ff0068.From1P9L8ToP9L2
open Renamed
set_option maxRecDepth 100000
set_option maxHeartbeats 0

private def sourceRecord : Record :=
  ⟨9,8,⟨#[⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,2,-6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,3,12⟩,⟨true,1,3⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨false,2,0⟩],[⟨0,1,0,0,false⟩,⟨1,2,0,0,false⟩,⟨2,3,0,1,false⟩,⟨3,4,0,1,false⟩,⟨4,5,0,2,false⟩,⟨5,0,0,2,false⟩,⟨7,8,1,3,false⟩,⟨8,9,1,3,false⟩,⟨9,10,1,3,false⟩,⟨10,11,1,4,false⟩,⟨11,12,1,5,false⟩,⟨12,13,1,5,false⟩,⟨13,7,1,6,false⟩,⟨5,14,2,7,false⟩,⟨6,5,2,7,true⟩,⟨14,6,2,7,true⟩],3⟩,
   []⟩
private def data : Renamed.Data := ⟨#[0,5,4,3,2,1,6,7,8,9,10,11,12,13,14],⟨#[5,4,3,2,1,0,6,7,8,9,10,11,12,13,14,15],#[5,4,3,2,1,0,6,7,8,9,10,11,12,13,14,15],#[true,true,true,true,true,true,false,false,false,false,false,false,false,false,false,false]⟩,#[(2,false),(1,false),(0,false),(3,false),(4,false),(5,false),(6,false),(7,false),(8,false),(9,false)],#[.half,.anchor,(.cut 1),(.cut 3),(.cut 5)]⟩
private def inverse : Sites := #[0,5,4,3,2,1,6,7,8,9,10,11,12,13,14]

def arrow : ExclusionArrow 1 :=
  Renamed.graphArrow (src:=(9,8)) (dst:=(9,2)) (m:=sourceRecord.model)
    (t:=GroupArrowseb42e7f737ff0068.destination.model) (d:=data) (w:=inverse)
    (by decide +kernel) GroupArrowseb42e7f737ff0068.lookup_dst (by decide +kernel) (by decide +kernel)
    (by decide +kernel) (by decide +kernel) (Renamed.localGeometry_of_leaves (by decide +kernel)) (Renamed.banRows_of_signatures (by decide +kernel))

theorem transfer : IndexedExclusion 1 (9,2) → IndexedExclusion 1 (9,8) := arrow.pull

end PolygonDissection.ExteriorPortWords.Search.GroupArrowseb42e7f737ff0068.From1P9L8ToP9L2
#print axioms PolygonDissection.ExteriorPortWords.Search.GroupArrowseb42e7f737ff0068.From1P9L8ToP9L2.transfer

namespace PolygonDissection.ExteriorPortWords.Search.GroupArrowseb42e7f737ff0068.From1P9L9ToP9L2
open Renamed
set_option maxRecDepth 100000
set_option maxHeartbeats 0

private def sourceRecord : Record :=
  ⟨9,9,⟨#[⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,2,-6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,3,12⟩,⟨true,1,3⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨false,2,0⟩],[⟨0,1,0,0,false⟩,⟨1,2,0,0,false⟩,⟨2,3,0,1,false⟩,⟨3,4,0,1,false⟩,⟨4,5,0,2,false⟩,⟨5,0,0,2,false⟩,⟨7,8,1,3,false⟩,⟨8,9,1,3,false⟩,⟨9,10,1,3,false⟩,⟨10,11,1,4,false⟩,⟨11,12,1,5,false⟩,⟨12,13,1,5,false⟩,⟨13,7,1,6,false⟩,⟨14,1,2,7,false⟩,⟨6,14,2,7,true⟩,⟨1,6,2,7,true⟩],3⟩,
   []⟩
private def data : Renamed.Data := ⟨#[0,1,2,3,4,5,6,7,8,9,10,11,12,13,14],⟨#[0,1,2,3,4,5,6,7,8,9,10,11,12,13,15,14],#[0,1,2,3,4,5,6,7,8,9,10,11,12,13,15,14],#[false,false,false,false,false,false,false,false,false,false,false,false,false,true,true,true]⟩,#[(0,false),(1,false),(2,false),(3,false),(4,false),(5,false),(6,false),(7,false),(8,false),(9,false)],#[.half,.anchor,(.cut 1),(.cut 3),(.cut 5)]⟩
private def inverse : Sites := #[0,1,2,3,4,5,6,7,8,9,10,11,12,13,14]

def arrow : ExclusionArrow 1 :=
  Renamed.graphArrow (src:=(9,9)) (dst:=(9,2)) (m:=sourceRecord.model)
    (t:=GroupArrowseb42e7f737ff0068.destination.model) (d:=data) (w:=inverse)
    (by decide +kernel) GroupArrowseb42e7f737ff0068.lookup_dst (by decide +kernel) (by decide +kernel)
    (by decide +kernel) (by decide +kernel) (Renamed.localGeometry_of_leaves (by decide +kernel)) (Renamed.banRows_of_signatures (by decide +kernel))

theorem transfer : IndexedExclusion 1 (9,2) → IndexedExclusion 1 (9,9) := arrow.pull

end PolygonDissection.ExteriorPortWords.Search.GroupArrowseb42e7f737ff0068.From1P9L9ToP9L2
#print axioms PolygonDissection.ExteriorPortWords.Search.GroupArrowseb42e7f737ff0068.From1P9L9ToP9L2.transfer

namespace PolygonDissection.ExteriorPortWords.Search.GroupArrowseb42e7f737ff0068.From1P9L10ToP9L2
open Renamed
set_option maxRecDepth 100000
set_option maxHeartbeats 0

private def sourceRecord : Record :=
  ⟨9,10,⟨#[⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,2,-6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,3,12⟩,⟨true,1,3⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨false,2,0⟩],[⟨0,1,0,0,false⟩,⟨1,2,0,0,false⟩,⟨2,3,0,1,false⟩,⟨3,4,0,1,false⟩,⟨4,5,0,2,false⟩,⟨5,0,0,2,false⟩,⟨7,8,1,3,false⟩,⟨8,9,1,3,false⟩,⟨9,10,1,3,false⟩,⟨10,11,1,4,false⟩,⟨11,12,1,5,false⟩,⟨12,13,1,5,false⟩,⟨13,7,1,6,false⟩,⟨14,3,2,7,false⟩,⟨6,14,2,7,true⟩,⟨3,6,2,7,true⟩],3⟩,
   []⟩
private def data : Renamed.Data := ⟨#[4,5,0,1,2,3,6,7,8,9,10,11,12,13,14],⟨#[4,5,0,1,2,3,6,7,8,9,10,11,12,13,15,14],#[2,3,4,5,0,1,6,7,8,9,10,11,12,13,15,14],#[false,false,false,false,false,false,false,false,false,false,false,false,false,true,true,true]⟩,#[(2,false),(0,false),(1,false),(3,false),(4,false),(5,false),(6,false),(7,false),(8,false),(9,false)],#[.half,.anchor,(.cut 1),(.cut 3),(.cut 5)]⟩
private def inverse : Sites := #[2,3,4,5,0,1,6,7,8,9,10,11,12,13,14]

def arrow : ExclusionArrow 1 :=
  Renamed.graphArrow (src:=(9,10)) (dst:=(9,2)) (m:=sourceRecord.model)
    (t:=GroupArrowseb42e7f737ff0068.destination.model) (d:=data) (w:=inverse)
    (by decide +kernel) GroupArrowseb42e7f737ff0068.lookup_dst (by decide +kernel) (by decide +kernel)
    (by decide +kernel) (by decide +kernel) (Renamed.localGeometry_of_leaves (by decide +kernel)) (Renamed.banRows_of_signatures (by decide +kernel))

theorem transfer : IndexedExclusion 1 (9,2) → IndexedExclusion 1 (9,10) := arrow.pull

end PolygonDissection.ExteriorPortWords.Search.GroupArrowseb42e7f737ff0068.From1P9L10ToP9L2
#print axioms PolygonDissection.ExteriorPortWords.Search.GroupArrowseb42e7f737ff0068.From1P9L10ToP9L2.transfer

namespace PolygonDissection.ExteriorPortWords.Search.GroupArrowseb42e7f737ff0068.From1P9L11ToP9L2
open Renamed
set_option maxRecDepth 100000
set_option maxHeartbeats 0

private def sourceRecord : Record :=
  ⟨9,11,⟨#[⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,2,-6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,3,12⟩,⟨true,1,3⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨false,2,0⟩],[⟨0,1,0,0,false⟩,⟨1,2,0,0,false⟩,⟨2,3,0,1,false⟩,⟨3,4,0,1,false⟩,⟨4,5,0,2,false⟩,⟨5,0,0,2,false⟩,⟨7,8,1,3,false⟩,⟨8,9,1,3,false⟩,⟨9,10,1,3,false⟩,⟨10,11,1,4,false⟩,⟨11,12,1,5,false⟩,⟨12,13,1,5,false⟩,⟨13,7,1,6,false⟩,⟨14,5,2,7,false⟩,⟨6,14,2,7,true⟩,⟨5,6,2,7,true⟩],3⟩,
   []⟩
private def data : Renamed.Data := ⟨#[0,5,4,3,2,1,6,7,8,9,10,11,12,13,14],⟨#[5,4,3,2,1,0,6,7,8,9,10,11,12,13,15,14],#[5,4,3,2,1,0,6,7,8,9,10,11,12,13,15,14],#[true,true,true,true,true,true,false,false,false,false,false,false,false,true,true,true]⟩,#[(2,false),(1,false),(0,false),(3,false),(4,false),(5,false),(6,false),(7,false),(8,false),(9,false)],#[.half,.anchor,(.cut 1),(.cut 3),(.cut 5)]⟩
private def inverse : Sites := #[0,5,4,3,2,1,6,7,8,9,10,11,12,13,14]

def arrow : ExclusionArrow 1 :=
  Renamed.graphArrow (src:=(9,11)) (dst:=(9,2)) (m:=sourceRecord.model)
    (t:=GroupArrowseb42e7f737ff0068.destination.model) (d:=data) (w:=inverse)
    (by decide +kernel) GroupArrowseb42e7f737ff0068.lookup_dst (by decide +kernel) (by decide +kernel)
    (by decide +kernel) (by decide +kernel) (Renamed.localGeometry_of_leaves (by decide +kernel)) (Renamed.banRows_of_signatures (by decide +kernel))

theorem transfer : IndexedExclusion 1 (9,2) → IndexedExclusion 1 (9,11) := arrow.pull

end PolygonDissection.ExteriorPortWords.Search.GroupArrowseb42e7f737ff0068.From1P9L11ToP9L2
#print axioms PolygonDissection.ExteriorPortWords.Search.GroupArrowseb42e7f737ff0068.From1P9L11ToP9L2.transfer

namespace PolygonDissection.ExteriorPortWords.Search.GroupArrowseb42e7f737ff0068.From1P10L2ToP9L2
open Renamed
set_option maxRecDepth 100000
set_option maxHeartbeats 0

private def sourceRecord : Record :=
  ⟨10,2,⟨#[⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,2,-6⟩,⟨true,1,3⟩,⟨true,3,12⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨false,2,0⟩],[⟨0,1,0,0,false⟩,⟨1,2,0,0,false⟩,⟨2,3,0,1,false⟩,⟨3,4,0,1,false⟩,⟨4,5,0,2,false⟩,⟨5,0,0,2,false⟩,⟨7,8,1,3,false⟩,⟨8,9,1,3,false⟩,⟨9,10,1,3,false⟩,⟨10,11,1,4,false⟩,⟨11,12,1,5,false⟩,⟨12,13,1,5,false⟩,⟨13,7,1,6,false⟩,⟨1,14,2,7,false⟩,⟨6,1,2,7,true⟩,⟨14,6,2,7,true⟩],3⟩,
   []⟩
private def data : Renamed.Data := ⟨#[0,1,2,3,4,5,6,10,9,8,7,13,12,11,14],⟨#[0,1,2,3,4,5,8,7,6,12,11,10,9,13,14,15],#[0,1,2,3,4,5,8,7,6,12,11,10,9,13,14,15],#[false,false,false,false,false,false,true,true,true,true,true,true,true,false,false,false]⟩,#[(0,false),(1,false),(2,false),(3,false),(6,false),(5,false),(4,false),(7,false),(8,false),(9,false)],#[.half,.anchor,(.cut 1),(.cut 3),(.cut 5)]⟩
private def inverse : Sites := #[0,1,2,3,4,5,6,10,9,8,7,13,12,11,14]

def arrow : ExclusionArrow 1 :=
  Renamed.graphArrow (src:=(10,2)) (dst:=(9,2)) (m:=sourceRecord.model)
    (t:=GroupArrowseb42e7f737ff0068.destination.model) (d:=data) (w:=inverse)
    (by decide +kernel) GroupArrowseb42e7f737ff0068.lookup_dst (by decide +kernel) (by decide +kernel)
    (by decide +kernel) (by decide +kernel) (Renamed.localGeometry_of_leaves (by decide +kernel)) (Renamed.banRows_of_signatures (by decide +kernel))

theorem transfer : IndexedExclusion 1 (9,2) → IndexedExclusion 1 (10,2) := arrow.pull

end PolygonDissection.ExteriorPortWords.Search.GroupArrowseb42e7f737ff0068.From1P10L2ToP9L2
#print axioms PolygonDissection.ExteriorPortWords.Search.GroupArrowseb42e7f737ff0068.From1P10L2ToP9L2.transfer
