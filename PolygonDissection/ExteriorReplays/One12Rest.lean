-- Checked data emitted by research/geometry/port-profiles/replay/emit.py
import PolygonDissection.ExteriorSparseReplay

namespace PolygonDissection.ExteriorPortWords.Search.One12Rest
set_option maxRecDepth 100000
set_option maxHeartbeats 0

def records : List Record := [
  ⟨20,3,⟨#[⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,3,-12⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,2,9⟩,⟨true,2,9⟩,⟨true,2,6⟩],[⟨0,1,0,0,false⟩,⟨1,2,0,0,false⟩,⟨2,3,0,1,false⟩,⟨3,4,0,1,false⟩,⟨4,5,0,2,false⟩,⟨5,0,0,2,false⟩,⟨6,7,1,3,false⟩,⟨7,8,1,3,false⟩,⟨8,9,1,4,false⟩,⟨9,10,1,5,false⟩,⟨10,6,1,6,false⟩,⟨9,7,2,7,false⟩,⟨11,9,2,7,true⟩,⟨7,11,2,7,true⟩],3⟩,
   [#[-1,-1,0,1,1,1,-1,-1],#[-1,-1,0,1,-1,1,1,-1],#[-1,-1,1,1,1,-1,-1,-1],#[-1,-1,1,1,-1,-1,1,-1],#[0,1,0,0,-1,0,-1,0],#[1,0,0,0,-1,0,-1,0],#[-1,0,0,1,1,0,-1,0],#[0,-1,0,1,1,0,-1,0]]⟩,
  ⟨20,4,⟨#[⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,3,-12⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,2,9⟩,⟨true,2,9⟩,⟨true,2,6⟩],[⟨0,1,0,0,false⟩,⟨1,2,0,0,false⟩,⟨2,3,0,1,false⟩,⟨3,4,0,1,false⟩,⟨4,5,0,2,false⟩,⟨5,0,0,2,false⟩,⟨6,7,1,3,false⟩,⟨7,8,1,3,false⟩,⟨8,9,1,4,false⟩,⟨9,10,1,5,false⟩,⟨10,6,1,6,false⟩,⟨9,10,2,7,false⟩,⟨11,9,2,7,true⟩,⟨10,11,2,7,true⟩],3⟩,
   [#[-1,-1,0,1,1,1,-1,-1],#[-1,-1,0,1,-1,1,1,-1],#[-1,-1,1,1,1,-1,-1,-1],#[-1,-1,1,1,-1,-1,1,-1],#[-1,0,0,1,1,0,-1,0],#[0,-1,0,1,1,0,-1,0],#[0,1,0,0,-1,0,-1,0],#[1,0,0,0,-1,0,-1,0]]⟩,
  ⟨20,6,⟨#[⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,3,-12⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,2,9⟩,⟨true,2,9⟩,⟨true,2,6⟩],[⟨0,1,0,0,false⟩,⟨1,2,0,0,false⟩,⟨2,3,0,1,false⟩,⟨3,4,0,1,false⟩,⟨4,5,0,2,false⟩,⟨5,0,0,2,false⟩,⟨6,7,1,3,false⟩,⟨7,8,1,3,false⟩,⟨8,9,1,4,false⟩,⟨9,10,1,5,false⟩,⟨10,6,1,6,false⟩,⟨10,7,2,7,false⟩,⟨11,10,2,7,true⟩,⟨7,11,2,7,true⟩],3⟩,
   [#[-1,-1,0,1,1,1,-1,-1],#[-1,-1,0,1,-1,1,1,-1],#[-1,-1,1,1,1,-1,-1,-1],#[-1,-1,1,1,-1,-1,1,-1],#[0,1,0,0,-1,0,-1,0],#[1,0,0,0,-1,0,-1,0],#[-1,0,0,1,1,0,-1,0],#[0,-1,0,1,1,0,-1,0]]⟩,
  ⟨20,7,⟨#[⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,3,-12⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,2,9⟩,⟨true,2,9⟩,⟨true,2,6⟩],[⟨0,1,0,0,false⟩,⟨1,2,0,0,false⟩,⟨2,3,0,1,false⟩,⟨3,4,0,1,false⟩,⟨4,5,0,2,false⟩,⟨5,0,0,2,false⟩,⟨6,7,1,3,false⟩,⟨7,8,1,3,false⟩,⟨8,9,1,4,false⟩,⟨9,10,1,5,false⟩,⟨10,6,1,6,false⟩,⟨10,9,2,7,false⟩,⟨11,10,2,7,true⟩,⟨9,11,2,7,true⟩],3⟩,
   [#[-1,-1,0,1,1,1,-1,-1],#[-1,-1,0,1,-1,1,1,-1],#[-1,-1,1,1,1,-1,-1,-1],#[-1,-1,1,1,-1,-1,1,-1],#[-1,0,0,1,1,0,-1,0],#[0,-1,0,1,1,0,-1,0],#[0,1,0,0,-1,0,-1,0],#[1,0,0,0,-1,0,-1,0]]⟩]

theorem checked : records.all (sparseRecord 1) = true := by decide +kernel

theorem excluded {r : Record} (hr : r ∈ records) {m b}
    (hm : lookup 1 r.profile r.layout = some m) (hb : b ∈ bansFor m) : ¬Candidate m b :=
  sparse_sound (List.all_eq_true.mp checked r hr) hm hb

end PolygonDissection.ExteriorPortWords.Search.One12Rest
#print axioms PolygonDissection.ExteriorPortWords.Search.One12Rest.excluded
