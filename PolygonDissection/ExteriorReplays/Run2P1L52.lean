import PolygonDissection.ExteriorReplayParts.Run2P1L52.Data
import PolygonDissection.ExteriorOddCensus

namespace PolygonDissection.ExteriorPortWords.Search.Run2P1L52
set_option maxRecDepth 100000
set_option maxHeartbeats 0

open WeightMasks
set_option maxRecDepth 100000
set_option maxHeartbeats 0

def table : Array (Array (Nat × Nat)) := #[#[(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0)],#[(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0)],#[(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0)],#[(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0)],#[(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0)],#[(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0)],#[(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0)],#[(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0)],#[(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0)],#[(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0)],#[(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0)],#[(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0)],#[(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0)],#[(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0)],#[(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0)],#[(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0)],#[(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0)],#[(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0)]]
def rows0 : List (List Block) := [[⟨10336,2,112176⟩,⟨5128,1,16140⟩,⟨642,1,2499⟩,⟨16661,1,98559⟩],[⟨5184,1,28416⟩,⟨10280,2,124476⟩,⟨642,1,2499⟩,⟨16661,1,98559⟩],[⟨5152,1,24368⟩,⟨10312,2,120332⟩,⟨642,1,2499⟩,⟨16661,1,98559⟩],[⟨10336,2,112176⟩,⟨648,1,14796⟩,⟨5122,1,3843⟩,⟨16661,1,98559⟩]]
def rows1 : List (List Block) := [[⟨704,1,27072⟩,⟨10280,2,124476⟩,⟨5122,1,3843⟩,⟨16661,1,98559⟩],[⟨672,1,23024⟩,⟨10312,2,120332⟩,⟨5122,1,3843⟩,⟨16661,1,98559⟩],[⟨8544,2,176368⟩,⟨5128,1,16140⟩,⟨642,1,2499⟩,⟨18453,1,165439⟩],[⟨5184,1,28416⟩,⟨8488,2,188668⟩,⟨642,1,2499⟩,⟨18453,1,165439⟩]]
def rows2 : List (List Block) := [[⟨5152,1,24368⟩,⟨8520,2,184524⟩,⟨642,1,2499⟩,⟨18453,1,165439⟩],[⟨8544,2,176368⟩,⟨648,1,14796⟩,⟨5122,1,3843⟩,⟨18453,1,165439⟩],[⟨704,1,27072⟩,⟨8488,2,188668⟩,⟨5122,1,3843⟩,⟨18453,1,165439⟩],[⟨672,1,23024⟩,⟨8520,2,184524⟩,⟨5122,1,3843⟩,⟨18453,1,165439⟩]]
def rows3 : List (List Block) := [[⟨5184,1,28416⟩,⟨2344,2,222972⟩,⟨642,1,2499⟩,⟨24597,1,196671⟩],[⟨5152,1,24368⟩,⟨2376,2,218828⟩,⟨642,1,2499⟩,⟨24597,1,196671⟩],[⟨2400,2,210672⟩,⟨5128,1,16140⟩,⟨642,1,2499⟩,⟨24597,1,196671⟩],[⟨4672,1,28032⟩,⟨2344,2,222972⟩,⟨1154,1,2883⟩,⟨24597,1,196671⟩]]
def rows4 : List (List Block) := [[⟨4640,1,23984⟩,⟨2376,2,218828⟩,⟨1154,1,2883⟩,⟨24597,1,196671⟩],[⟨2400,2,210672⟩,⟨4616,1,15756⟩,⟨1154,1,2883⟩,⟨24597,1,196671⟩],[⟨2400,2,210672⟩,⟨1160,1,15180⟩,⟨4610,1,3459⟩,⟨24597,1,196671⟩],[⟨1216,1,27456⟩,⟨2344,2,222972⟩,⟨4610,1,3459⟩,⟨24597,1,196671⟩]]
def rows5 : List (List Block) := [[⟨1184,1,23408⟩,⟨2376,2,218828⟩,⟨4610,1,3459⟩,⟨24597,1,196671⟩],[⟨2400,2,210672⟩,⟨648,1,14796⟩,⟨5122,1,3843⟩,⟨24597,1,196671⟩],[⟨704,1,27072⟩,⟨2344,2,222972⟩,⟨5122,1,3843⟩,⟨24597,1,196671⟩],[⟨672,1,23024⟩,⟨2376,2,218828⟩,⟨5122,1,3843⟩,⟨24597,1,196671⟩]]
def census : List (List Block) := rows0 ++ rows1 ++ rows2 ++ rows3 ++ rows4 ++ rows5 ++ []


