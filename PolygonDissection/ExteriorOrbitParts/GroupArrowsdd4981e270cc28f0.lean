import PolygonDissection.ExteriorBanSignatures
import PolygonDissection.ExteriorIndexedArrow
import PolygonDissection.ExteriorLeafTransportCheck
import PolygonDissection.ExteriorOrbitParts.Original2P1Catalog
namespace PolygonDissection.ExteriorPortWords.Search.GroupArrowsdd4981e270cc28f0
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def destination : Record :=
  ⟨1,27,⟨#[⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,2,-6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,3,6⟩,⟨false,2,0⟩],[⟨0,1,0,0,false⟩,⟨1,2,0,0,false⟩,⟨2,3,0,1,false⟩,⟨3,4,0,1,false⟩,⟨4,5,0,2,false⟩,⟨5,0,0,2,false⟩,⟨7,8,1,3,false⟩,⟨8,9,1,3,false⟩,⟨9,10,1,4,false⟩,⟨10,11,1,5,false⟩,⟨11,12,1,5,false⟩,⟨12,7,1,6,false⟩,⟨1,15,2,7,false⟩,⟨6,1,2,7,true⟩,⟨15,6,2,7,true⟩,⟨8,14,3,8,false⟩,⟨13,8,3,8,true⟩,⟨14,13,3,8,true⟩],4⟩,
   []⟩
theorem lookup_dst : lookup 2 1 27=some destination.model := Original2P1Catalog.hit (by decide +kernel)
end PolygonDissection.ExteriorPortWords.Search.GroupArrowsdd4981e270cc28f0

namespace PolygonDissection.ExteriorPortWords.Search.GroupArrowsdd4981e270cc28f0.From2P1L134ToP1L27
open Renamed
set_option maxRecDepth 100000
set_option maxHeartbeats 0

private def sourceRecord : Record :=
  ⟨1,134,⟨#[⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,2,-6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,3,6⟩,⟨false,2,0⟩],[⟨0,1,0,0,false⟩,⟨1,2,0,0,false⟩,⟨2,3,0,1,false⟩,⟨3,4,0,1,false⟩,⟨4,5,0,2,false⟩,⟨5,0,0,2,false⟩,⟨7,8,1,3,false⟩,⟨8,9,1,3,false⟩,⟨9,10,1,4,false⟩,⟨10,11,1,5,false⟩,⟨11,12,1,5,false⟩,⟨12,7,1,6,false⟩,⟨15,3,2,7,false⟩,⟨6,15,2,7,true⟩,⟨3,6,2,7,true⟩,⟨11,14,3,8,false⟩,⟨13,11,3,8,true⟩,⟨14,13,3,8,true⟩],4⟩,
   []⟩
private def data : Renamed.Data := ⟨#[4,5,0,1,2,3,6,10,11,12,7,8,9,13,14,15],⟨#[4,5,0,1,2,3,9,10,11,6,7,8,12,14,13,15,16,17],#[2,3,4,5,0,1,9,10,11,6,7,8,12,14,13,15,16,17],#[false,false,false,false,false,false,false,false,false,false,false,false,true,true,true,false,false,false]⟩,#[(2,false),(0,false),(1,false),(5,false),(6,false),(3,false),(4,false),(7,false),(8,false),(9,false),(10,false)],#[.half,.anchor,(.cut 1),(.cut 3),(.cut 5),(.cut 7),(.cut 9),(.cut 11),(.cut 13)]⟩
private def inverse : Sites := #[2,3,4,5,0,1,6,10,11,12,7,8,9,13,14,15]

def arrow : ExclusionArrow 2 :=
  Renamed.graphArrow (src:=(1,134)) (dst:=(1,27)) (m:=sourceRecord.model)
    (t:=GroupArrowsdd4981e270cc28f0.destination.model) (d:=data) (w:=inverse)
    (Original2P1Catalog.hit (by decide +kernel)) GroupArrowsdd4981e270cc28f0.lookup_dst (by decide +kernel) (by decide +kernel)
    (by decide +kernel) (by decide +kernel) (Renamed.localGeometry_of_leaves (by decide +kernel)) (Renamed.banRows_of_signatures (by decide +kernel))

theorem transfer : IndexedExclusion 2 (1,27) → IndexedExclusion 2 (1,134) := arrow.pull

end PolygonDissection.ExteriorPortWords.Search.GroupArrowsdd4981e270cc28f0.From2P1L134ToP1L27
#print axioms PolygonDissection.ExteriorPortWords.Search.GroupArrowsdd4981e270cc28f0.From2P1L134ToP1L27.transfer

