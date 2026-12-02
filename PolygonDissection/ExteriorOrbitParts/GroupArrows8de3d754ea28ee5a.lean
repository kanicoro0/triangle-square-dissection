import PolygonDissection.ExteriorBanSignatures
import PolygonDissection.ExteriorIndexedArrow
import PolygonDissection.ExteriorLeafTransportCheck
import PolygonDissection.ExteriorOrbitParts.Original2P0Catalog
namespace PolygonDissection.ExteriorPortWords.Search.GroupArrows8de3d754ea28ee5a
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def destination : Record :=
  ⟨0,160,⟨#[⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,3,-6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,2,6⟩],[⟨0,1,0,0,false⟩,⟨1,2,0,0,false⟩,⟨2,3,0,1,false⟩,⟨3,4,0,1,false⟩,⟨4,5,0,2,false⟩,⟨5,0,0,2,false⟩,⟨7,8,1,3,false⟩,⟨8,9,1,3,false⟩,⟨9,10,1,4,false⟩,⟨10,11,1,5,false⟩,⟨11,12,1,5,false⟩,⟨12,7,1,6,false⟩,⟨8,14,2,7,false⟩,⟨14,11,2,7,false⟩,⟨13,8,2,7,true⟩,⟨11,13,2,7,true⟩],3⟩,
   []⟩
theorem lookup_dst : lookup 2 0 160=some destination.model := Original2P0Catalog.hit (by decide +kernel)
end PolygonDissection.ExteriorPortWords.Search.GroupArrows8de3d754ea28ee5a

namespace PolygonDissection.ExteriorPortWords.Search.GroupArrows8de3d754ea28ee5a.From2P0L161ToP0L160
open Renamed
set_option maxRecDepth 100000
set_option maxHeartbeats 0

private def sourceRecord : Record :=
  ⟨0,161,⟨#[⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,3,-6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,2,6⟩],[⟨0,1,0,0,false⟩,⟨1,2,0,0,false⟩,⟨2,3,0,1,false⟩,⟨3,4,0,1,false⟩,⟨4,5,0,2,false⟩,⟨5,0,0,2,false⟩,⟨7,8,1,3,false⟩,⟨8,9,1,3,false⟩,⟨9,10,1,4,false⟩,⟨10,11,1,5,false⟩,⟨11,12,1,5,false⟩,⟨12,7,1,6,false⟩,⟨8,13,2,7,false⟩,⟨13,11,2,7,false⟩,⟨14,8,2,7,true⟩,⟨11,14,2,7,true⟩],3⟩,
   []⟩
private def data : Renamed.Data := ⟨#[0,1,2,3,4,5,6,7,8,9,10,11,12,13,14],⟨#[0,1,2,3,4,5,6,7,8,9,10,11,14,15,12,13],#[0,1,2,3,4,5,6,7,8,9,10,11,14,15,12,13],#[false,false,false,false,false,false,false,false,false,false,false,false,true,true,true,true]⟩,#[(0,false),(1,false),(2,false),(3,false),(4,false),(5,false),(6,false),(7,true),(8,false),(9,false)],#[.half,.anchor,(.cut 1),(.cut 3),(.cut 5)]⟩
private def inverse : Sites := #[0,1,2,3,4,5,6,7,8,9,10,11,12,13,14]

def arrow : ExclusionArrow 2 :=
  Renamed.graphArrow (src:=(0,161)) (dst:=(0,160)) (m:=sourceRecord.model)
    (t:=GroupArrows8de3d754ea28ee5a.destination.model) (d:=data) (w:=inverse)
    (Original2P0Catalog.hit (by decide +kernel)) GroupArrows8de3d754ea28ee5a.lookup_dst (by decide +kernel) (by decide +kernel)
    (by decide +kernel) (by decide +kernel) (Renamed.localGeometry_of_leaves (by decide +kernel)) (Renamed.banRows_of_signatures (by decide +kernel))

theorem transfer : IndexedExclusion 2 (0,160) → IndexedExclusion 2 (0,161) := arrow.pull

