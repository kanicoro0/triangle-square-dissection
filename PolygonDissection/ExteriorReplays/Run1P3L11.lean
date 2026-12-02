import PolygonDissection.ExteriorReplayParts.Run1P3L11.Data
import PolygonDissection.ExteriorOddCensus

namespace PolygonDissection.ExteriorPortWords.Search.Run1P3L11
set_option maxRecDepth 100000
set_option maxHeartbeats 0

open WeightMasks
set_option maxRecDepth 100000
set_option maxHeartbeats 0

def table : Array (Array (Nat × Nat)) := #[#[(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0)],#[(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0)],#[(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0)],#[(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0)],#[(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0)],#[(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0)],#[(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0)],#[(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0)],#[(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0)],#[(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0)],#[(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0)],#[(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0)],#[(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0)],#[(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0)],#[(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0)],#[(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0)]]
def rows0 : List (List Block) := [[⟨32768,2,24576⟩,⟨10272,1,7728⟩,⟨1160,1,4940⟩,⟨21335,1,28028⟩],[⟨32768,2,24576⟩,⟨9248,1,6960⟩,⟨2184,1,5708⟩,⟨21335,1,28028⟩],[⟨32768,2,24576⟩,⟨2208,1,5744⟩,⟨9224,1,6924⟩,⟨21335,1,28028⟩],[⟨32768,2,24576⟩,⟨1184,1,4976⟩,⟨10248,1,7692⟩,⟨21335,1,28028⟩]]
def rows1 : List (List Block) := [[⟨32768,2,24576⟩,⟨10272,1,7728⟩,⟨1154,1,4931⟩,⟨21341,1,28019⟩],[⟨32768,2,24576⟩,⟨9248,1,6960⟩,⟨2178,1,5699⟩,⟨21341,1,28019⟩],[⟨32768,2,24576⟩,⟨2208,1,5744⟩,⟨9218,1,6915⟩,⟨21341,1,28019⟩],[⟨32768,2,24576⟩,⟨1184,1,4976⟩,⟨10242,1,7683⟩,⟨21341,1,28019⟩]]
def rows2 : List (List Block) := [[⟨32768,2,24576⟩,⟨10248,1,7692⟩,⟨1154,1,4931⟩,⟨21365,1,27983⟩],[⟨32768,2,24576⟩,⟨9224,1,6924⟩,⟨2178,1,5699⟩,⟨21365,1,27983⟩],[⟨32768,2,24576⟩,⟨2184,1,5708⟩,⟨9218,1,6915⟩,⟨21365,1,27983⟩],[⟨32768,2,24576⟩,⟨1160,1,4940⟩,⟨10242,1,7683⟩,⟨21365,1,27983⟩]]
def rows3 : List (List Block) := [[⟨16416,2,49200⟩,⟨10248,1,7692⟩,⟨1154,1,4931⟩,⟨37717,1,52607⟩],[⟨10272,1,7728⟩,⟨16392,2,49164⟩,⟨1154,1,4931⟩,⟨37717,1,52607⟩],[⟨16416,2,49200⟩,⟨9224,1,6924⟩,⟨2178,1,5699⟩,⟨37717,1,52607⟩],[⟨9248,1,6960⟩,⟨16392,2,49164⟩,⟨2178,1,5699⟩,⟨37717,1,52607⟩]]
def rows4 : List (List Block) := [[⟨16416,2,49200⟩,⟨2184,1,5708⟩,⟨9218,1,6915⟩,⟨37717,1,52607⟩],[⟨2208,1,5744⟩,⟨16392,2,49164⟩,⟨9218,1,6915⟩,⟨37717,1,52607⟩],[⟨16416,2,49200⟩,⟨1160,1,4940⟩,⟨10242,1,7683⟩,⟨37717,1,52607⟩],[⟨1184,1,4976⟩,⟨16392,2,49164⟩,⟨10242,1,7683⟩,⟨37717,1,52607⟩]]
def rows5 : List (List Block) := [[⟨10272,1,7728⟩,⟨1160,1,4940⟩,⟨16386,2,49155⟩,⟨37717,1,52607⟩],[⟨9248,1,6960⟩,⟨2184,1,5708⟩,⟨16386,2,49155⟩,⟨37717,1,52607⟩],[⟨2208,1,5744⟩,⟨9224,1,6924⟩,⟨16386,2,49155⟩,⟨37717,1,52607⟩],[⟨1184,1,4976⟩,⟨10248,1,7692⟩,⟨16386,2,49155⟩,⟨37717,1,52607⟩]]
def rows6 : List (List Block) := [[⟨10272,1,7728⟩,⟨4104,2,44044⟩,⟨1154,1,4931⟩,⟨50005,1,41343⟩],[⟨4128,2,44080⟩,⟨10248,1,7692⟩,⟨1154,1,4931⟩,⟨50005,1,41343⟩],[⟨10272,1,7728⟩,⟨1160,1,4940⟩,⟨4098,2,44035⟩,⟨50005,1,41343⟩],[⟨1184,1,4976⟩,⟨10248,1,7692⟩,⟨4098,2,44035⟩,⟨50005,1,41343⟩]]
def rows7 : List (List Block) := [[⟨4128,2,44080⟩,⟨1160,1,4940⟩,⟨10242,1,7683⟩,⟨50005,1,41343⟩],[⟨1184,1,4976⟩,⟨4104,2,44044⟩,⟨10242,1,7683⟩,⟨50005,1,41343⟩]]
def census : List (List Block) := rows0 ++ rows1 ++ rows2 ++ rows3 ++ rows4 ++ rows5 ++ rows6 ++ rows7 ++ []