namespace PolygonDissection.ExteriorPortWords.Search.GroupArrowsdd4981e270cc28f0.From2P1L136ToP1L27
open Renamed
set_option maxRecDepth 100000
set_option maxHeartbeats 0

private def sourceRecord : Record :=
  ⟨1,136,⟨#[⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,2,-6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,3,6⟩,⟨false,2,0⟩],[⟨0,1,0,0,false⟩,⟨1,2,0,0,false⟩,⟨2,3,0,1,false⟩,⟨3,4,0,1,false⟩,⟨4,5,0,2,false⟩,⟨5,0,0,2,false⟩,⟨7,8,1,3,false⟩,⟨8,9,1,3,false⟩,⟨9,10,1,4,false⟩,⟨10,11,1,5,false⟩,⟨11,12,1,5,false⟩,⟨12,7,1,6,false⟩,⟨15,3,2,7,false⟩,⟨6,15,2,7,true⟩,⟨3,6,2,7,true⟩,⟨14,8,3,8,false⟩,⟨13,14,3,8,true⟩,⟨8,13,3,8,true⟩],4⟩,
   []⟩
private def data : Renamed.Data := ⟨#[4,5,0,1,2,3,6,7,8,9,10,11,12,13,14,15],⟨#[4,5,0,1,2,3,6,7,8,9,10,11,12,14,13,15,17,16],#[2,3,4,5,0,1,6,7,8,9,10,11,12,14,13,15,17,16],#[false,false,false,false,false,false,false,false,false,false,false,false,true,true,true,true,true,true]⟩,#[(2,false),(0,false),(1,false),(3,false),(4,false),(5,false),(6,false),(7,false),(8,false),(9,false),(10,false)],#[.half,.anchor,(.cut 1),(.cut 3),(.cut 5),(.cut 7),(.cut 9),(.cut 11),(.cut 13)]⟩
private def inverse : Sites := #[2,3,4,5,0,1,6,7,8,9,10,11,12,13,14,15]

def arrow : ExclusionArrow 2 :=
  Renamed.graphArrow (src:=(1,136)) (dst:=(1,27)) (m:=sourceRecord.model)
    (t:=GroupArrowsdd4981e270cc28f0.destination.model) (d:=data) (w:=inverse)
    (Original2P1Catalog.hit (by decide +kernel)) GroupArrowsdd4981e270cc28f0.lookup_dst (by decide +kernel) (by decide +kernel)
    (by decide +kernel) (by decide +kernel) (Renamed.localGeometry_of_leaves (by decide +kernel)) (Renamed.banRows_of_signatures (by decide +kernel))

theorem transfer : IndexedExclusion 2 (1,27) → IndexedExclusion 2 (1,136) := arrow.pull

end PolygonDissection.ExteriorPortWords.Search.GroupArrowsdd4981e270cc28f0.From2P1L136ToP1L27
#print axioms PolygonDissection.ExteriorPortWords.Search.GroupArrowsdd4981e270cc28f0.From2P1L136ToP1L27.transfer

namespace PolygonDissection.ExteriorPortWords.Search.GroupArrowsdd4981e270cc28f0.From2P1L137ToP1L27
open Renamed
set_option maxRecDepth 100000
set_option maxHeartbeats 0

private def sourceRecord : Record :=
  ⟨1,137,⟨#[⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,2,-6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,3,6⟩,⟨false,2,0⟩],[⟨0,1,0,0,false⟩,⟨1,2,0,0,false⟩,⟨2,3,0,1,false⟩,⟨3,4,0,1,false⟩,⟨4,5,0,2,false⟩,⟨5,0,0,2,false⟩,⟨7,8,1,3,false⟩,⟨8,9,1,3,false⟩,⟨9,10,1,4,false⟩,⟨10,11,1,5,false⟩,⟨11,12,1,5,false⟩,⟨12,7,1,6,false⟩,⟨15,3,2,7,false⟩,⟨6,15,2,7,true⟩,⟨3,6,2,7,true⟩,⟨14,11,3,8,false⟩,⟨13,14,3,8,true⟩,⟨11,13,3,8,true⟩],4⟩,
   []⟩
