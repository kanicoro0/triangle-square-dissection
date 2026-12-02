import PolygonDissection.ExteriorReplayParts.Run2P0L159.Data
import PolygonDissection.ExteriorOddCensus

namespace PolygonDissection.ExteriorPortWords.Search.Run2P0L159
set_option maxRecDepth 100000
set_option maxHeartbeats 0

open WeightMasks
set_option maxRecDepth 100000
set_option maxHeartbeats 0

def table : Array (Array (Nat × Nat)) := #[#[(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0)],#[(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0)],#[(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0)],#[(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0)],#[(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0)],#[(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0)],#[(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0)],#[(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0)],#[(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0)],#[(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0)],#[(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0)],#[(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0)],#[(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0)],#[(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0)],#[(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0)],#[(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0)]]
def rows0 : List (List Block) := [[⟨16416,2,24624⟩,⟨5128,1,3852⟩,⟨642,1,2499⟩,⟨10581,1,26367⟩],[⟨5152,1,3888⟩,⟨16392,2,24588⟩,⟨642,1,2499⟩,⟨10581,1,26367⟩],[⟨16416,2,24624⟩,⟨4616,1,3468⟩,⟨1154,1,2883⟩,⟨10581,1,26367⟩],[⟨4640,1,3504⟩,⟨16392,2,24588⟩,⟨1154,1,2883⟩,⟨10581,1,26367⟩]]
def rows1 : List (List Block) := [[⟨16416,2,24624⟩,⟨1160,1,2892⟩,⟨4610,1,3459⟩,⟨10581,1,26367⟩],[⟨1184,1,2928⟩,⟨16392,2,24588⟩,⟨4610,1,3459⟩,⟨10581,1,26367⟩],[⟨16416,2,24624⟩,⟨648,1,2508⟩,⟨5122,1,3843⟩,⟨10581,1,26367⟩],[⟨672,1,2544⟩,⟨16392,2,24588⟩,⟨5122,1,3843⟩,⟨10581,1,26367⟩]]
def rows2 : List (List Block) := [[⟨5152,1,3888⟩,⟨648,1,2508⟩,⟨16386,2,24579⟩,⟨10581,1,26367⟩],[⟨4640,1,3504⟩,⟨1160,1,2892⟩,⟨16386,2,24579⟩,⟨10581,1,26367⟩],[⟨1184,1,2928⟩,⟨4616,1,3468⟩,⟨16386,2,24579⟩,⟨10581,1,26367⟩],[⟨672,1,2544⟩,⟨5128,1,3852⟩,⟨16386,2,24579⟩,⟨10581,1,26367⟩]]
def rows3 : List (List Block) := [[⟨8224,2,12336⟩,⟨5128,1,3852⟩,⟨642,1,2499⟩,⟨18773,1,14079⟩],[⟨5152,1,3888⟩,⟨8200,2,12300⟩,⟨642,1,2499⟩,⟨18773,1,14079⟩],[⟨8224,2,12336⟩,⟨4616,1,3468⟩,⟨1154,1,2883⟩,⟨18773,1,14079⟩],[⟨4640,1,3504⟩,⟨8200,2,12300⟩,⟨1154,1,2883⟩,⟨18773,1,14079⟩]]
def rows4 : List (List Block) := [[⟨8224,2,12336⟩,⟨1160,1,2892⟩,⟨4610,1,3459⟩,⟨18773,1,14079⟩],[⟨1184,1,2928⟩,⟨8200,2,12300⟩,⟨4610,1,3459⟩,⟨18773,1,14079⟩],[⟨8224,2,12336⟩,⟨648,1,2508⟩,⟨5122,1,3843⟩,⟨18773,1,14079⟩],[⟨672,1,2544⟩,⟨8200,2,12300⟩,⟨5122,1,3843⟩,⟨18773,1,14079⟩]]
def rows5 : List (List Block) := [[⟨5152,1,3888⟩,⟨648,1,2508⟩,⟨8194,2,12291⟩,⟨18773,1,14079⟩],[⟨4640,1,3504⟩,⟨1160,1,2892⟩,⟨8194,2,12291⟩,⟨18773,1,14079⟩],[⟨1184,1,2928⟩,⟨4616,1,3468⟩,⟨8194,2,12291⟩,⟨18773,1,14079⟩],[⟨672,1,2544⟩,⟨5128,1,3852⟩,⟨8194,2,12291⟩,⟨18773,1,14079⟩]]
def rows6 : List (List Block) := [[⟨5152,1,3888⟩,⟨2056,2,50700⟩,⟨642,1,2499⟩,⟨24917,1,49407⟩],[⟨2080,2,50736⟩,⟨5128,1,3852⟩,⟨642,1,2499⟩,⟨24917,1,49407⟩],[⟨5152,1,3888⟩,⟨648,1,2508⟩,⟨2050,2,50691⟩,⟨24917,1,49407⟩],[⟨672,1,2544⟩,⟨5128,1,3852⟩,⟨2050,2,50691⟩,⟨24917,1,49407⟩]]
def rows7 : List (List Block) := [[⟨2080,2,50736⟩,⟨648,1,2508⟩,⟨5122,1,3843⟩,⟨24917,1,49407⟩],[⟨672,1,2544⟩,⟨2056,2,50700⟩,⟨5122,1,3843⟩,⟨24917,1,49407⟩],[⟨5152,1,3888⟩,⟨648,1,2508⟩,⟨258,2,37059⟩,⟨26709,1,38463⟩],[⟨672,1,2544⟩,⟨5128,1,3852⟩,⟨258,2,37059⟩,⟨26709,1,38463⟩]]
def rows8 : List (List Block) := [[⟨5152,1,3888⟩,⟨264,2,37068⟩,⟨642,1,2499⟩,⟨26709,1,38463⟩],[⟨288,2,37104⟩,⟨5128,1,3852⟩,⟨642,1,2499⟩,⟨26709,1,38463⟩],[⟨672,1,2544⟩,⟨264,2,37068⟩,⟨5122,1,3843⟩,⟨26709,1,38463⟩],[⟨288,2,37104⟩,⟨648,1,2508⟩,⟨5122,1,3843⟩,⟨26709,1,38463⟩]]
def census : List (List Block) := rows0 ++ rows1 ++ rows2 ++ rows3 ++ rows4 ++ rows5 ++ rows6 ++ rows7 ++ rows8 ++ []


