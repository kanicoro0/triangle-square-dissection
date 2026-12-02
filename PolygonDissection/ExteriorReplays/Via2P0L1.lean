-- Oriented site, row, and ban transport checked on the original catalog.
import PolygonDissection.ExteriorBlockTransport
import PolygonDissection.ExteriorReplays.Run2P0L0
namespace PolygonDissection.ExteriorPortWords.Search.Via2P0L1
open Renamed
set_option maxRecDepth 100000
set_option maxHeartbeats 0
def record : Record :=
  ⟨0,1,⟨#[⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,3,-6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,2,6⟩,⟨true,2,0⟩],[⟨0,1,0,0,false⟩,⟨1,2,0,0,false⟩,⟨2,3,0,1,false⟩,⟨3,4,0,1,false⟩,⟨4,5,0,2,false⟩,⟨5,0,0,2,false⟩,⟨7,8,1,3,false⟩,⟨8,9,1,3,false⟩,⟨9,10,1,4,false⟩,⟨10,11,1,5,false⟩,⟨11,12,1,5,false⟩,⟨12,7,1,6,false⟩,⟨8,11,2,7,false⟩,⟨13,8,2,7,true⟩,⟨11,13,2,7,true⟩,⟨15,13,3,8,false⟩,⟨14,15,3,8,true⟩,⟨13,14,3,8,true⟩],4⟩,
   []⟩
def records := [record]
private def representative := Run2P0L0.records.get ⟨0,by decide⟩
private def data : Renamed.Data := ⟨#[0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15],⟨#[0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,17,16],#[0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,17,16],#[false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,true,true,true]⟩,#[(0,false),(1,false),(2,false),(3,false),(4,false),(5,false),(6,false),(7,false),(8,false),(9,false),(10,false)],#[.half,.anchor,(.cut 1),(.cut 3),(.cut 5),(.cut 7),(.cut 9),(.cut 11),(.cut 13)]⟩
theorem model_eq : lookup 2 0 1=some record.model := by decide +kernel
private theorem other_eq : lookup 2 representative.profile representative.layout=some representative.model := by decide +kernel
private theorem geom : localGeometry record.model representative.model data=true := by decide +kernel
private theorem rules : banRows record.model representative.model data=true := by decide +kernel
private def inverse : Sites := #[0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15]
private theorem inverseOK : inverseTest record.model.vertices.size representative.model.vertices.size data.sites inverse=true := by decide +kernel
private theorem rows : (groupedCatalog record.model).all (blockRow record.model representative.model data)=true := by decide +kernel
theorem excluded {r : Record} (hr : r∈records) {m b} (hm : lookup 2 r.profile r.layout=some m) (hb : b∈bansFor m) : ¬Candidate m b := by
  obtain rfl : r=record := List.mem_singleton.mp hr
  obtain rfl := Option.some.inj (model_eq.symm.trans hm)
  exact Renamed.checked_blocks (by decide +kernel) (by decide +kernel) inverseOK rows geom rules hb
    (fun _ h => Run2P0L0.excluded (List.get_mem ..) other_eq h)
end PolygonDissection.ExteriorPortWords.Search.Via2P0L1
#print axioms PolygonDissection.ExteriorPortWords.Search.Via2P0L1.excluded