private def data : Renamed.Data := ⟨#[4,5,0,1,2,3,6,10,11,12,7,8,9,13,14,15],⟨#[4,5,0,1,2,3,9,10,11,6,7,8,12,14,13,15,17,16],#[2,3,4,5,0,1,9,10,11,6,7,8,12,14,13,15,17,16],#[false,false,false,false,false,false,false,false,false,false,false,false,true,true,true,true,true,true]⟩,#[(2,false),(0,false),(1,false),(5,false),(6,false),(3,false),(4,false),(7,false),(8,false),(9,false),(10,false)],#[.half,.anchor,(.cut 1),(.cut 3),(.cut 5),(.cut 7),(.cut 9),(.cut 11),(.cut 13)]⟩
private def inverse : Sites := #[2,3,4,5,0,1,6,10,11,12,7,8,9,13,14,15]

def arrow : ExclusionArrow 2 :=
  Renamed.graphArrow (src:=(1,137)) (dst:=(1,27)) (m:=sourceRecord.model)
    (t:=GroupArrowsdd4981e270cc28f0.destination.model) (d:=data) (w:=inverse)
    (Original2P1Catalog.hit (by decide +kernel)) GroupArrowsdd4981e270cc28f0.lookup_dst (by decide +kernel) (by decide +kernel)
    (by decide +kernel) (by decide +kernel) (Renamed.localGeometry_of_leaves (by decide +kernel)) (Renamed.banRows_of_signatures (by decide +kernel))

theorem transfer : IndexedExclusion 2 (1,27) → IndexedExclusion 2 (1,137) := arrow.pull

end PolygonDissection.ExteriorPortWords.Search.GroupArrowsdd4981e270cc28f0.From2P1L137ToP1L27
#print axioms PolygonDissection.ExteriorPortWords.Search.GroupArrowsdd4981e270cc28f0.From2P1L137ToP1L27.transfer

namespace PolygonDissection.ExteriorPortWords.Search.GroupArrowsdd4981e270cc28f0.From2P1L144ToP1L27
open Renamed
set_option maxRecDepth 100000
set_option maxHeartbeats 0

private def sourceRecord : Record :=
  ⟨1,144,⟨#[⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,2,-6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,3,6⟩,⟨false,2,0⟩],[⟨0,1,0,0,false⟩,⟨1,2,0,0,false⟩,⟨2,3,0,1,false⟩,⟨3,4,0,1,false⟩,⟨4,5,0,2,false⟩,⟨5,0,0,2,false⟩,⟨7,8,1,3,false⟩,⟨8,9,1,3,false⟩,⟨9,10,1,4,false⟩,⟨10,11,1,5,false⟩,⟨11,12,1,5,false⟩,⟨12,7,1,6,false⟩,⟨15,5,2,7,false⟩,⟨6,15,2,7,true⟩,⟨5,6,2,7,true⟩,⟨8,14,3,8,false⟩,⟨13,8,3,8,true⟩,⟨14,13,3,8,true⟩],4⟩,
   []⟩
private def data : Renamed.Data := ⟨#[0,5,4,3,2,1,6,7,8,9,10,11,12,13,14,15],⟨#[5,4,3,2,1,0,6,7,8,9,10,11,12,14,13,15,16,17],#[5,4,3,2,1,0,6,7,8,9,10,11,12,14,13,15,16,17],#[true,true,true,true,true,true,false,false,false,false,false,false,true,true,true,false,false,false]⟩,#[(2,false),(1,false),(0,false),(3,false),(4,false),(5,false),(6,false),(7,false),(8,false),(9,false),(10,false)],#[.half,.anchor,(.cut 1),(.cut 3),(.cut 5),(.cut 7),(.cut 9),(.cut 11),(.cut 13)]⟩
private def inverse : Sites := #[0,5,4,3,2,1,6,7,8,9,10,11,12,13,14,15]

def arrow : ExclusionArrow 2 :=
  Renamed.graphArrow (src:=(1,144)) (dst:=(1,27)) (m:=sourceRecord.model)
    (t:=GroupArrowsdd4981e270cc28f0.destination.model) (d:=data) (w:=inverse)
    (Original2P1Catalog.hit (by decide +kernel)) GroupArrowsdd4981e270cc28f0.lookup_dst (by decide +kernel) (by decide +kernel)
    (by decide +kernel) (by decide +kernel) (Renamed.localGeometry_of_leaves (by decide +kernel)) (Renamed.banRows_of_signatures (by decide +kernel))

theorem transfer : IndexedExclusion 2 (1,27) → IndexedExclusion 2 (1,144) := arrow.pull

end PolygonDissection.ExteriorPortWords.Search.GroupArrowsdd4981e270cc28f0.From2P1L144ToP1L27
#print axioms PolygonDissection.ExteriorPortWords.Search.GroupArrowsdd4981e270cc28f0.From2P1L144ToP1L27.transfer

