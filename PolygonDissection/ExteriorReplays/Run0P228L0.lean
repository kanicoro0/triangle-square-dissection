import PolygonDissection.ExteriorReplayParts.Run0P228L0.Data
import PolygonDissection.ExteriorOddCensus

namespace PolygonDissection.ExteriorPortWords.Search.Run0P228L0
set_option maxRecDepth 100000
set_option maxHeartbeats 0

open WeightMasks
set_option maxRecDepth 100000
set_option maxHeartbeats 0

def table : Array (Array (Nat × Nat)) := #[#[(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0)],#[(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0)],#[(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0)],#[(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0)],#[(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0)],#[(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0)],#[(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0)],#[(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0)],#[(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0)],#[(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0)],#[(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0)],#[(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0)],#[(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0)],#[(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0)]]
def rows0 : List (List Block) := [[⟨14416,1,9336⟩,⟨1156,1,9862⟩,⟨514,2,771⟩,⟨297,1,509⟩],[⟨14416,1,9336⟩,⟨516,2,774⟩,⟨1154,1,9859⟩,⟨297,1,509⟩],[⟨5184,1,7776⟩,⟨8724,2,13086⟩,⟨2178,1,11395⟩,⟨297,1,509⟩],[⟨5136,1,7704⟩,⟨8772,2,13158⟩,⟨2178,1,11395⟩,⟨297,1,509⟩]]
def rows1 : List (List Block) := [[⟨8256,2,12384⟩,⟨4228,1,14470⟩,⟨3602,1,2331⟩,⟨297,1,509⟩],[⟨8208,2,12312⟩,⟨4228,1,14470⟩,⟨3650,1,2403⟩,⟨297,1,509⟩],[⟨8256,2,12384⟩,⟨3604,1,2334⟩,⟨4226,1,14467⟩,⟨297,1,509⟩],[⟨8208,2,12312⟩,⟨3652,1,2406⟩,⟨4226,1,14467⟩,⟨297,1,509⟩]]
def rows2 : List (List Block) := [[⟨5184,1,7776⟩,⟨2180,1,11398⟩,⟨8722,2,13083⟩,⟨297,1,509⟩],[⟨5136,1,7704⟩,⟨2180,1,11398⟩,⟨8770,2,13155⟩,⟨297,1,509⟩],[⟨2240,1,11488⟩,⟨5124,1,7686⟩,⟨514,2,771⟩,⟨8505,1,12773⟩],[⟨2240,1,11488⟩,⟨516,2,774⟩,⟨5122,1,7683⟩,⟨8505,1,12773⟩]]
def rows3 : List (List Block) := [[⟨2192,1,11416⟩,⟨5124,1,7686⟩,⟨514,2,771⟩,⟨8553,1,12701⟩],[⟨2192,1,11416⟩,⟨516,2,774⟩,⟨5122,1,7683⟩,⟨8553,1,12701⟩]]
def census : List (List Block) := rows0 ++ rows1 ++ rows2 ++ rows3 ++ []


open WeightMasks
set_option maxRecDepth 100000
set_option maxHeartbeats 0

theorem covered : coversCheck record.model census=true := by decide +kernel


set_option maxRecDepth 100000
set_option maxHeartbeats 0

def odd0 : OddDual.Ready := ⟨⟨#[-1,1,-1,1,-1,-1,1,-1],0⟩,[(0,1),(0,2),(1,2),(0,5),(1,5),(2,5),(0,6),(1,6),(2,6),(5,6),(0,10),(1,10),(2,10),(5,10),(6,10),(0,11),(1,11),(2,11),(5,11),(6,11),(10,11)]⟩
def odd1 : OddDual.Ready := ⟨⟨#[],16⟩,[(0,4),(1,4),(2,4),(3,4),(4,5),(4,6),(4,7),(4,8),(4,9),(4,10),(4,11),(4,12),(4,13)]⟩
def odd2 : OddDual.Ready := ⟨⟨#[],1⟩,[(0,1),(0,2),(0,3),(0,4),(0,5),(0,6),(0,7),(0,8),(0,9),(0,10),(0,11),(0,12),(0,13)]⟩
def odd3 : OddDual.Ready := ⟨⟨#[],32⟩,[(0,5),(1,5),(2,5),(3,5),(4,5),(5,6),(5,7),(5,8),(5,9),(5,10),(5,11),(5,12),(5,13)]⟩
def odd4 : OddDual.Ready := ⟨⟨#[],8⟩,[(0,3),(1,3),(2,3),(3,4),(3,5),(3,6),(3,7),(3,8),(3,9),(3,10),(3,11),(3,12),(3,13)]⟩
def odd5 : OddDual.Ready := ⟨⟨#[],512⟩,[(0,9),(1,9),(2,9),(3,9),(4,9),(5,9),(6,9),(7,9),(8,9),(9,10),(9,11),(9,12),(9,13)]⟩
def odd6 : OddDual.Ready := ⟨⟨#[],2⟩,[(0,1),(1,2),(1,3),(1,4),(1,5),(1,6),(1,7),(1,8),(1,9),(1,10),(1,11),(1,12),(1,13)]⟩
def odd7 : OddDual.Ready := ⟨⟨#[],1024⟩,[(0,10),(1,10),(2,10),(3,10),(4,10),(5,10),(6,10),(7,10),(8,10),(9,10),(10,11),(10,12),(10,13)]⟩
def entries : List OddDual.Ready := [odd0,odd1,odd2,odd3,odd4,odd5,odd6,odd7]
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

theorem prepared (i : Fin pool.size) : OddDual.checked record.model pool[i]=true := by
  have all : entries.all (OddDual.checked record.model)=true := by
    simp only [entries, List.all_cons, List.all_nil, Bool.true_and, pre0, pre1, pre2, pre3, pre4, pre5, pre6, pre7]
  apply List.all_eq_true.mp all
  exact List.getElem_mem (l:=entries) i.isLt


set_option maxRecDepth 100000
set_option maxHeartbeats 0

def data0 : List (List Block × Array Nat) := rows0.zip [#[0,1,2],#[0,1,2],#[3,3,2],#[4,4,2]]
theorem reject0 : OddDual.Rejects record.model rows0 := by
  apply OddDual.of_rows (data:=data0) prepared <;> decide +kernel


set_option maxRecDepth 100000
set_option maxHeartbeats 0

def data1 : List (List Block × Array Nat) := rows1.zip [#[3,5,6],#[4,5,6],#[3,5,2],#[4,5,2]]
theorem reject1 : OddDual.Rejects record.model rows1 := by
  apply OddDual.of_rows (data:=data1) prepared <;> decide +kernel


set_option maxRecDepth 100000
set_option maxHeartbeats 0

def data2 : List (List Block × Array Nat) := rows2.zip [#[3,3,6],#[4,4,6],#[7,4,2],#[7,4,2]]
theorem reject2 : OddDual.Rejects record.model rows2 := by
  apply OddDual.of_rows (data:=data2) prepared <;> decide +kernel


set_option maxRecDepth 100000
set_option maxHeartbeats 0

def data3 : List (List Block × Array Nat) := rows3.zip [#[7,3,2],#[7,3,2]]
theorem reject3 : OddDual.Rejects record.model rows3 := by
  apply OddDual.of_rows (data:=data3) prepared <;> decide +kernel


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
  · intro _ h; exact (List.not_mem_nil h).elim

end PolygonDissection.ExteriorPortWords.Search.Run0P228L0
#print axioms PolygonDissection.ExteriorPortWords.Search.Run0P228L0.excluded
