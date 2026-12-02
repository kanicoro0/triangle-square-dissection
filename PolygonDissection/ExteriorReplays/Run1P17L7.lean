import PolygonDissection.ExteriorReplayParts.Run1P17L7.Data
import PolygonDissection.ExteriorOddCensus

namespace PolygonDissection.ExteriorPortWords.Search.Run1P17L7
set_option maxRecDepth 100000
set_option maxHeartbeats 0

open WeightMasks
set_option maxRecDepth 100000
set_option maxHeartbeats 0

def table : Array (Array (Nat × Nat)) := #[#[(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0)],#[(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0)],#[(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0)],#[(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0)],#[(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0)],#[(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0)],#[(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0)],#[(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0)],#[(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0)],#[(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0)],#[(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0)],#[(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0)],#[(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0)],#[(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0)],#[(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0)],#[(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0)]]
def rows0 : List (List Block) := [[⟨4160,2,52224⟩,⟨2592,1,26544⟩,⟨8586,1,43151⟩,⟨1045,1,831⟩],[⟨2624,1,51072⟩,⟨4128,2,27696⟩,⟨8586,1,43151⟩,⟨1045,1,831⟩],[⟨4160,2,52224⟩,⟨2568,1,42892⟩,⟨8610,1,26803⟩,⟨1045,1,831⟩],[⟨2624,1,51072⟩,⟨4104,2,44044⟩,⟨8610,1,26803⟩,⟨1045,1,831⟩]]
def rows1 : List (List Block) := [[⟨4128,2,27696⟩,⟨2568,1,42892⟩,⟨8642,1,51331⟩,⟨1045,1,831⟩],[⟨2592,1,26544⟩,⟨4104,2,44044⟩,⟨8642,1,51331⟩,⟨1045,1,831⟩],[⟨2624,1,51072⟩,⟨288,2,24816⟩,⟨12426,1,42063⟩,⟨1045,1,831⟩],[⟨320,2,49344⟩,⟨2592,1,26544⟩,⟨12426,1,42063⟩,⟨1045,1,831⟩]]
def rows2 : List (List Block) := [[⟨2624,1,51072⟩,⟨264,2,41164⟩,⟨12450,1,25715⟩,⟨1045,1,831⟩],[⟨320,2,49344⟩,⟨2568,1,42892⟩,⟨12450,1,25715⟩,⟨1045,1,831⟩],[⟨2592,1,26544⟩,⟨264,2,41164⟩,⟨12482,1,50243⟩,⟨1045,1,831⟩],[⟨288,2,24816⟩,⟨2568,1,42892⟩,⟨12482,1,50243⟩,⟨1045,1,831⟩]]
def rows3 : List (List Block) := [[⟨8768,1,55680⟩,⟨4128,2,27696⟩,⟨2184,1,46668⟩,⟨1303,1,1020⟩],[⟨4160,2,52224⟩,⟨8736,1,31152⟩,⟨2184,1,46668⟩,⟨1303,1,1020⟩],[⟨8768,1,55680⟩,⟨2208,1,30320⟩,⟨4104,2,44044⟩,⟨1303,1,1020⟩],[⟨2240,1,54848⟩,⟨8736,1,31152⟩,⟨4104,2,44044⟩,⟨1303,1,1020⟩]]
def rows4 : List (List Block) := [[⟨4160,2,52224⟩,⟨2208,1,30320⟩,⟨8712,1,47500⟩,⟨1303,1,1020⟩],[⟨2240,1,54848⟩,⟨4128,2,27696⟩,⟨8712,1,47500⟩,⟨1303,1,1020⟩],[⟨10304,1,56832⟩,⟨672,1,29168⟩,⟨4098,2,3075⟩,⟨1309,1,41971⟩],[⟨704,1,53696⟩,⟨10272,1,32304⟩,⟨4098,2,3075⟩,⟨1309,1,41971⟩]]
def rows5 : List (List Block) := [[⟨10304,1,56832⟩,⟨648,1,45516⟩,⟨4098,2,3075⟩,⟨1333,1,25551⟩],[⟨704,1,53696⟩,⟨10248,1,48652⟩,⟨4098,2,3075⟩,⟨1333,1,25551⟩],[⟨10272,1,32304⟩,⟨648,1,45516⟩,⟨4098,2,3075⟩,⟨1365,1,50175⟩],[⟨672,1,29168⟩,⟨10248,1,48652⟩,⟨4098,2,3075⟩,⟨1365,1,50175⟩]]
def rows6 : List (List Block) := [[⟨8768,1,55680⟩,⟨2208,1,30320⟩,⟨264,2,41164⟩,⟨5143,1,3900⟩],[⟨2240,1,54848⟩,⟨8736,1,31152⟩,⟨264,2,41164⟩,⟨5143,1,3900⟩],[⟨8768,1,55680⟩,⟨288,2,24816⟩,⟨2184,1,46668⟩,⟨5143,1,3900⟩],[⟨320,2,49344⟩,⟨8736,1,31152⟩,⟨2184,1,46668⟩,⟨5143,1,3900⟩]]
def rows7 : List (List Block) := [[⟨2240,1,54848⟩,⟨288,2,24816⟩,⟨8712,1,47500⟩,⟨5143,1,3900⟩],[⟨320,2,49344⟩,⟨2208,1,30320⟩,⟨8712,1,47500⟩,⟨5143,1,3900⟩],[⟨10304,1,56832⟩,⟨672,1,29168⟩,⟨258,2,195⟩,⟨5149,1,44851⟩],[⟨704,1,53696⟩,⟨10272,1,32304⟩,⟨258,2,195⟩,⟨5149,1,44851⟩]]
def rows8 : List (List Block) := [[⟨10304,1,56832⟩,⟨648,1,45516⟩,⟨258,2,195⟩,⟨5173,1,28431⟩],[⟨704,1,53696⟩,⟨10248,1,48652⟩,⟨258,2,195⟩,⟨5173,1,28431⟩],[⟨10272,1,32304⟩,⟨648,1,45516⟩,⟨258,2,195⟩,⟨5205,1,53055⟩],[⟨672,1,29168⟩,⟨10248,1,48652⟩,⟨258,2,195⟩,⟨5205,1,53055⟩]]
def census : List (List Block) := rows0 ++ rows1 ++ rows2 ++ rows3 ++ rows4 ++ rows5 ++ rows6 ++ rows7 ++ rows8 ++ []