namespace PolygonDissection.ExteriorPortWords.Search.GroupArrowsdd4981e270cc28f0.From2P1L147ToP1L27
open Renamed
set_option maxRecDepth 100000
set_option maxHeartbeats 0

private def sourceRecord : Record :=
  ⟨1,147,⟨#[⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,2,-6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,3,6⟩,⟨false,2,0⟩],[⟨0,1,0,0,false⟩,⟨1,2,0,0,false⟩,⟨2,3,0,1,false⟩,⟨3,4,0,1,false⟩,⟨4,5,0,2,false⟩,⟨5,0,0,2,false⟩,⟨7,8,1,3,false⟩,⟨8,9,1,3,false⟩,⟨9,10,1,4,false⟩,⟨10,11,1,5,false⟩,⟨11,12,1,5,false⟩,⟨12,7,1,6,false⟩,⟨15,5,2,7,false⟩,⟨6,15,2,7,true⟩,⟨5,6,2,7,true⟩,⟨11,14,3,8,false⟩,⟨13,11,3,8,true⟩,⟨14,13,3,8,true⟩],4⟩,
   []⟩
private def data : Renamed.Data := ⟨#[0,5,4,3,2,1,6,10,11,12,7,8,9,13,14,15],⟨#[5,4,3,2,1,0,9,10,11,6,7,8,12,14,13,15,16,17],#[5,4,3,2,1,0,9,10,11,6,7,8,12,14,13,15,16,17],#[true,true,true,true,true,true,false,false,false,false,false,false,true,true,true,false,false,false]⟩,#[(2,false),(1,false),(0,false),(5,false),(6,false),(3,false),(4,false),(7,false),(8,false),(9,false),(10,false)],#[.half,.anchor,(.cut 1),(.cut 3),(.cut 5),(.cut 7),(.cut 9),(.cut 11),(.cut 13)]⟩
private def inverse : Sites := #[0,5,4,3,2,1,6,10,11,12,7,8,9,13,14,15]

def arrow : ExclusionArrow 2 :=
  Renamed.graphArrow (src:=(1,147)) (dst:=(1,27)) (m:=sourceRecord.model)
    (t:=GroupArrowsdd4981e270cc28f0.destination.model) (d:=data) (w:=inverse)
    (Original2P1Catalog.hit (by decide +kernel)) GroupArrowsdd4981e270cc28f0.lookup_dst (by decide +kernel) (by decide +kernel)
    (by decide +kernel) (by decide +kernel) (Renamed.localGeometry_of_leaves (by decide +kernel)) (Renamed.banRows_of_signatures (by decide +kernel))

theorem transfer : IndexedExclusion 2 (1,27) → IndexedExclusion 2 (1,147) := arrow.pull

end PolygonDissection.ExteriorPortWords.Search.GroupArrowsdd4981e270cc28f0.From2P1L147ToP1L27
#print axioms PolygonDissection.ExteriorPortWords.Search.GroupArrowsdd4981e270cc28f0.From2P1L147ToP1L27.transfer

namespace PolygonDissection.ExteriorPortWords.Search.GroupArrowsdd4981e270cc28f0.From2P1L149ToP1L27
open Renamed
set_option maxRecDepth 100000
set_option maxHeartbeats 0

private def sourceRecord : Record :=
  ⟨1,149,⟨#[⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,2,-6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,3,6⟩,⟨false,2,0⟩],[⟨0,1,0,0,false⟩,⟨1,2,0,0,false⟩,⟨2,3,0,1,false⟩,⟨3,4,0,1,false⟩,⟨4,5,0,2,false⟩,⟨5,0,0,2,false⟩,⟨7,8,1,3,false⟩,⟨8,9,1,3,false⟩,⟨9,10,1,4,false⟩,⟨10,11,1,5,false⟩,⟨11,12,1,5,false⟩,⟨12,7,1,6,false⟩,⟨15,5,2,7,false⟩,⟨6,15,2,7,true⟩,⟨5,6,2,7,true⟩,⟨14,8,3,8,false⟩,⟨13,14,3,8,true⟩,⟨8,13,3,8,true⟩],4⟩,
   []⟩
