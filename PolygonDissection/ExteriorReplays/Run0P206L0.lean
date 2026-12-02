import PolygonDissection.ExteriorReplayParts.Run0P206L0.Data
import PolygonDissection.ExteriorOddCensus

namespace PolygonDissection.ExteriorPortWords.Search.Run0P206L0
set_option maxRecDepth 100000
set_option maxHeartbeats 0

open WeightMasks
set_option maxRecDepth 100000
set_option maxHeartbeats 0

def table : Array (Array (Nat × Nat)) := #[#[(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0)],#[(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0)],#[(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0)],#[(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0)],#[(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0)],#[(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0)],#[(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0)],#[(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0)],#[(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0)],#[(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0)],#[(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0)],#[(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0)],#[(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0)],#[(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0)]]
def rows0 : List (List Block) := [[⟨14416,1,9336⟩,⟨1156,1,9862⟩,⟨514,2,771⟩,⟨16681,1,509⟩],[⟨14416,1,9336⟩,⟨516,2,774⟩,⟨1154,1,9859⟩,⟨16681,1,509⟩],[⟨9280,1,13920⟩,⟨4228,1,14470⟩,⟨2578,2,3867⟩,⟨16681,1,509⟩],[⟨9232,1,13848⟩,⟨4228,1,14470⟩,⟨2626,2,3939⟩,⟨16681,1,509⟩]]
def rows1 : List (List Block) := [[⟨9280,1,13920⟩,⟨2580,2,3870⟩,⟨4226,1,14467⟩,⟨16681,1,509⟩],[⟨9232,1,13848⟩,⟨2628,2,3942⟩,⟨4226,1,14467⟩,⟨16681,1,509⟩],[⟨5184,1,7776⟩,⟨2064,2,3096⟩,⟨8838,1,4997⟩,⟨16681,1,509⟩],[⟨2112,2,3168⟩,⟨5136,1,7704⟩,⟨8838,1,4997⟩,⟨16681,1,509⟩]]
def rows2 : List (List Block) := [[⟨14416,1,9336⟩,⟨1156,1,9862⟩,⟨258,2,387⟩,⟨16937,1,893⟩],[⟨14416,1,9336⟩,⟨260,2,390⟩,⟨1154,1,9859⟩,⟨16937,1,893⟩],[⟨4288,1,14560⟩,⟨9220,1,13830⟩,⟨2322,2,3483⟩,⟨16937,1,893⟩],[⟨4240,1,14488⟩,⟨9220,1,13830⟩,⟨2370,2,3555⟩,⟨16937,1,893⟩]]
def rows3 : List (List Block) := [[⟨2112,2,3168⟩,⟨8596,1,4382⟩,⟨5122,1,7683⟩,⟨16937,1,893⟩],[⟨2064,2,3096⟩,⟨8644,1,4454⟩,⟨5122,1,7683⟩,⟨16937,1,893⟩],[⟨2112,2,3168⟩,⟨5124,1,7686⟩,⟨8594,1,4379⟩,⟨16937,1,893⟩],[⟨2064,2,3096⟩,⟨5124,1,7686⟩,⟨8642,1,4451⟩,⟨16937,1,893⟩]]
def rows4 : List (List Block) := [[⟨4288,1,14560⟩,⟨2324,2,3486⟩,⟨9218,1,13827⟩,⟨16937,1,893⟩],[⟨4240,1,14488⟩,⟨2372,2,3558⟩,⟨9218,1,13827⟩,⟨16937,1,893⟩],[⟨576,2,864⟩,⟨9492,1,14238⟩,⟨4226,1,14467⟩,⟨18473,1,3197⟩],[⟨528,2,792⟩,⟨9540,1,14310⟩,⟨4226,1,14467⟩,⟨18473,1,3197⟩]]
def rows5 : List (List Block) := [[⟨320,2,480⟩,⟨9220,1,13830⟩,⟨4754,1,15259⟩,⟨18473,1,3197⟩],[⟨272,2,408⟩,⟨9220,1,13830⟩,⟨4802,1,15331⟩,⟨18473,1,3197⟩],[⟨5184,1,7776⟩,⟨272,2,408⟩,⟨8838,1,4997⟩,⟨18473,1,3197⟩],[⟨320,2,480⟩,⟨5136,1,7704⟩,⟨8838,1,4997⟩,⟨18473,1,3197⟩]]
def rows6 : List (List Block) := [[⟨320,2,480⟩,⟨4756,1,15262⟩,⟨9218,1,13827⟩,⟨18473,1,3197⟩],[⟨272,2,408⟩,⟨4804,1,15334⟩,⟨9218,1,13827⟩,⟨18473,1,3197⟩],[⟨576,2,864⟩,⟨4228,1,14470⟩,⟨9490,1,14235⟩,⟨18473,1,3197⟩],[⟨528,2,792⟩,⟨4228,1,14470⟩,⟨9538,1,14307⟩,⟨18473,1,3197⟩]]
def rows7 : List (List Block) := [[⟨4288,1,14560⟩,⟨9220,1,13830⟩,⟨514,2,771⟩,⟨18745,1,3557⟩],[⟨4288,1,14560⟩,⟨516,2,774⟩,⟨9218,1,13827⟩,⟨18745,1,3557⟩],[⟨4240,1,14488⟩,⟨9220,1,13830⟩,⟨514,2,771⟩,⟨18793,1,3485⟩],[⟨4240,1,14488⟩,⟨516,2,774⟩,⟨9218,1,13827⟩,⟨18793,1,3485⟩]]
def rows8 : List (List Block) := [[⟨9280,1,13920⟩,⟨4228,1,14470⟩,⟨258,2,387⟩,⟨19001,1,3941⟩],[⟨9280,1,13920⟩,⟨260,2,390⟩,⟨4226,1,14467⟩,⟨19001,1,3941⟩],[⟨9232,1,13848⟩,⟨4228,1,14470⟩,⟨258,2,387⟩,⟨19049,1,3869⟩],[⟨9232,1,13848⟩,⟨260,2,390⟩,⟨4226,1,14467⟩,⟨19049,1,3869⟩]]
def census : List (List Block) := rows0 ++ rows1 ++ rows2 ++ rows3 ++ rows4 ++ rows5 ++ rows6 ++ rows7 ++ rows8 ++ []