open WeightMasks
set_option maxRecDepth 100000
set_option maxHeartbeats 0

theorem covered : coversCheck record.model census=true := by decide +kernel


set_option maxRecDepth 100000
set_option maxHeartbeats 0

def odd0 : OddDual.Ready := ⟨⟨#[0,-1,-1,1,1,1,-1],0⟩,[(0,2),(1,2),(0,3),(1,3),(2,3),(0,4),(1,4),(2,4),(3,4),(0,5),(1,5),(2,5),(3,5),(4,5),(0,12),(1,12),(2,12),(3,12),(4,12),(5,12),(2,13),(3,13),(4,13),(5,13),(12,13),(2,14),(3,14),(4,14),(5,14),(12,14),(2,15),(3,15),(4,15),(5,15),(12,15)]⟩
def odd1 : OddDual.Ready := ⟨⟨#[],4⟩,[(0,2),(1,2),(2,3),(2,4),(2,5),(2,6),(2,7),(2,8),(2,9),(2,10),(2,11),(2,12),(2,13),(2,14),(2,15)]⟩
def odd2 : OddDual.Ready := ⟨⟨#[],32768⟩,[(0,15),(1,15),(2,15),(3,15),(4,15),(5,15),(6,15),(7,15),(8,15),(9,15),(10,15),(11,15),(12,15),(13,15),(14,15)]⟩
def odd3 : OddDual.Ready := ⟨⟨#[],512⟩,[(0,9),(1,9),(2,9),(3,9),(4,9),(5,9),(6,9),(7,9),(8,9),(9,10),(9,11),(9,12),(9,13),(9,14),(9,15)]⟩
def odd4 : OddDual.Ready := ⟨⟨#[-1,0,-1,1,1,1,-1],0⟩,[(0,1),(0,2),(1,2),(0,3),(1,3),(0,4),(1,4),(2,4),(3,4),(0,5),(1,5),(2,5),(3,5),(4,5),(0,12),(1,12),(2,12),(3,12),(4,12),(5,12),(0,13),(1,13),(4,13),(5,13),(12,13),(0,14),(1,14),(4,14),(5,14),(12,14),(0,15),(1,15),(4,15),(5,15),(12,15)]⟩
def odd5 : OddDual.Ready := ⟨⟨#[],1⟩,[(0,1),(0,2),(0,3),(0,4),(0,5),(0,6),(0,7),(0,8),(0,9),(0,10),(0,11),(0,12),(0,13),(0,14),(0,15)]⟩
def odd6 : OddDual.Ready := ⟨⟨#[-1,-1,0,1,1,1,-1],0⟩,[(0,1),(0,2),(1,2),(0,3),(1,3),(2,3),(0,4),(1,4),(2,4),(3,4),(0,5),(1,5),(2,5),(3,5),(0,12),(1,12),(2,12),(3,12),(4,12),(5,12),(0,13),(1,13),(2,13),(3,13),(12,13),(0,14),(1,14),(2,14),(3,14),(12,14),(0,15),(1,15),(2,15),(3,15),(12,15)]⟩
def odd7 : OddDual.Ready := ⟨⟨#[],128⟩,[(0,7),(1,7),(2,7),(3,7),(4,7),(5,7),(6,7),(7,8),(7,9),(7,10),(7,11),(7,12),(7,13),(7,14),(7,15)]⟩
def odd8 : OddDual.Ready := ⟨⟨#[],16⟩,[(0,4),(1,4),(2,4),(3,4),(4,5),(4,6),(4,7),(4,8),(4,9),(4,10),(4,11),(4,12),(4,13),(4,14),(4,15)]⟩
def entries : List OddDual.Ready := [odd0,odd1,odd2,odd3,odd4,odd5,odd6,odd7,odd8]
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