private def data : Renamed.Data := ⟨#[0,5,4,3,2,1,6,7,8,9,10,11,12,13,14,15],⟨#[5,4,3,2,1,0,6,7,8,9,10,11,12,14,13,15,17,16],#[5,4,3,2,1,0,6,7,8,9,10,11,12,14,13,15,17,16],#[true,true,true,true,true,true,false,false,false,false,false,false,true,true,true,true,true,true]⟩,#[(2,false),(1,false),(0,false),(3,false),(4,false),(5,false),(6,false),(7,false),(8,false),(9,false),(10,false)],#[.half,.anchor,(.cut 1),(.cut 3),(.cut 5),(.cut 7),(.cut 9),(.cut 11),(.cut 13)]⟩
private def inverse : Sites := #[0,5,4,3,2,1,6,7,8,9,10,11,12,13,14,15]

def arrow : ExclusionArrow 2 :=
  Renamed.graphArrow (src:=(1,149)) (dst:=(1,27)) (m:=sourceRecord.model)
    (t:=GroupArrowsdd4981e270cc28f0.destination.model) (d:=data) (w:=inverse)
    (Original2P1Catalog.hit (by decide +kernel)) GroupArrowsdd4981e270cc28f0.lookup_dst (by decide +kernel) (by decide +kernel)
    (by decide +kernel) (by decide +kernel) (Renamed.localGeometry_of_leaves (by decide +kernel)) (Renamed.banRows_of_signatures (by decide +kernel))

theorem transfer : IndexedExclusion 2 (1,27) → IndexedExclusion 2 (1,149) := arrow.pull

end PolygonDissection.ExteriorPortWords.Search.GroupArrowsdd4981e270cc28f0.From2P1L149ToP1L27
#print axioms PolygonDissection.ExteriorPortWords.Search.GroupArrowsdd4981e270cc28f0.From2P1L149ToP1L27.transfer

namespace PolygonDissection.ExteriorPortWords.Search.GroupArrowsdd4981e270cc28f0.From2P1L150ToP1L27
open Renamed
set_option maxRecDepth 100000
set_option maxHeartbeats 0

private def sourceRecord : Record :=
  ⟨1,150,⟨#[⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,2,-6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,3,6⟩,⟨false,2,0⟩],[⟨0,1,0,0,false⟩,⟨1,2,0,0,false⟩,⟨2,3,0,1,false⟩,⟨3,4,0,1,false⟩,⟨4,5,0,2,false⟩,⟨5,0,0,2,false⟩,⟨7,8,1,3,false⟩,⟨8,9,1,3,false⟩,⟨9,10,1,4,false⟩,⟨10,11,1,5,false⟩,⟨11,12,1,5,false⟩,⟨12,7,1,6,false⟩,⟨15,5,2,7,false⟩,⟨6,15,2,7,true⟩,⟨5,6,2,7,true⟩,⟨14,11,3,8,false⟩,⟨13,14,3,8,true⟩,⟨11,13,3,8,true⟩],4⟩,
   []⟩
private def data : Renamed.Data := ⟨#[0,5,4,3,2,1,6,10,11,12,7,8,9,13,14,15],⟨#[5,4,3,2,1,0,9,10,11,6,7,8,12,14,13,15,17,16],#[5,4,3,2,1,0,9,10,11,6,7,8,12,14,13,15,17,16],#[true,true,true,true,true,true,false,false,false,false,false,false,true,true,true,true,true,true]⟩,#[(2,false),(1,false),(0,false),(5,false),(6,false),(3,false),(4,false),(7,false),(8,false),(9,false),(10,false)],#[.half,.anchor,(.cut 1),(.cut 3),(.cut 5),(.cut 7),(.cut 9),(.cut 11),(.cut 13)]⟩
private def inverse : Sites := #[0,5,4,3,2,1,6,10,11,12,7,8,9,13,14,15]

def arrow : ExclusionArrow 2 :=
  Renamed.graphArrow (src:=(1,150)) (dst:=(1,27)) (m:=sourceRecord.model)
    (t:=GroupArrowsdd4981e270cc28f0.destination.model) (d:=data) (w:=inverse)
    (Original2P1Catalog.hit (by decide +kernel)) GroupArrowsdd4981e270cc28f0.lookup_dst (by decide +kernel) (by decide +kernel)
    (by decide +kernel) (by decide +kernel) (Renamed.localGeometry_of_leaves (by decide +kernel)) (Renamed.banRows_of_signatures (by decide +kernel))

theorem transfer : IndexedExclusion 2 (1,27) → IndexedExclusion 2 (1,150) := arrow.pull

end PolygonDissection.ExteriorPortWords.Search.GroupArrowsdd4981e270cc28f0.From2P1L150ToP1L27
#print axioms PolygonDissection.ExteriorPortWords.Search.GroupArrowsdd4981e270cc28f0.From2P1L150ToP1L27.transfer
