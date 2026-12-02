import PolygonDissection.ExteriorBanSignatures
import PolygonDissection.ExteriorIndexedArrow
import PolygonDissection.ExteriorLeafTransportCheck
import PolygonDissection.ExteriorOrbitParts.Original2P1Catalog
namespace PolygonDissection.ExteriorPortWords.Search.GroupArrows307c7db44ee576e4
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def destination : Record :=
  ⟨1,158,⟨#[⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,2,-6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,3,6⟩,⟨false,2,0⟩,⟨false,2,0⟩,⟨true,2,0⟩],[⟨0,1,0,0,false⟩,⟨1,2,0,0,false⟩,⟨2,3,0,1,false⟩,⟨3,4,0,1,false⟩,⟨4,5,0,2,false⟩,⟨5,0,0,2,false⟩,⟨7,8,1,3,false⟩,⟨8,9,1,3,false⟩,⟨9,10,1,4,false⟩,⟨10,11,1,5,false⟩,⟨11,12,1,5,false⟩,⟨12,7,1,6,false⟩,⟨15,16,2,7,false⟩,⟨6,15,2,7,true⟩,⟨16,6,2,7,true⟩,⟨8,17,3,8,false⟩,⟨13,8,3,8,true⟩,⟨17,13,3,8,true⟩],4⟩,
   []⟩
theorem lookup_dst : lookup 2 1 158=some destination.model := Original2P1Catalog.hit (by decide +kernel)
end PolygonDissection.ExteriorPortWords.Search.GroupArrows307c7db44ee576e4

namespace PolygonDissection.ExteriorPortWords.Search.GroupArrows307c7db44ee576e4.From2P1L161ToP1L158
open Renamed
set_option maxRecDepth 100000
set_option maxHeartbeats 0

private def sourceRecord : Record :=
  ⟨1,161,⟨#[⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,2,-6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,3,6⟩,⟨false,2,0⟩,⟨false,2,0⟩,⟨true,2,0⟩],[⟨0,1,0,0,false⟩,⟨1,2,0,0,false⟩,⟨2,3,0,1,false⟩,⟨3,4,0,1,false⟩,⟨4,5,0,2,false⟩,⟨5,0,0,2,false⟩,⟨7,8,1,3,false⟩,⟨8,9,1,3,false⟩,⟨9,10,1,4,false⟩,⟨10,11,1,5,false⟩,⟨11,12,1,5,false⟩,⟨12,7,1,6,false⟩,⟨15,16,2,7,false⟩,⟨6,15,2,7,true⟩,⟨16,6,2,7,true⟩,⟨11,17,3,8,false⟩,⟨13,11,3,8,true⟩,⟨17,13,3,8,true⟩],4⟩,
   []⟩
private def data : Renamed.Data := ⟨#[0,1,2,3,4,5,6,10,11,12,7,8,9,13,14,15,16,17],⟨#[0,1,2,3,4,5,9,10,11,6,7,8,12,13,14,15,16,17],#[0,1,2,3,4,5,9,10,11,6,7,8,12,13,14,15,16,17],#[false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false]⟩,#[(0,false),(1,false),(2,false),(5,false),(6,false),(3,false),(4,false),(7,false),(8,false),(9,false),(10,false)],#[.half,.anchor,(.cut 1),(.cut 3),(.cut 5),(.cut 7),(.cut 9),(.cut 11),(.cut 13)]⟩
private def inverse : Sites := #[0,1,2,3,4,5,6,10,11,12,7,8,9,13,14,15,16,17]

def arrow : ExclusionArrow 2 :=
  Renamed.graphArrow (src:=(1,161)) (dst:=(1,158)) (m:=sourceRecord.model)
    (t:=GroupArrows307c7db44ee576e4.destination.model) (d:=data) (w:=inverse)
    (Original2P1Catalog.hit (by decide +kernel)) GroupArrows307c7db44ee576e4.lookup_dst (by decide +kernel) (by decide +kernel)
    (by decide +kernel) (by decide +kernel) (Renamed.localGeometry_of_leaves (by decide +kernel)) (Renamed.banRows_of_signatures (by decide +kernel))

theorem transfer : IndexedExclusion 2 (1,158) → IndexedExclusion 2 (1,161) := arrow.pull

end PolygonDissection.ExteriorPortWords.Search.GroupArrows307c7db44ee576e4.From2P1L161ToP1L158
#print axioms PolygonDissection.ExteriorPortWords.Search.GroupArrows307c7db44ee576e4.From2P1L161ToP1L158.transfer

namespace PolygonDissection.ExteriorPortWords.Search.GroupArrows307c7db44ee576e4.From2P1L165ToP1L158
open Renamed
set_option maxRecDepth 100000
set_option maxHeartbeats 0