open WeightMasks
set_option maxRecDepth 100000
set_option maxHeartbeats 0

theorem covered : coversCheck record.model census=true := by decide +kernel


set_option maxRecDepth 100000
set_option maxHeartbeats 0

def odd0 : OddDual.Ready := ⟨⟨#[-1,1,-1,1,1,0,-1],0⟩,[(0,1),(0,4),(1,4),(0,5),(1,5),(4,5),(0,10),(1,10),(4,10),(5,10),(0,11),(1,11),(4,11),(5,11),(0,12),(1,12),(4,12),(5,12),(10,12),(11,12),(0,13),(1,13),(4,13),(5,13),(12,13),(0,14),(1,14),(4,14),(5,14),(12,14),(0,15),(1,15),(4,15),(5,15),(12,15)]⟩
def odd1 : OddDual.Ready := ⟨⟨#[],2⟩,[(0,1),(1,2),(1,3),(1,4),(1,5),(1,6),(1,7),(1,8),(1,9),(1,10),(1,11),(1,12),(1,13),(1,14),(1,15)]⟩
def odd2 : OddDual.Ready := ⟨⟨#[],16⟩,[(0,4),(1,4),(2,4),(3,4),(4,5),(4,6),(4,7),(4,8),(4,9),(4,10),(4,11),(4,12),(4,13),(4,14),(4,15)]⟩
def odd3 : OddDual.Ready := ⟨⟨#[],128⟩,[(0,7),(1,7),(2,7),(3,7),(4,7),(5,7),(6,7),(7,8),(7,9),(7,10),(7,11),(7,12),(7,13),(7,14),(7,15)]⟩
def odd4 : OddDual.Ready := ⟨⟨#[],256⟩,[(0,8),(1,8),(2,8),(3,8),(4,8),(5,8),(6,8),(7,8),(8,9),(8,10),(8,11),(8,12),(8,13),(8,14),(8,15)]⟩
def odd5 : OddDual.Ready := ⟨⟨#[1,-1,-1,1,1,0,-1],0⟩,[(2,3),(2,4),(3,4),(2,5),(3,5),(4,5),(2,10),(3,10),(4,10),(5,10),(2,11),(3,11),(4,11),(5,11),(2,12),(3,12),(4,12),(5,12),(10,12),(11,12),(2,13),(3,13),(4,13),(5,13),(12,13),(2,14),(3,14),(4,14),(5,14),(12,14),(2,15),(3,15),(4,15),(5,15),(12,15)]⟩
def odd6 : OddDual.Ready := ⟨⟨#[],1⟩,[(0,1),(0,2),(0,3),(0,4),(0,5),(0,6),(0,7),(0,8),(0,9),(0,10),(0,11),(0,12),(0,13),(0,14),(0,15)]⟩
def odd7 : OddDual.Ready := ⟨⟨#[],4⟩,[(0,2),(1,2),(2,3),(2,4),(2,5),(2,6),(2,7),(2,8),(2,9),(2,10),(2,11),(2,12),(2,13),(2,14),(2,15)]⟩
def odd8 : OddDual.Ready := ⟨⟨#[],64⟩,[(0,6),(1,6),(2,6),(3,6),(4,6),(5,6),(6,7),(6,8),(6,9),(6,10),(6,11),(6,12),(6,13),(6,14),(6,15)]⟩
def odd9 : OddDual.Ready := ⟨⟨#[1,-1,-1,0,1,1,-1],0⟩,[(2,3),(2,4),(3,4),(2,5),(3,5),(4,5),(2,6),(3,6),(4,6),(5,6),(2,7),(3,7),(4,7),(5,7),(2,12),(3,12),(4,12),(5,12),(6,12),(7,12),(2,13),(3,13),(4,13),(5,13),(12,13),(2,14),(3,14),(4,14),(5,14),(12,14),(2,15),(3,15),(4,15),(5,15),(12,15)]⟩
def odd10 : OddDual.Ready := ⟨⟨#[0,-1,-1,1,1,0,1],0⟩,[(0,2),(1,2),(0,3),(1,3),(2,3),(0,4),(1,4),(2,4),(3,4),(0,5),(1,5),(2,5),(3,5),(4,5),(2,10),(3,10),(4,10),(5,10),(2,11),(3,11),(4,11),(5,11),(2,13),(3,13),(4,13),(5,13),(2,14),(3,14),(4,14),(5,14),(2,15),(3,15),(4,15),(5,15)]⟩
def odd11 : OddDual.Ready := ⟨⟨#[],1024⟩,[(0,10),(1,10),(2,10),(3,10),(4,10),(5,10),(6,10),(7,10),(8,10),(9,10),(10,11),(10,12),(10,13),(10,14),(10,15)]⟩
def odd12 : OddDual.Ready := ⟨⟨#[],512⟩,[(0,9),(1,9),(2,9),(3,9),(4,9),(5,9),(6,9),(7,9),(8,9),(9,10),(9,11),(9,12),(9,13),(9,14),(9,15)]⟩
def odd13 : OddDual.Ready := ⟨⟨#[],4096⟩,[(0,12),(1,12),(2,12),(3,12),(4,12),(5,12),(6,12),(7,12),(8,12),(9,12),(10,12),(11,12),(12,13),(12,14),(12,15)]⟩
def odd14 : OddDual.Ready := ⟨⟨#[0,-1,-1,0,1,1,1],0⟩,[(0,2),(1,2),(0,3),(1,3),(2,3),(0,4),(1,4),(2,4),(3,4),(0,5),(1,5),(2,5),(3,5),(4,5),(2,6),(3,6),(4,6),(5,6),(2,7),(3,7),(4,7),(5,7),(2,13),(3,13),(4,13),(5,13),(2,14),(3,14),(4,14),(5,14),(2,15),(3,15),(4,15),(5,15)]⟩
def entries : List OddDual.Ready := [odd0,odd1,odd2,odd3,odd4,odd5,odd6,odd7,odd8,odd9,odd10,odd11,odd12,odd13,odd14]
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
theorem pre7 : OddDual.checked record.model odd7=true := by decide +kernel