end PolygonDissection.ExteriorPortWords.Search.GroupArrows8de3d754ea28ee5a.From2P0L161ToP0L160
#print axioms PolygonDissection.ExteriorPortWords.Search.GroupArrows8de3d754ea28ee5a.From2P0L161ToP0L160.transfer

namespace PolygonDissection.ExteriorPortWords.Search.GroupArrows8de3d754ea28ee5a.From2P0L168ToP0L160
open Renamed
set_option maxRecDepth 100000
set_option maxHeartbeats 0

private def sourceRecord : Record :=
  ⟨0,168,⟨#[⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,3,-6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,2,6⟩],[⟨0,1,0,0,false⟩,⟨1,2,0,0,false⟩,⟨2,3,0,1,false⟩,⟨3,4,0,1,false⟩,⟨4,5,0,2,false⟩,⟨5,0,0,2,false⟩,⟨7,8,1,3,false⟩,⟨8,9,1,3,false⟩,⟨9,10,1,4,false⟩,⟨10,11,1,5,false⟩,⟨11,12,1,5,false⟩,⟨12,7,1,6,false⟩,⟨11,14,2,7,false⟩,⟨14,8,2,7,false⟩,⟨13,11,2,7,true⟩,⟨8,13,2,7,true⟩],3⟩,
   []⟩
private def data : Renamed.Data := ⟨#[0,1,2,3,4,5,6,7,8,9,10,11,12,13,14],⟨#[0,1,2,3,4,5,6,7,8,9,10,11,13,12,15,14],#[0,1,2,3,4,5,6,7,8,9,10,11,13,12,15,14],#[false,false,false,false,false,false,false,false,false,false,false,false,true,true,true,true]⟩,#[(0,false),(1,false),(2,false),(3,false),(4,false),(5,false),(6,false),(7,false),(8,false),(9,false)],#[.half,.anchor,(.cut 1),(.cut 3),(.cut 5)]⟩
private def inverse : Sites := #[0,1,2,3,4,5,6,7,8,9,10,11,12,13,14]

def arrow : ExclusionArrow 2 :=
  Renamed.graphArrow (src:=(0,168)) (dst:=(0,160)) (m:=sourceRecord.model)
    (t:=GroupArrows8de3d754ea28ee5a.destination.model) (d:=data) (w:=inverse)
    (Original2P0Catalog.hit (by decide +kernel)) GroupArrows8de3d754ea28ee5a.lookup_dst (by decide +kernel) (by decide +kernel)
    (by decide +kernel) (by decide +kernel) (Renamed.localGeometry_of_leaves (by decide +kernel)) (Renamed.banRows_of_signatures (by decide +kernel))

theorem transfer : IndexedExclusion 2 (0,160) → IndexedExclusion 2 (0,168) := arrow.pull

end PolygonDissection.ExteriorPortWords.Search.GroupArrows8de3d754ea28ee5a.From2P0L168ToP0L160
#print axioms PolygonDissection.ExteriorPortWords.Search.GroupArrows8de3d754ea28ee5a.From2P0L168ToP0L160.transfer

namespace PolygonDissection.ExteriorPortWords.Search.GroupArrows8de3d754ea28ee5a.From2P0L169ToP0L160
open Renamed
set_option maxRecDepth 100000
set_option maxHeartbeats 0

private def sourceRecord : Record :=
  ⟨0,169,⟨#[⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,3,-6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,2,6⟩],[⟨0,1,0,0,false⟩,⟨1,2,0,0,false⟩,⟨2,3,0,1,false⟩,⟨3,4,0,1,false⟩,⟨4,5,0,2,false⟩,⟨5,0,0,2,false⟩,⟨7,8,1,3,false⟩,⟨8,9,1,3,false⟩,⟨9,10,1,4,false⟩,⟨10,11,1,5,false⟩,⟨11,12,1,5,false⟩,⟨12,7,1,6,false⟩,⟨11,13,2,7,false⟩,⟨13,8,2,7,false⟩,⟨14,11,2,7,true⟩,⟨8,14,2,7,true⟩],3⟩,
   []⟩
