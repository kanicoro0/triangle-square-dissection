import PolygonDissection.ExteriorBanSignatures
import PolygonDissection.ExteriorIndexedArrow
import PolygonDissection.ExteriorLeafTransportCheck
import PolygonDissection.ExteriorOrbitParts.Original2P0Catalog
namespace PolygonDissection.ExteriorPortWords.Search.GroupArrows0293f1b9ce79567c
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def destination : Record :=
  ⟨0,163,⟨#[⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,3,-6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,2,6⟩,⟨true,2,0⟩],[⟨0,1,0,0,false⟩,⟨1,2,0,0,false⟩,⟨2,3,0,1,false⟩,⟨3,4,0,1,false⟩,⟨4,5,0,2,false⟩,⟨5,0,0,2,false⟩,⟨7,8,1,3,false⟩,⟨8,9,1,3,false⟩,⟨9,10,1,4,false⟩,⟨10,11,1,5,false⟩,⟨11,12,1,5,false⟩,⟨12,7,1,6,false⟩,⟨8,13,2,7,false⟩,⟨13,14,2,7,false⟩,⟨14,15,2,7,false⟩,⟨15,8,2,7,true⟩],3⟩,
   []⟩
theorem lookup_dst : lookup 2 0 163=some destination.model := Original2P0Catalog.hit (by decide +kernel)
end PolygonDissection.ExteriorPortWords.Search.GroupArrows0293f1b9ce79567c

namespace PolygonDissection.ExteriorPortWords.Search.GroupArrows0293f1b9ce79567c.From2P0L206ToP0L163
open Renamed
set_option maxRecDepth 100000
set_option maxHeartbeats 0

private def sourceRecord : Record :=
  ⟨0,206,⟨#[⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,3,-6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,2,6⟩,⟨true,2,0⟩],[⟨0,1,0,0,false⟩,⟨1,2,0,0,false⟩,⟨2,3,0,1,false⟩,⟨3,4,0,1,false⟩,⟨4,5,0,2,false⟩,⟨5,0,0,2,false⟩,⟨7,8,1,3,false⟩,⟨8,9,1,3,false⟩,⟨9,10,1,4,false⟩,⟨10,11,1,5,false⟩,⟨11,12,1,5,false⟩,⟨12,7,1,6,false⟩,⟨15,8,2,7,false⟩,⟨14,15,2,7,true⟩,⟨13,14,2,7,true⟩,⟨8,13,2,7,true⟩],3⟩,
   []⟩
private def data : Renamed.Data := ⟨#[0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15],⟨#[0,1,2,3,4,5,6,7,8,9,10,11,15,14,13,12],#[0,1,2,3,4,5,6,7,8,9,10,11,15,14,13,12],#[false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false]⟩,#[(0,false),(1,false),(2,false),(3,false),(4,false),(5,false),(6,false),(7,true),(8,false),(9,false)],#[.half,.anchor,(.cut 1),(.cut 3),(.cut 5)]⟩
private def inverse : Sites := #[0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15]

def arrow : ExclusionArrow 2 :=
  Renamed.graphArrow (src:=(0,206)) (dst:=(0,163)) (m:=sourceRecord.model)
    (t:=GroupArrows0293f1b9ce79567c.destination.model) (d:=data) (w:=inverse)
    (Original2P0Catalog.hit (by decide +kernel)) GroupArrows0293f1b9ce79567c.lookup_dst (by decide +kernel) (by decide +kernel)
    (by decide +kernel) (by decide +kernel) (Renamed.localGeometry_of_leaves (by decide +kernel)) (Renamed.banRows_of_signatures (by decide +kernel))

theorem transfer : IndexedExclusion 2 (0,163) → IndexedExclusion 2 (0,206) := arrow.pull

end PolygonDissection.ExteriorPortWords.Search.GroupArrows0293f1b9ce79567c.From2P0L206ToP0L163
#print axioms PolygonDissection.ExteriorPortWords.Search.GroupArrows0293f1b9ce79567c.From2P0L206ToP0L163.transfer

namespace PolygonDissection.ExteriorPortWords.Search.GroupArrows0293f1b9ce79567c.From2P0L207ToP0L163
open Renamed
set_option maxRecDepth 100000
set_option maxHeartbeats 0

private def sourceRecord : Record :=
  ⟨0,207,⟨#[⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,3,-6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,2,6⟩,⟨true,2,0⟩],[⟨0,1,0,0,false⟩,⟨1,2,0,0,false⟩,⟨2,3,0,1,false⟩,⟨3,4,0,1,false⟩,⟨4,5,0,2,false⟩,⟨5,0,0,2,false⟩,⟨7,8,1,3,false⟩,⟨8,9,1,3,false⟩,⟨9,10,1,4,false⟩,⟨10,11,1,5,false⟩,⟨11,12,1,5,false⟩,⟨12,7,1,6,false⟩,⟨15,14,2,7,false⟩,⟨14,13,2,7,false⟩,⟨13,11,2,7,false⟩,⟨11,15,2,7,true⟩],3⟩,
   []⟩