open WeightMasks
set_option maxRecDepth 100000
set_option maxHeartbeats 0

theorem covered : coversCheck record.model census=true := by decide +kernel


set_option maxRecDepth 100000
set_option maxHeartbeats 0

def odd0 : OddDual.Ready := ⟨⟨#[0,1,-1,1,1,-1,-1],1⟩,[(0,1),(0,2),(0,5),(1,5),(2,5),(0,6),(1,6),(2,6),(5,6),(0,12),(1,12),(2,12),(5,12),(6,12),(0,13),(1,13),(2,13),(5,13),(6,13),(12,13)]⟩
def odd1 : OddDual.Ready := ⟨⟨#[],16⟩,[(0,4),(1,4),(2,4),(3,4),(4,5),(4,6),(4,7),(4,8),(4,9),(4,10),(4,11),(4,12),(4,13)]⟩
def odd2 : OddDual.Ready := ⟨⟨#[],1⟩,[(0,1),(0,2),(0,3),(0,4),(0,5),(0,6),(0,7),(0,8),(0,9),(0,10),(0,11),(0,12),(0,13)]⟩
def odd3 : OddDual.Ready := ⟨⟨#[],32⟩,[(0,5),(1,5),(2,5),(3,5),(4,5),(5,6),(5,7),(5,8),(5,9),(5,10),(5,11),(5,12),(5,13)]⟩
def odd4 : OddDual.Ready := ⟨⟨#[],2⟩,[(0,1),(1,2),(1,3),(1,4),(1,5),(1,6),(1,7),(1,8),(1,9),(1,10),(1,11),(1,12),(1,13)]⟩
def odd5 : OddDual.Ready := ⟨⟨#[],8⟩,[(0,3),(1,3),(2,3),(3,4),(3,5),(3,6),(3,7),(3,8),(3,9),(3,10),(3,11),(3,12),(3,13)]⟩
def odd6 : OddDual.Ready := ⟨⟨#[],128⟩,[(0,7),(1,7),(2,7),(3,7),(4,7),(5,7),(6,7),(7,8),(7,9),(7,10),(7,11),(7,12),(7,13)]⟩
def odd7 : OddDual.Ready := ⟨⟨#[1,0,0,0,0,-1,-1],0⟩,[(3,12),(4,12),(5,12),(6,12),(7,12),(8,12),(9,12),(10,12),(11,12),(3,13),(4,13),(5,13),(6,13),(7,13),(8,13),(9,13),(10,13),(11,13),(12,13)]⟩
def odd8 : OddDual.Ready := ⟨⟨#[1,-1,0,1,1,-1,-1],4⟩,[(2,3),(2,4),(3,4),(3,5),(4,5),(3,6),(4,6),(2,12),(3,12),(4,12),(5,12),(6,12),(2,13),(3,13),(4,13),(5,13),(6,13),(12,13)]⟩
def odd9 : OddDual.Ready := ⟨⟨#[1,0,-1,1,1,-1,-1],1⟩,[(0,5),(3,5),(4,5),(0,6),(3,6),(4,6),(5,6),(0,12),(3,12),(4,12),(5,12),(6,12),(0,13),(3,13),(4,13),(5,13),(6,13),(12,13)]⟩
def odd10 : OddDual.Ready := ⟨⟨#[1,-1,0,1,1,-1,-1],1⟩,[(0,3),(0,4),(3,4),(3,5),(4,5),(3,6),(4,6),(0,12),(3,12),(4,12),(5,12),(6,12),(0,13),(3,13),(4,13),(5,13),(6,13),(12,13)]⟩
def odd11 : OddDual.Ready := ⟨⟨#[],4096⟩,[(0,12),(1,12),(2,12),(3,12),(4,12),(5,12),(6,12),(7,12),(8,12),(9,12),(10,12),(11,12),(12,13)]⟩
def entries : List OddDual.Ready := [odd0,odd1,odd2,odd3,odd4,odd5,odd6,odd7,odd8,odd9,odd10,odd11]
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