private def data : Renamed.Data := ⟨#[0,1,2,3,4,5,6,7,8,9,10,11,12,13,14],⟨#[0,1,2,3,4,5,6,7,8,9,10,11,15,14,13,12],#[0,1,2,3,4,5,6,7,8,9,10,11,15,14,13,12],#[false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false]⟩,#[(0,false),(1,false),(2,false),(3,false),(4,false),(5,false),(6,false),(7,true),(8,false),(9,false)],#[.half,.anchor,(.cut 1),(.cut 3),(.cut 5)]⟩
private def inverse : Sites := #[0,1,2,3,4,5,6,7,8,9,10,11,12,13,14]

def arrow : ExclusionArrow 2 :=
  Renamed.graphArrow (src:=(0,169)) (dst:=(0,160)) (m:=sourceRecord.model)
    (t:=GroupArrows8de3d754ea28ee5a.destination.model) (d:=data) (w:=inverse)
    (Original2P0Catalog.hit (by decide +kernel)) GroupArrows8de3d754ea28ee5a.lookup_dst (by decide +kernel) (by decide +kernel)
    (by decide +kernel) (by decide +kernel) (Renamed.localGeometry_of_leaves (by decide +kernel)) (Renamed.banRows_of_signatures (by decide +kernel))

theorem transfer : IndexedExclusion 2 (0,160) → IndexedExclusion 2 (0,169) := arrow.pull

end PolygonDissection.ExteriorPortWords.Search.GroupArrows8de3d754ea28ee5a.From2P0L169ToP0L160
#print axioms PolygonDissection.ExteriorPortWords.Search.GroupArrows8de3d754ea28ee5a.From2P0L169ToP0L160.transfer

namespace PolygonDissection.ExteriorPortWords.Search.GroupArrows8de3d754ea28ee5a.From2P0L188ToP0L160
open Renamed
set_option maxRecDepth 100000
set_option maxHeartbeats 0

private def sourceRecord : Record :=
  ⟨0,188,⟨#[⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,3,-6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,2,6⟩],[⟨0,1,0,0,false⟩,⟨1,2,0,0,false⟩,⟨2,3,0,1,false⟩,⟨3,4,0,1,false⟩,⟨4,5,0,2,false⟩,⟨5,0,0,2,false⟩,⟨7,8,1,3,false⟩,⟨8,9,1,3,false⟩,⟨9,10,1,4,false⟩,⟨10,11,1,5,false⟩,⟨11,12,1,5,false⟩,⟨12,7,1,6,false⟩,⟨8,13,2,7,false⟩,⟨13,11,2,7,false⟩,⟨14,8,2,7,true⟩,⟨11,14,2,7,true⟩],3⟩,
   []⟩
private def data : Renamed.Data := ⟨#[0,1,2,3,4,5,6,7,8,9,10,11,12,13,14],⟨#[0,1,2,3,4,5,6,7,8,9,10,11,14,15,12,13],#[0,1,2,3,4,5,6,7,8,9,10,11,14,15,12,13],#[false,false,false,false,false,false,false,false,false,false,false,false,true,true,true,true]⟩,#[(0,false),(1,false),(2,false),(3,false),(4,false),(5,false),(6,false),(7,true),(8,false),(9,false)],#[.half,.anchor,(.cut 1),(.cut 3),(.cut 5)]⟩
private def inverse : Sites := #[0,1,2,3,4,5,6,7,8,9,10,11,12,13,14]

def arrow : ExclusionArrow 2 :=
  Renamed.graphArrow (src:=(0,188)) (dst:=(0,160)) (m:=sourceRecord.model)
    (t:=GroupArrows8de3d754ea28ee5a.destination.model) (d:=data) (w:=inverse)
    (Original2P0Catalog.hit (by decide +kernel)) GroupArrows8de3d754ea28ee5a.lookup_dst (by decide +kernel) (by decide +kernel)
    (by decide +kernel) (by decide +kernel) (Renamed.localGeometry_of_leaves (by decide +kernel)) (Renamed.banRows_of_signatures (by decide +kernel))

theorem transfer : IndexedExclusion 2 (0,160) → IndexedExclusion 2 (0,188) := arrow.pull

