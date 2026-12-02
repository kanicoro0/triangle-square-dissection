-- Checked data emitted by research/geometry/port-profiles/replay/emit.py
import PolygonDissection.ExteriorSparseReplay

namespace PolygonDissection.ExteriorPortWords.Search.Two2
set_option maxRecDepth 100000
set_option maxHeartbeats 0

def records : List Record := [
  ⟨2,0,⟨#[⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,2,-6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,1,3⟩,⟨true,3,12⟩,⟨true,1,3⟩,⟨true,2,6⟩],[⟨0,1,0,0,false⟩,⟨1,2,0,0,false⟩,⟨2,3,0,1,false⟩,⟨3,4,0,1,false⟩,⟨4,5,0,2,false⟩,⟨5,0,0,2,false⟩,⟨7,8,1,3,false⟩,⟨8,9,1,3,false⟩,⟨9,10,1,4,false⟩,⟨10,11,1,5,false⟩,⟨11,12,1,5,false⟩,⟨12,7,1,6,false⟩,⟨1,3,2,7,false⟩,⟨6,1,2,7,true⟩,⟨3,6,2,7,true⟩,⟨8,11,3,8,false⟩,⟨13,8,3,8,true⟩,⟨11,13,3,8,true⟩],4⟩,
   [#[1,-1,-1,-1,1,1,-1,-1,-1],#[-1,1,-1,-1,1,1,-1,-1,-1],#[0,0,-1,0,1,1,-1,0,0]]⟩]

theorem checked : records.all (sparseRecord 2) = true := by decide +kernel

theorem excluded {r : Record} (hr : r ∈ records) {m b}
    (hm : lookup 2 r.profile r.layout = some m) (hb : b ∈ bansFor m) : ¬Candidate m b :=
  sparse_sound (List.all_eq_true.mp checked r hr) hm hb

end PolygonDissection.ExteriorPortWords.Search.Two2
#print axioms PolygonDissection.ExteriorPortWords.Search.Two2.excluded