set_option maxRecDepth 100000
set_option maxHeartbeats 0

theorem prepared (i : Fin pool.size) : OddDual.checked record.model pool[i]=true := by
  have all : entries.all (OddDual.checked record.model)=true := by
    simp only [entries, List.all_cons, List.all_nil, Bool.true_and, pre0, pre1, pre2, pre3, pre4, pre5, pre6, pre7, pre8, pre9, pre10, pre11]
  apply List.all_eq_true.mp all
  exact List.getElem_mem (l:=entries) i.isLt


set_option maxRecDepth 100000
set_option maxHeartbeats 0

def data0 : List (List Block × Array Nat) := rows0.zip [#[0,1,2],#[0,1,2],#[3,3,4],#[5,5,4]]
theorem reject0 : OddDual.Rejects record.model rows0 := by
  apply OddDual.of_rows (data:=data0) prepared <;> decide +kernel


set_option maxRecDepth 100000
set_option maxHeartbeats 0

def data1 : List (List Block × Array Nat) := rows1.zip [#[3,3,2],#[5,5,2],#[5,3,4],#[5,5,4]]
theorem reject1 : OddDual.Rejects record.model rows1 := by
  apply OddDual.of_rows (data:=data1) prepared <;> decide +kernel


set_option maxRecDepth 100000
set_option maxHeartbeats 0

def data2 : List (List Block × Array Nat) := rows2.zip [#[0,1,2],#[0,1,2],#[3,3,4],#[5,5,4]]
theorem reject2 : OddDual.Rejects record.model rows2 := by
  apply OddDual.of_rows (data:=data2) prepared <;> decide +kernel


set_option maxRecDepth 100000
set_option maxHeartbeats 0

def data3 : List (List Block × Array Nat) := rows3.zip [#[3,6,2],#[5,6,2],#[3,6,4],#[5,6,4]]
theorem reject3 : OddDual.Rejects record.model rows3 := by
  apply OddDual.of_rows (data:=data3) prepared <;> decide +kernel


set_option maxRecDepth 100000
set_option maxHeartbeats 0

def data4 : List (List Block × Array Nat) := rows4.zip [#[3,3,2],#[5,5,2],#[3,7,2],#[5,7,2]]
theorem reject4 : OddDual.Rejects record.model rows4 := by
  apply OddDual.of_rows (data:=data4) prepared <;> decide +kernel


set_option maxRecDepth 100000
set_option maxHeartbeats 0

def data5 : List (List Block × Array Nat) := rows5.zip [#[3,8,4],#[5,9,4],#[2,9,4],#[2,10,4]]
theorem reject5 : OddDual.Rejects record.model rows5 := by
  apply OddDual.of_rows (data:=data5) prepared <;> decide +kernel


set_option maxRecDepth 100000
set_option maxHeartbeats 0

def data6 : List (List Block × Array Nat) := rows6.zip [#[3,10,2],#[5,9,2],#[3,7,4],#[5,7,4]]
theorem reject6 : OddDual.Rejects record.model rows6 := by
  apply OddDual.of_rows (data:=data6) prepared <;> decide +kernel


set_option maxRecDepth 100000
set_option maxHeartbeats 0

def data7 : List (List Block × Array Nat) := rows7.zip [#[11,5,2],#[11,5,2],#[11,3,2],#[11,3,2]]
theorem reject7 : OddDual.Rejects record.model rows7 := by
  apply OddDual.of_rows (data:=data7) prepared <;> decide +kernel


set_option maxRecDepth 100000
set_option maxHeartbeats 0

def data8 : List (List Block × Array Nat) := rows8.zip [#[11,5,2],#[11,5,2],#[11,3,2],#[11,3,2]]
theorem reject8 : OddDual.Rejects record.model rows8 := by
  apply OddDual.of_rows (data:=data8) prepared <;> decide +kernel


set_option maxRecDepth 100000
set_option maxHeartbeats 0

theorem excluded {r : Record} (hr : r ∈ records) {m b}
    (hm : lookup 0 r.profile r.layout=some m) (hb : b∈bansFor m) : ¬Candidate m b := by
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

end PolygonDissection.ExteriorPortWords.Search.Run0P206L0
#print axioms PolygonDissection.ExteriorPortWords.Search.Run0P206L0.excluded