end PolygonDissection.ExteriorPortWords.Search.GroupArrows8de3d754ea28ee5a.From2P0L188ToP0L160
#print axioms PolygonDissection.ExteriorPortWords.Search.GroupArrows8de3d754ea28ee5a.From2P0L188ToP0L160.transfer

namespace PolygonDissection.ExteriorPortWords.Search.GroupArrows8de3d754ea28ee5a.From2P0L189ToP0L160
open Renamed
set_option maxRecDepth 100000
set_option maxHeartbeats 0

private def sourceRecord : Record :=
  ⟨0,189,⟨#[⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,3,-6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,2,6⟩],[⟨0,1,0,0,false⟩,⟨1,2,0,0,false⟩,⟨2,3,0,1,false⟩,⟨3,4,0,1,false⟩,⟨4,5,0,2,false⟩,⟨5,0,0,2,false⟩,⟨7,8,1,3,false⟩,⟨8,9,1,3,false⟩,⟨9,10,1,4,false⟩,⟨10,11,1,5,false⟩,⟨11,12,1,5,false⟩,⟨12,7,1,6,false⟩,⟨8,14,2,7,false⟩,⟨14,11,2,7,false⟩,⟨13,8,2,7,true⟩,⟨11,13,2,7,true⟩],3⟩,
   []⟩
private def data : Renamed.Data := ⟨#[0,1,2,3,4,5,6,7,8,9,10,11,12,13,14],⟨#[0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15],#[0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15],#[false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false]⟩,#[(0,false),(1,false),(2,false),(3,false),(4,false),(5,false),(6,false),(7,false),(8,false),(9,false)],#[.half,.anchor,(.cut 1),(.cut 3),(.cut 5)]⟩
private def inverse : Sites := #[0,1,2,3,4,5,6,7,8,9,10,11,12,13,14]

def arrow : ExclusionArrow 2 :=
  Renamed.graphArrow (src:=(0,189)) (dst:=(0,160)) (m:=sourceRecord.model)
    (t:=GroupArrows8de3d754ea28ee5a.destination.model) (d:=data) (w:=inverse)
    (Original2P0Catalog.hit (by decide +kernel)) GroupArrows8de3d754ea28ee5a.lookup_dst (by decide +kernel) (by decide +kernel)
    (by decide +kernel) (by decide +kernel) (Renamed.localGeometry_of_leaves (by decide +kernel)) (Renamed.banRows_of_signatures (by decide +kernel))

theorem transfer : IndexedExclusion 2 (0,160) → IndexedExclusion 2 (0,189) := arrow.pull

end PolygonDissection.ExteriorPortWords.Search.GroupArrows8de3d754ea28ee5a.From2P0L189ToP0L160
#print axioms PolygonDissection.ExteriorPortWords.Search.GroupArrows8de3d754ea28ee5a.From2P0L189ToP0L160.transfer

namespace PolygonDissection.ExteriorPortWords.Search.GroupArrows8de3d754ea28ee5a.From2P0L196ToP0L160
open Renamed
set_option maxRecDepth 100000
set_option maxHeartbeats 0

private def sourceRecord : Record :=
  ⟨0,196,⟨#[⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,3,-6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,2,6⟩],[⟨0,1,0,0,false⟩,⟨1,2,0,0,false⟩,⟨2,3,0,1,false⟩,⟨3,4,0,1,false⟩,⟨4,5,0,2,false⟩,⟨5,0,0,2,false⟩,⟨7,8,1,3,false⟩,⟨8,9,1,3,false⟩,⟨9,10,1,4,false⟩,⟨10,11,1,5,false⟩,⟨11,12,1,5,false⟩,⟨12,7,1,6,false⟩,⟨11,13,2,7,false⟩,⟨13,8,2,7,false⟩,⟨14,11,2,7,true⟩,⟨8,14,2,7,true⟩],3⟩,
   []⟩
private def data : Renamed.Data := ⟨#[0,1,2,3,4,5,6,7,8,9,10,11,12,13,14],⟨#[0,1,2,3,4,5,6,7,8,9,10,11,15,14,13,12],#[0,1,2,3,4,5,6,7,8,9,10,11,15,14,13,12],#[false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false]⟩,#[(0,false),(1,false),(2,false),(3,false),(4,false),(5,false),(6,false),(7,true),(8,false),(9,false)],#[.half,.anchor,(.cut 1),(.cut 3),(.cut 5)]⟩
private def inverse : Sites := #[0,1,2,3,4,5,6,7,8,9,10,11,12,13,14]