open WeightMasks
set_option maxRecDepth 100000
set_option maxHeartbeats 0

theorem covered : coversCheck record.model census=true := by decide +kernel


set_option maxRecDepth 100000
set_option maxHeartbeats 0

def odd0 : OddDual.Ready := ⟨⟨#[-1,-1,0,1,1,1,-1],0⟩,[(0,1),(0,2),(1,2),(0,3),(1,3),(2,3),(0,4),(1,4),(2,4),(3,4),(0,5),(1,5),(2,5),(3,5),(0,11),(1,11),(2,11),(3,11),(4,11),(5,11),(0,12),(1,12),(2,12),(3,12),(11,12),(0,13),(1,13),(2,13),(3,13),(11,13),(0,14),(1,14),(2,14),(3,14),(11,14),(0,15),(1,15),(2,15),(3,15),(11,15)]⟩
def odd1 : OddDual.Ready := ⟨⟨#[],1⟩,[(0,1),(0,2),(0,3),(0,4),(0,5),(0,6),(0,7),(0,8),(0,9),(0,10),(0,11),(0,12),(0,13),(0,14),(0,15)]⟩
def odd2 : OddDual.Ready := ⟨⟨#[-1,0,-1,1,1,1,-1],0⟩,[(0,1),(0,2),(1,2),(0,3),(1,3),(0,4),(1,4),(2,4),(3,4),(0,5),(1,5),(2,5),(3,5),(4,5),(0,11),(1,11),(2,11),(3,11),(4,11),(5,11),(0,12),(1,12),(4,12),(5,12),(11,12),(0,13),(1,13),(4,13),(5,13),(11,13),(0,14),(1,14),(4,14),(5,14),(11,14),(0,15),(1,15),(4,15),(5,15),(11,15)]⟩
def odd3 : OddDual.Ready := ⟨⟨#[],256⟩,[(0,8),(1,8),(2,8),(3,8),(4,8),(5,8),(6,8),(7,8),(8,9),(8,10),(8,11),(8,12),(8,13),(8,14),(8,15)]⟩
def odd4 : OddDual.Ready := ⟨⟨#[0,-1,-1,1,1,1,-1],0⟩,[(0,2),(1,2),(0,3),(1,3),(2,3),(0,4),(1,4),(2,4),(3,4),(0,5),(1,5),(2,5),(3,5),(4,5),(0,11),(1,11),(2,11),(3,11),(4,11),(5,11),(2,12),(3,12),(4,12),(5,12),(11,12),(2,13),(3,13),(4,13),(5,13),(11,13),(2,14),(3,14),(4,14),(5,14),(11,14),(2,15),(3,15),(4,15),(5,15),(11,15)]⟩
def odd5 : OddDual.Ready := ⟨⟨#[],4⟩,[(0,2),(1,2),(2,3),(2,4),(2,5),(2,6),(2,7),(2,8),(2,9),(2,10),(2,11),(2,12),(2,13),(2,14),(2,15)]⟩
def odd6 : OddDual.Ready := ⟨⟨#[],16⟩,[(0,4),(1,4),(2,4),(3,4),(4,5),(4,6),(4,7),(4,8),(4,9),(4,10),(4,11),(4,12),(4,13),(4,14),(4,15)]⟩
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