set_option maxRecDepth 100000
set_option maxHeartbeats 0

theorem prepared (i : Fin pool.size) : OddDual.checked record.model pool[i]=true := by
  have all : entries.all (OddDual.checked record.model)=true := by
    simp only [entries, List.all_cons, List.all_nil, Bool.true_and, pre0, pre1, pre2, pre3, pre4, pre5, pre6, pre7, pre8]
  apply List.all_eq_true.mp all
  exact List.getElem_mem (l:=entries) i.isLt


set_option maxRecDepth 100000
set_option maxHeartbeats 0

def data0 : List (List Block × Array Nat) := rows0.zip [#[0,0,1,2,1],#[0,3,1,2,1],#[0,3,1,2,1],#[0,0,1,2,1]]
theorem reject0 : OddDual.Rejects record.model rows0 := by
  apply OddDual.of_rows (data:=data0) prepared <;> decide +kernel


set_option maxRecDepth 100000
set_option maxHeartbeats 0

def data1 : List (List Block × Array Nat) := rows1.zip [#[4,4,5,2,5],#[4,3,5,2,5],#[4,3,5,2,5],#[4,4,5,2,5]]
theorem reject1 : OddDual.Rejects record.model rows1 := by
  apply OddDual.of_rows (data:=data1) prepared <;> decide +kernel


set_option maxRecDepth 100000
set_option maxHeartbeats 0

def data2 : List (List Block × Array Nat) := rows2.zip [#[6,6,5,2,5],#[6,3,5,2,5],#[6,3,5,2,5],#[6,6,5,2,5]]
theorem reject2 : OddDual.Rejects record.model rows2 := by
  apply OddDual.of_rows (data:=data2) prepared <;> decide +kernel


set_option maxRecDepth 100000
set_option maxHeartbeats 0

def data3 : List (List Block × Array Nat) := rows3.zip [#[6,6,5,7,5],#[4,4,5,7,5],#[6,3,5,7,5],#[4,3,5,7,5]]
theorem reject3 : OddDual.Rejects record.model rows3 := by
  apply OddDual.of_rows (data:=data3) prepared <;> decide +kernel


set_option maxRecDepth 100000
set_option maxHeartbeats 0

def data4 : List (List Block × Array Nat) := rows4.zip [#[6,3,5,7,5],#[4,3,5,7,5],#[6,6,5,7,5],#[4,4,5,7,5]]
theorem reject4 : OddDual.Rejects record.model rows4 := by
  apply OddDual.of_rows (data:=data4) prepared <;> decide +kernel


set_option maxRecDepth 100000
set_option maxHeartbeats 0

def data5 : List (List Block × Array Nat) := rows5.zip [#[0,0,1,7,1],#[0,3,1,7,1],#[0,3,1,7,1],#[0,0,1,7,1]]
theorem reject5 : OddDual.Rejects record.model rows5 := by
  apply OddDual.of_rows (data:=data5) prepared <;> decide +kernel


set_option maxRecDepth 100000
set_option maxHeartbeats 0

def data6 : List (List Block × Array Nat) := rows6.zip [#[8,8,5,8,5],#[1,1,5,1,5],#[8,8,1,8,1],#[1,1,1,1,1]]
theorem reject6 : OddDual.Rejects record.model rows6 := by
  apply OddDual.of_rows (data:=data6) prepared <;> decide +kernel


set_option maxRecDepth 100000
set_option maxHeartbeats 0

def data7 : List (List Block × Array Nat) := rows7.zip [#[5,5,5,5,5],#[5,5,5,5,5]]
theorem reject7 : OddDual.Rejects record.model rows7 := by
  apply OddDual.of_rows (data:=data7) prepared <;> decide +kernel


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
  · intro _ h; exact (List.not_mem_nil h).elim

end PolygonDissection.ExteriorPortWords.Search.Run1P3L11
#print axioms PolygonDissection.ExteriorPortWords.Search.Run1P3L11.excluded