def arrow : ExclusionArrow 2 :=
  Renamed.graphArrow (src:=(0,196)) (dst:=(0,160)) (m:=sourceRecord.model)
    (t:=GroupArrows8de3d754ea28ee5a.destination.model) (d:=data) (w:=inverse)
    (Original2P0Catalog.hit (by decide +kernel)) GroupArrows8de3d754ea28ee5a.lookup_dst (by decide +kernel) (by decide +kernel)
    (by decide +kernel) (by decide +kernel) (Renamed.localGeometry_of_leaves (by decide +kernel)) (Renamed.banRows_of_signatures (by decide +kernel))

theorem transfer : IndexedExclusion 2 (0,160) → IndexedExclusion 2 (0,196) := arrow.pull

end PolygonDissection.ExteriorPortWords.Search.GroupArrows8de3d754ea28ee5a.From2P0L196ToP0L160
#print axioms PolygonDissection.ExteriorPortWords.Search.GroupArrows8de3d754ea28ee5a.From2P0L196ToP0L160.transfer

namespace PolygonDissection.ExteriorPortWords.Search.GroupArrows8de3d754ea28ee5a.From2P0L197ToP0L160
open Renamed
set_option maxRecDepth 100000
set_option maxHeartbeats 0

private def sourceRecord : Record :=
  ⟨0,197,⟨#[⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,3,-6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,2,6⟩],[⟨0,1,0,0,false⟩,⟨1,2,0,0,false⟩,⟨2,3,0,1,false⟩,⟨3,4,0,1,false⟩,⟨4,5,0,2,false⟩,⟨5,0,0,2,false⟩,⟨7,8,1,3,false⟩,⟨8,9,1,3,false⟩,⟨9,10,1,4,false⟩,⟨10,11,1,5,false⟩,⟨11,12,1,5,false⟩,⟨12,7,1,6,false⟩,⟨11,14,2,7,false⟩,⟨14,8,2,7,false⟩,⟨13,11,2,7,true⟩,⟨8,13,2,7,true⟩],3⟩,
   []⟩
private def data : Renamed.Data := ⟨#[0,1,2,3,4,5,6,7,8,9,10,11,12,13,14],⟨#[0,1,2,3,4,5,6,7,8,9,10,11,13,12,15,14],#[0,1,2,3,4,5,6,7,8,9,10,11,13,12,15,14],#[false,false,false,false,false,false,false,false,false,false,false,false,true,true,true,true]⟩,#[(0,false),(1,false),(2,false),(3,false),(4,false),(5,false),(6,false),(7,false),(8,false),(9,false)],#[.half,.anchor,(.cut 1),(.cut 3),(.cut 5)]⟩
private def inverse : Sites := #[0,1,2,3,4,5,6,7,8,9,10,11,12,13,14]

def arrow : ExclusionArrow 2 :=
  Renamed.graphArrow (src:=(0,197)) (dst:=(0,160)) (m:=sourceRecord.model)
    (t:=GroupArrows8de3d754ea28ee5a.destination.model) (d:=data) (w:=inverse)
    (Original2P0Catalog.hit (by decide +kernel)) GroupArrows8de3d754ea28ee5a.lookup_dst (by decide +kernel) (by decide +kernel)
    (by decide +kernel) (by decide +kernel) (Renamed.localGeometry_of_leaves (by decide +kernel)) (Renamed.banRows_of_signatures (by decide +kernel))

theorem transfer : IndexedExclusion 2 (0,160) → IndexedExclusion 2 (0,197) := arrow.pull

end PolygonDissection.ExteriorPortWords.Search.GroupArrows8de3d754ea28ee5a.From2P0L197ToP0L160
#print axioms PolygonDissection.ExteriorPortWords.Search.GroupArrows8de3d754ea28ee5a.From2P0L197ToP0L160.transfer