set_option maxRecDepth 100000
set_option maxHeartbeats 0

theorem pre8 : OddDual.checked record.model odd8=true := by decide +kernel
theorem pre9 : OddDual.checked record.model odd9=true := by decide +kernel
theorem pre10 : OddDual.checked record.model odd10=true := by decide +kernel
theorem pre11 : OddDual.checked record.model odd11=true := by decide +kernel
theorem pre12 : OddDual.checked record.model odd12=true := by decide +kernel
theorem pre13 : OddDual.checked record.model odd13=true := by decide +kernel
theorem pre14 : OddDual.checked record.model odd14=true := by decide +kernel

set_option maxRecDepth 100000
set_option maxHeartbeats 0

theorem prepared (i : Fin pool.size) : OddDual.checked record.model pool[i]=true := by
  have all : entries.all (OddDual.checked record.model)=true := by
    simp only [entries, List.all_cons, List.all_nil, Bool.true_and, pre0, pre1, pre2, pre3, pre4, pre5, pre6, pre7, pre8, pre9, pre10, pre11, pre12, pre13, pre14]
  apply List.all_eq_true.mp all
  exact List.getElem_mem (l:=entries) i.isLt


set_option maxRecDepth 100000
set_option maxHeartbeats 0

def data0 : List (List Block × Array Nat) := rows0.zip [#[0,1,2,3,2],#[2,1,4,3,3],#[5,6,7,3,7],#[7,6,4,3,3]]
theorem reject0 : OddDual.Rejects record.model rows0 := by
  apply OddDual.of_rows (data:=data0) prepared <;> decide +kernel


set_option maxRecDepth 100000
set_option maxHeartbeats 0

def data1 : List (List Block × Array Nat) := rows1.zip [#[6,6,6,6,6],#[6,6,6,6,6],#[2,1,4,8,8],#[9,1,2,8,2]]
theorem reject1 : OddDual.Rejects record.model rows1 := by
  apply OddDual.of_rows (data:=data1) prepared <;> decide +kernel


set_option maxRecDepth 100000
set_option maxHeartbeats 0

def data2 : List (List Block × Array Nat) := rows2.zip [#[7,6,4,8,8],#[9,6,7,8,7],#[6,6,6,6,6],#[6,6,6,6,6]]
theorem reject2 : OddDual.Rejects record.model rows2 := by
  apply OddDual.of_rows (data:=data2) prepared <;> decide +kernel


set_option maxRecDepth 100000
set_option maxHeartbeats 0

def data3 : List (List Block × Array Nat) := rows3.zip [#[2,6,7,3,7],#[10,6,7,11,7],#[7,6,2,3,2],#[7,6,2,11,2]]
theorem reject3 : OddDual.Rejects record.model rows3 := by
  apply OddDual.of_rows (data:=data3) prepared <;> decide +kernel


set_option maxRecDepth 100000
set_option maxHeartbeats 0

def data4 : List (List Block × Array Nat) := rows4.zip [#[10,6,7,11,7],#[2,6,7,11,7],#[6,7,2,12,2],#[6,7,2,3,2]]
theorem reject4 : OddDual.Rejects record.model rows4 := by
  apply OddDual.of_rows (data:=data4) prepared <;> decide +kernel


set_option maxRecDepth 100000
set_option maxHeartbeats 0

def data5 : List (List Block × Array Nat) := rows5.zip [#[6,2,7,12,7],#[6,2,7,3,7],#[6,10,7,13,7],#[6,10,7,13,7]]
theorem reject5 : OddDual.Rejects record.model rows5 := by
  apply OddDual.of_rows (data:=data5) prepared <;> decide +kernel


set_option maxRecDepth 100000
set_option maxHeartbeats 0

def data6 : List (List Block × Array Nat) := rows6.zip [#[7,6,2,8,2],#[7,6,2,8,2],#[2,6,7,8,7],#[14,6,7,8,7]]
theorem reject6 : OddDual.Rejects record.model rows6 := by
  apply OddDual.of_rows (data:=data6) prepared <;> decide +kernel


set_option maxRecDepth 100000
set_option maxHeartbeats 0

def data7 : List (List Block × Array Nat) := rows7.zip [#[2,6,7,8,7],#[14,6,7,8,7],#[6,7,2,11,2],#[6,7,2,4,2]]
theorem reject7 : OddDual.Rejects record.model rows7 := by
  apply OddDual.of_rows (data:=data7) prepared <;> decide +kernel


set_option maxRecDepth 100000
set_option maxHeartbeats 0

def data8 : List (List Block × Array Nat) := rows8.zip [#[6,2,7,11,7],#[6,2,7,4,7],#[6,14,7,13,7],#[6,14,7,13,7]]
theorem reject8 : OddDual.Rejects record.model rows8 := by
  apply OddDual.of_rows (data:=data8) prepared <;> decide +kernel


set_option maxRecDepth 100000
set_option maxHeartbeats 0

theorem excluded {r : Record} (hr : r ∈ records) {m b}
    (hm : lookup 1 r.profile r.layout=some m) (hb : b∈bansFor m) : ¬Candidate m b := by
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

end PolygonDissection.ExteriorPortWords.Search.Run1P17L7
#print axioms PolygonDissection.ExteriorPortWords.Search.Run1P17L7.excluded