def data0 : List (List Block × Array Nat) := rows0.zip [#[0,0,1,0,1],#[2,2,1,2,1],#[0,3,1,0,1],#[2,3,1,2,1]]
theorem reject0 : OddDual.Rejects record.model rows0 := by
  apply OddDual.of_rows (data:=data0) prepared <;> decide +kernel


set_option maxRecDepth 100000
set_option maxHeartbeats 0

def data1 : List (List Block × Array Nat) := rows1.zip [#[0,3,1,0,1],#[2,3,1,2,1],#[0,0,1,0,1],#[2,2,1,2,1]]
theorem reject1 : OddDual.Rejects record.model rows1 := by
  apply OddDual.of_rows (data:=data1) prepared <;> decide +kernel


set_option maxRecDepth 100000
set_option maxHeartbeats 0

def data2 : List (List Block × Array Nat) := rows2.zip [#[4,4,5,4,5],#[4,3,5,4,5],#[4,3,5,4,5],#[4,4,5,4,5]]
theorem reject2 : OddDual.Rejects record.model rows2 := by
  apply OddDual.of_rows (data:=data2) prepared <;> decide +kernel


set_option maxRecDepth 100000
set_option maxHeartbeats 0

def data3 : List (List Block × Array Nat) := rows3.zip [#[0,0,1,0,1],#[2,2,1,2,1],#[0,3,1,0,1],#[2,3,1,2,1]]
theorem reject3 : OddDual.Rejects record.model rows3 := by
  apply OddDual.of_rows (data:=data3) prepared <;> decide +kernel


set_option maxRecDepth 100000
set_option maxHeartbeats 0

def data4 : List (List Block × Array Nat) := rows4.zip [#[0,3,1,0,1],#[2,3,1,2,1],#[0,0,1,0,1],#[2,2,1,2,1]]
theorem reject4 : OddDual.Rejects record.model rows4 := by
  apply OddDual.of_rows (data:=data4) prepared <;> decide +kernel


set_option maxRecDepth 100000
set_option maxHeartbeats 0

def data5 : List (List Block × Array Nat) := rows5.zip [#[4,4,5,4,5],#[4,3,5,4,5],#[4,3,5,4,5],#[4,4,5,4,5]]
theorem reject5 : OddDual.Rejects record.model rows5 := by
  apply OddDual.of_rows (data:=data5) prepared <;> decide +kernel


set_option maxRecDepth 100000
set_option maxHeartbeats 0

def data6 : List (List Block × Array Nat) := rows6.zip [#[6,6,1,6,1],#[5,5,1,5,1],#[6,6,5,6,5],#[5,5,5,5,5]]
theorem reject6 : OddDual.Rejects record.model rows6 := by
  apply OddDual.of_rows (data:=data6) prepared <;> decide +kernel


set_option maxRecDepth 100000
set_option maxHeartbeats 0

def data7 : List (List Block × Array Nat) := rows7.zip [#[1,1,1,1,1],#[1,1,1,1,1],#[5,5,5,5,5],#[6,6,5,6,5]]
theorem reject7 : OddDual.Rejects record.model rows7 := by
  apply OddDual.of_rows (data:=data7) prepared <;> decide +kernel


set_option maxRecDepth 100000
set_option maxHeartbeats 0

def data8 : List (List Block × Array Nat) := rows8.zip [#[1,1,1,1,1],#[1,1,1,1,1],#[6,6,1,6,1],#[5,5,1,5,1]]
theorem reject8 : OddDual.Rejects record.model rows8 := by
  apply OddDual.of_rows (data:=data8) prepared <;> decide +kernel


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
  · exact reject6
  · exact reject7
  · exact reject8
  · intro _ h; exact (List.not_mem_nil h).elim

end PolygonDissection.ExteriorPortWords.Search.Run2P0L159
#print axioms PolygonDissection.ExteriorPortWords.Search.Run2P0L159.excluded