private def data : Renamed.Data := ⟨#[0,1,2,3,4,5,6,10,11,12,7,8,9,13,14,15],⟨#[0,1,2,3,4,5,9,10,11,6,7,8,14,13,12,15],#[0,1,2,3,4,5,9,10,11,6,7,8,14,13,12,15],#[false,false,false,false,false,false,false,false,false,false,false,false,true,true,true,true]⟩,#[(0,false),(1,false),(2,false),(5,false),(6,false),(3,false),(4,false),(7,false),(8,false),(9,false)],#[.half,.anchor,(.cut 1),(.cut 3),(.cut 5)]⟩
private def inverse : Sites := #[0,1,2,3,4,5,6,10,11,12,7,8,9,13,14,15]

def arrow : ExclusionArrow 2 :=
  Renamed.graphArrow (src:=(0,207)) (dst:=(0,163)) (m:=sourceRecord.model)
    (t:=GroupArrows0293f1b9ce79567c.destination.model) (d:=data) (w:=inverse)
    (Original2P0Catalog.hit (by decide +kernel)) GroupArrows0293f1b9ce79567c.lookup_dst (by decide +kernel) (by decide +kernel)
    (by decide +kernel) (by decide +kernel) (Renamed.localGeometry_of_leaves (by decide +kernel)) (Renamed.banRows_of_signatures (by decide +kernel))

theorem transfer : IndexedExclusion 2 (0,163) → IndexedExclusion 2 (0,207) := arrow.pull

end PolygonDissection.ExteriorPortWords.Search.GroupArrows0293f1b9ce79567c.From2P0L207ToP0L163
#print axioms PolygonDissection.ExteriorPortWords.Search.GroupArrows0293f1b9ce79567c.From2P0L207ToP0L163.transfer

namespace PolygonDissection.ExteriorPortWords.Search.GroupArrows0293f1b9ce79567c.From2P0L210ToP0L163
open Renamed
set_option maxRecDepth 100000
set_option maxHeartbeats 0

private def sourceRecord : Record :=
  ⟨0,210,⟨#[⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,3,-6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,2,6⟩,⟨true,2,0⟩],[⟨0,1,0,0,false⟩,⟨1,2,0,0,false⟩,⟨2,3,0,1,false⟩,⟨3,4,0,1,false⟩,⟨4,5,0,2,false⟩,⟨5,0,0,2,false⟩,⟨7,8,1,3,false⟩,⟨8,9,1,3,false⟩,⟨9,10,1,4,false⟩,⟨10,11,1,5,false⟩,⟨11,12,1,5,false⟩,⟨12,7,1,6,false⟩,⟨15,11,2,7,false⟩,⟨14,15,2,7,true⟩,⟨13,14,2,7,true⟩,⟨11,13,2,7,true⟩],3⟩,
   []⟩
private def data : Renamed.Data := ⟨#[0,1,2,3,4,5,6,10,11,12,7,8,9,13,14,15],⟨#[0,1,2,3,4,5,9,10,11,6,7,8,15,14,13,12],#[0,1,2,3,4,5,9,10,11,6,7,8,15,14,13,12],#[false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false]⟩,#[(0,false),(1,false),(2,false),(5,false),(6,false),(3,false),(4,false),(7,true),(8,false),(9,false)],#[.half,.anchor,(.cut 1),(.cut 3),(.cut 5)]⟩
private def inverse : Sites := #[0,1,2,3,4,5,6,10,11,12,7,8,9,13,14,15]

def arrow : ExclusionArrow 2 :=
  Renamed.graphArrow (src:=(0,210)) (dst:=(0,163)) (m:=sourceRecord.model)
    (t:=GroupArrows0293f1b9ce79567c.destination.model) (d:=data) (w:=inverse)
    (Original2P0Catalog.hit (by decide +kernel)) GroupArrows0293f1b9ce79567c.lookup_dst (by decide +kernel) (by decide +kernel)
    (by decide +kernel) (by decide +kernel) (Renamed.localGeometry_of_leaves (by decide +kernel)) (Renamed.banRows_of_signatures (by decide +kernel))

theorem transfer : IndexedExclusion 2 (0,163) → IndexedExclusion 2 (0,210) := arrow.pull

end PolygonDissection.ExteriorPortWords.Search.GroupArrows0293f1b9ce79567c.From2P0L210ToP0L163
#print axioms PolygonDissection.ExteriorPortWords.Search.GroupArrows0293f1b9ce79567c.From2P0L210ToP0L163.transfer