open WeightMasks
set_option maxRecDepth 100000
set_option maxHeartbeats 0

theorem covered : coversCheck record.model census=true := by decide +kernel


set_option maxRecDepth 100000
set_option maxHeartbeats 0

def odd0 : OddDual.Ready := ⟨⟨#[],4⟩,[(0,2),(1,2),(2,3),(2,4),(2,5),(2,6),(2,7),(2,8),(2,9),(2,10),(2,11),(2,12),(2,13),(2,14),(2,15),(2,16),(2,17)]⟩
def odd1 : OddDual.Ready := ⟨⟨#[],1⟩,[(0,1),(0,2),(0,3),(0,4),(0,5),(0,6),(0,7),(0,8),(0,9),(0,10),(0,11),(0,12),(0,13),(0,14),(0,15),(0,16),(0,17)]⟩
def odd2 : OddDual.Ready := ⟨⟨#[-1,0,0,1,1,0,-1],0⟩,[(0,1),(0,2),(1,2),(0,3),(1,3),(0,4),(1,4),(0,5),(1,5),(0,9),(1,9),(0,10),(1,10),(0,11),(1,11),(2,11),(3,11),(4,11),(5,11),(9,11),(10,11),(0,12),(1,12),(11,12),(0,13),(1,13),(11,13),(0,14),(1,14),(11,14),(0,15),(1,15),(11,15),(0,16),(1,16),(11,16),(0,17),(1,17),(11,17)]⟩
def odd3 : OddDual.Ready := ⟨⟨#[],8192⟩,[(0,13),(1,13),(2,13),(3,13),(4,13),(5,13),(6,13),(7,13),(8,13),(9,13),(10,13),(11,13),(12,13),(13,14),(13,15),(13,16),(13,17)]⟩
def odd4 : OddDual.Ready := ⟨⟨#[],4096⟩,[(0,12),(1,12),(2,12),(3,12),(4,12),(5,12),(6,12),(7,12),(8,12),(9,12),(10,12),(11,12),(12,13),(12,14),(12,15),(12,16),(12,17)]⟩
def odd5 : OddDual.Ready := ⟨⟨#[],16⟩,[(0,4),(1,4),(2,4),(3,4),(4,5),(4,6),(4,7),(4,8),(4,9),(4,10),(4,11),(4,12),(4,13),(4,14),(4,15),(4,16),(4,17)]⟩
def odd6 : OddDual.Ready := ⟨⟨#[-1,0,0,0,1,1,-1],0⟩,[(0,1),(0,2),(1,2),(0,3),(1,3),(0,4),(1,4),(0,5),(1,5),(0,6),(1,6),(0,7),(1,7),(0,11),(1,11),(2,11),(3,11),(4,11),(5,11),(6,11),(7,11),(0,12),(1,12),(11,12),(0,13),(1,13),(11,13),(0,14),(1,14),(11,14),(0,15),(1,15),(11,15),(0,16),(1,16),(11,16),(0,17),(1,17),(11,17)]⟩
def entries : List OddDual.Ready := [odd0,odd1,odd2,odd3,odd4,odd5,odd6]
def pool := entries.toArray


set_option maxRecDepth 100000
set_option maxHeartbeats 0

theorem pre0 : OddDual.checked record.model odd0=true := by decide +kernel
theorem pre1 : OddDual.checked record.model odd1=true := by decide +kernel
theorem pre2 : OddDual.checked record.model odd2=true := by decide +kernel
theorem pre3 : OddDual.checked record.model odd3=true := by decide +kernel
theorem pre4 : OddDual.checked record.model odd4=true := by decide +kernel
theorem pre5 : OddDual.checked record.model odd5=true := by decide +kernel
theorem pre6 : OddDual.checked record.model odd6=true := by decide +kernel

set_option maxRecDepth 100000
set_option maxHeartbeats 0