private def sourceRecord : Record :=
  ⟨1,165,⟨#[⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,2,-6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,3,6⟩,⟨false,2,0⟩,⟨false,2,0⟩,⟨true,2,0⟩],[⟨0,1,0,0,false⟩,⟨1,2,0,0,false⟩,⟨2,3,0,1,false⟩,⟨3,4,0,1,false⟩,⟨4,5,0,2,false⟩,⟨5,0,0,2,false⟩,⟨7,8,1,3,false⟩,⟨8,9,1,3,false⟩,⟨9,10,1,4,false⟩,⟨10,11,1,5,false⟩,⟨11,12,1,5,false⟩,⟨12,7,1,6,false⟩,⟨15,16,2,7,false⟩,⟨6,15,2,7,true⟩,⟨16,6,2,7,true⟩,⟨17,8,3,8,false⟩,⟨13,17,3,8,true⟩,⟨8,13,3,8,true⟩],4⟩,
   []⟩
private def data : Renamed.Data := ⟨#[0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17],⟨#[0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,17,16],#[0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,17,16],#[false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,true,true,true]⟩,#[(0,false),(1,false),(2,false),(3,false),(4,false),(5,false),(6,false),(7,false),(8,false),(9,false),(10,false)],#[.half,.anchor,(.cut 1),(.cut 3),(.cut 5),(.cut 7),(.cut 9),(.cut 11),(.cut 13)]⟩
private def inverse : Sites := #[0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17]

def arrow : ExclusionArrow 2 :=
  Renamed.graphArrow (src:=(1,165)) (dst:=(1,158)) (m:=sourceRecord.model)
    (t:=GroupArrows307c7db44ee576e4.destination.model) (d:=data) (w:=inverse)
    (Original2P1Catalog.hit (by decide +kernel)) GroupArrows307c7db44ee576e4.lookup_dst (by decide +kernel) (by decide +kernel)
    (by decide +kernel) (by decide +kernel) (Renamed.localGeometry_of_leaves (by decide +kernel)) (Renamed.banRows_of_signatures (by decide +kernel))

theorem transfer : IndexedExclusion 2 (1,158) → IndexedExclusion 2 (1,165) := arrow.pull

end PolygonDissection.ExteriorPortWords.Search.GroupArrows307c7db44ee576e4.From2P1L165ToP1L158
#print axioms PolygonDissection.ExteriorPortWords.Search.GroupArrows307c7db44ee576e4.From2P1L165ToP1L158.transfer

namespace PolygonDissection.ExteriorPortWords.Search.GroupArrows307c7db44ee576e4.From2P1L166ToP1L158
open Renamed
set_option maxRecDepth 100000
set_option maxHeartbeats 0

private def sourceRecord : Record :=
  ⟨1,166,⟨#[⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,2,-6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,3,6⟩,⟨false,2,0⟩,⟨false,2,0⟩,⟨true,2,0⟩],[⟨0,1,0,0,false⟩,⟨1,2,0,0,false⟩,⟨2,3,0,1,false⟩,⟨3,4,0,1,false⟩,⟨4,5,0,2,false⟩,⟨5,0,0,2,false⟩,⟨7,8,1,3,false⟩,⟨8,9,1,3,false⟩,⟨9,10,1,4,false⟩,⟨10,11,1,5,false⟩,⟨11,12,1,5,false⟩,⟨12,7,1,6,false⟩,⟨15,16,2,7,false⟩,⟨6,15,2,7,true⟩,⟨16,6,2,7,true⟩,⟨17,11,3,8,false⟩,⟨13,17,3,8,true⟩,⟨11,13,3,8,true⟩],4⟩,
   []⟩
private def data : Renamed.Data := ⟨#[0,1,2,3,4,5,6,10,11,12,7,8,9,13,14,15,16,17],⟨#[0,1,2,3,4,5,9,10,11,6,7,8,12,13,14,15,17,16],#[0,1,2,3,4,5,9,10,11,6,7,8,12,13,14,15,17,16],#[false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,true,true,true]⟩,#[(0,false),(1,false),(2,false),(5,false),(6,false),(3,false),(4,false),(7,false),(8,false),(9,false),(10,false)],#[.half,.anchor,(.cut 1),(.cut 3),(.cut 5),(.cut 7),(.cut 9),(.cut 11),(.cut 13)]⟩
private def inverse : Sites := #[0,1,2,3,4,5,6,10,11,12,7,8,9,13,14,15,16,17]

def arrow : ExclusionArrow 2 :=
  Renamed.graphArrow (src:=(1,166)) (dst:=(1,158)) (m:=sourceRecord.model)
    (t:=GroupArrows307c7db44ee576e4.destination.model) (d:=data) (w:=inverse)
    (Original2P1Catalog.hit (by decide +kernel)) GroupArrows307c7db44ee576e4.lookup_dst (by decide +kernel) (by decide +kernel)
    (by decide +kernel) (by decide +kernel) (Renamed.localGeometry_of_leaves (by decide +kernel)) (Renamed.banRows_of_signatures (by decide +kernel))

theorem transfer : IndexedExclusion 2 (1,158) → IndexedExclusion 2 (1,166) := arrow.pull

end PolygonDissection.ExteriorPortWords.Search.GroupArrows307c7db44ee576e4.From2P1L166ToP1L158
#print axioms PolygonDissection.ExteriorPortWords.Search.GroupArrows307c7db44ee576e4.From2P1L166ToP1L158.transfer
