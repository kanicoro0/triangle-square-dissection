import PolygonDissection.ExteriorReplayParts.Run0P236L0.Data
import PolygonDissection.ExteriorOddCensus

namespace PolygonDissection.ExteriorPortWords.Search.Run0P236L0
set_option maxRecDepth 100000
set_option maxHeartbeats 0

open WeightMasks
set_option maxRecDepth 100000
set_option maxHeartbeats 0

def table : Array (Array (Nat × Nat)) := #[#[(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0)],#[(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0)],#[(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0)],#[(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0)],#[(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0)],#[(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0)],#[(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0)],#[(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0)],#[(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0)],#[(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0)],#[(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0)],#[(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0)],#[(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0)],#[(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0)]]
def rows0 : List (List Block) := [[⟨10304,1,15456⟩,⟨4112,2,6168⟩,⟨1670,1,9605⟩,⟨297,1,509⟩],[⟨4160,2,6240⟩,⟨10256,1,15384⟩,⟨1670,1,9605⟩,⟨297,1,509⟩],[⟨5200,2,7800⟩,⟨8708,1,13062⟩,⟨2178,1,11395⟩,⟨297,1,509⟩],[⟨1088,2,1632⟩,⟨12436,1,2206⟩,⟨2562,1,3843⟩,⟨297,1,509⟩]]
def rows1 : List (List Block) := [[⟨1040,2,1560⟩,⟨12484,1,2278⟩,⟨2562,1,3843⟩,⟨297,1,509⟩],[⟨5200,2,7800⟩,⟨2180,1,11398⟩,⟨8706,1,13059⟩,⟨297,1,509⟩],[⟨4160,2,6240⟩,⟨656,1,9112⟩,⟨11270,1,14853⟩,⟨297,1,509⟩],[⟨704,1,9184⟩,⟨4112,2,6168⟩,⟨11270,1,14853⟩,⟨297,1,509⟩]]
def rows2 : List (List Block) := [[⟨1088,2,1632⟩,⟨2564,1,3846⟩,⟨12434,1,2203⟩,⟨297,1,509⟩],[⟨1040,2,1560⟩,⟨2564,1,3846⟩,⟨12482,1,2275⟩,⟨297,1,509⟩],[⟨4160,2,6240⟩,⟨10244,1,15366⟩,⟨642,1,9091⟩,⟨1337,1,2021⟩],[⟨4160,2,6240⟩,⟨644,1,9094⟩,⟨10242,1,15363⟩,⟨1337,1,2021⟩]]
def rows3 : List (List Block) := [[⟨4112,2,6168⟩,⟨10244,1,15366⟩,⟨642,1,9091⟩,⟨1385,1,1949⟩],[⟨4112,2,6168⟩,⟨644,1,9094⟩,⟨10242,1,15363⟩,⟨1385,1,1949⟩]]
def census : List (List Block) := rows0 ++ rows1 ++ rows2 ++ rows3 ++ []


open WeightMasks
set_option maxRecDepth 100000
set_option maxHeartbeats 0

theorem covered : coversCheck record.model census=true := by decide +kernel


set_option maxRecDepth 100000
set_option maxHeartbeats 0

def odd0 : OddDual.Ready := ⟨⟨#[],8⟩,[(0,3),(1,3),(2,3),(3,4),(3,5),(3,6),(3,7),(3,8),(3,9),(3,10),(3,11),(3,12),(3,13)]⟩
def odd1 : OddDual.Ready := ⟨⟨#[],32⟩,[(0,5),(1,5),(2,5),(3,5),(4,5),(5,6),(5,7),(5,8),(5,9),(5,10),(5,11),(5,12),(5,13)]⟩
def odd2 : OddDual.Ready := ⟨⟨#[],2⟩,[(0,1),(1,2),(1,3),(1,4),(1,5),(1,6),(1,7),(1,8),(1,9),(1,10),(1,11),(1,12),(1,13)]⟩
def odd3 : OddDual.Ready := ⟨⟨#[],1024⟩,[(0,10),(1,10),(2,10),(3,10),(4,10),(5,10),(6,10),(7,10),(8,10),(9,10),(10,11),(10,12),(10,13)]⟩
def odd4 : OddDual.Ready := ⟨⟨#[],1⟩,[(0,1),(0,2),(0,3),(0,4),(0,5),(0,6),(0,7),(0,8),(0,9),(0,10),(0,11),(0,12),(0,13)]⟩
def odd5 : OddDual.Ready := ⟨⟨#[],4096⟩,[(0,12),(1,12),(2,12),(3,12),(4,12),(5,12),(6,12),(7,12),(8,12),(9,12),(10,12),(11,12),(12,13)]⟩
def odd6 : OddDual.Ready := ⟨⟨#[0,-1,0,1,1,0,-1],0⟩,[(0,3),(1,3),(2,3),(0,4),(1,4),(2,4),(3,4),(3,5),(4,5),(3,6),(4,6),(3,11),(4,11),(3,12),(4,12),(0,13),(1,13),(2,13),(3,13),(4,13),(5,13),(6,13),(11,13),(12,13)]⟩
def odd7 : OddDual.Ready := ⟨⟨#[0,0,-1,1,1,0,-1],0⟩,[(0,5),(1,5),(2,5),(3,5),(4,5),(0,6),(1,6),(2,6),(3,6),(4,6),(5,6),(5,11),(6,11),(5,12),(6,12),(0,13),(1,13),(2,13),(3,13),(4,13),(5,13),(6,13),(11,13),(12,13)]⟩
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

def data0 : List (List Block × Array Nat) := rows0.zip [#[0,1,2],#[0,0,2],#[3,3,4],#[1,5,4]]
theorem reject0 : OddDual.Rejects record.model rows0 := by
  apply OddDual.of_rows (data:=data0) prepared <;> decide +kernel


set_option maxRecDepth 100000
set_option maxHeartbeats 0

def data1 : List (List Block × Array Nat) := rows1.zip [#[0,5,4],#[3,3,4],#[4,6,2],#[4,7,2]]
theorem reject1 : OddDual.Rejects record.model rows1 := by
  apply OddDual.of_rows (data:=data1) prepared <;> decide +kernel


set_option maxRecDepth 100000
set_option maxHeartbeats 0

def data2 : List (List Block × Array Nat) := rows2.zip [#[1,5,2],#[0,5,2],#[1,0,4],#[1,0,4]]
theorem reject2 : OddDual.Rejects record.model rows2 := by
  apply OddDual.of_rows (data:=data2) prepared <;> decide +kernel


set_option maxRecDepth 100000
set_option maxHeartbeats 0

def data3 : List (List Block × Array Nat) := rows3.zip [#[0,1,4],#[0,1,4]]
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

end PolygonDissection.ExteriorPortWords.Search.Run0P236L0
#print axioms PolygonDissection.ExteriorPortWords.Search.Run0P236L0.excluded