theorem prepared (i : Fin pool.size) : OddDual.checked record.model pool[i]=true := by
  have all : entries.all (OddDual.checked record.model)=true := by
    simp only [entries, List.all_cons, List.all_nil, Bool.true_and, pre0, pre1, pre2, pre3, pre4, pre5, pre6]
  apply List.all_eq_true.mp all
  exact List.getElem_mem (l:=entries) i.isLt


set_option maxRecDepth 100000
set_option maxHeartbeats 0

def data0 : List (List Block × Array Nat) := rows0.zip [#[0,0,1,0,1,0,1,0,1],#[2,2,1,3,1,4,1,4,1],#[5,5,1,5,1,5,1,5,1],#[1,1,1,1,1,1,1,1,1]]
theorem reject0 : OddDual.Rejects record.model rows0 := by
  apply OddDual.of_rows (data:=data0) prepared <;> decide +kernel


set_option maxRecDepth 100000
set_option maxHeartbeats 0

def data1 : List (List Block × Array Nat) := rows1.zip [#[1,1,1,1,1,1,1,1,1],#[1,1,1,1,1,1,1,1,1],#[1,1,1,1,1,1,1,1,1],#[1,1,1,1,1,1,1,1,1]]
theorem reject1 : OddDual.Rejects record.model rows1 := by
  apply OddDual.of_rows (data:=data1) prepared <;> decide +kernel


set_option maxRecDepth 100000
set_option maxHeartbeats 0

def data2 : List (List Block × Array Nat) := rows2.zip [#[1,1,1,1,1,1,1,1,1],#[0,0,1,0,1,0,1,0,1],#[6,6,1,3,1,4,1,4,1],#[5,5,1,5,1,5,1,5,1]]
theorem reject2 : OddDual.Rejects record.model rows2 := by
  apply OddDual.of_rows (data:=data2) prepared <;> decide +kernel


set_option maxRecDepth 100000
set_option maxHeartbeats 0

def data3 : List (List Block × Array Nat) := rows3.zip [#[1,1,1,1,1,1,1,1,1],#[1,1,1,1,1,1,1,1,1],#[1,1,1,1,1,1,1,1,1],#[1,1,1,1,1,1,1,1,1]]
theorem reject3 : OddDual.Rejects record.model rows3 := by
  apply OddDual.of_rows (data:=data3) prepared <;> decide +kernel


set_option maxRecDepth 100000
set_option maxHeartbeats 0

def data4 : List (List Block × Array Nat) := rows4.zip [#[1,1,1,1,1,1,1,1,1],#[1,1,1,1,1,1,1,1,1],#[1,1,1,1,1,1,1,1,1],#[1,1,1,1,1,1,1,1,1]]
theorem reject4 : OddDual.Rejects record.model rows4 := by
  apply OddDual.of_rows (data:=data4) prepared <;> decide +kernel


set_option maxRecDepth 100000
set_option maxHeartbeats 0

def data5 : List (List Block × Array Nat) := rows5.zip [#[1,1,1,1,1,1,1,1,1],#[1,1,1,1,1,1,1,1,1],#[1,1,1,1,1,1,1,1,1],#[1,1,1,1,1,1,1,1,1]]
theorem reject5 : OddDual.Rejects record.model rows5 := by
  apply OddDual.of_rows (data:=data5) prepared <;> decide +kernel


set_option maxRecDepth 100000
set_option maxHeartbeats 0

theorem excluded {r : Record} (hr : r ∈ records) {m b}
    (hm : lookup 2 r.profile r.layout=some m) (hb : b∈bansFor m) : ¬Candidate m b := by
  obtain rfl : r=record := List.mem_singleton.mp hr
  obtain rfl := Option.some.inj (model_eq.symm.trans hm)
  apply OddDual.of_census covered _ hb
  unfold census
  repeat' apply OddDual.join
  · exact reject0
  · exact reject1
  · exact reject2
  · exact reject3
  · exact reject4
  · exact reject5
  · intro _ h; exact (List.not_mem_nil h).elim

end PolygonDissection.ExteriorPortWords.Search.Run2P1L52
#print axioms PolygonDissection.ExteriorPortWords.Search.Run2P1L52.excluded
