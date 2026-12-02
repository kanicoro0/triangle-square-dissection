import PolygonDissection.ExteriorReplayParts.Run0P198L0.Data
import PolygonDissection.ExteriorOddCensus

namespace PolygonDissection.ExteriorPortWords.Search.Run0P198L0
set_option maxRecDepth 100000
set_option maxHeartbeats 0

open WeightMasks
set_option maxRecDepth 100000
set_option maxHeartbeats 0

def table : Array (Array (Nat × Nat)) := #[#[(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0)],#[(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0)],#[(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0)],#[(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0)],#[(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0)],#[(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0)],#[(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0)],#[(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0)],#[(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0)],#[(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0)],#[(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0)],#[(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0)],#[(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0)],#[(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0)]]
def rows0 : List (List Block) := [[⟨10304,1,15456⟩,⟨5268,1,16030⟩,⟨514,2,771⟩,⟨16681,1,509⟩],[⟨10256,1,15384⟩,⟨5316,1,16102⟩,⟨514,2,771⟩,⟨16681,1,509⟩],[⟨1088,2,1632⟩,⟨10772,1,16158⟩,⟨4226,1,14467⟩,⟨16681,1,509⟩],[⟨1040,2,1560⟩,⟨10820,1,16230⟩,⟨4226,1,14467⟩,⟨16681,1,509⟩]]
def rows1 : List (List Block) := [[⟨10304,1,15456⟩,⟨516,2,774⟩,⟨5266,1,16027⟩,⟨16681,1,509⟩],[⟨10256,1,15384⟩,⟨516,2,774⟩,⟨5314,1,16099⟩,⟨16681,1,509⟩],[⟨1088,2,1632⟩,⟨4228,1,14470⟩,⟨10770,1,16155⟩,⟨16681,1,509⟩],[⟨1040,2,1560⟩,⟨4228,1,14470⟩,⟨10818,1,16227⟩,⟨16681,1,509⟩]]
def rows2 : List (List Block) := [[⟨10304,1,15456⟩,⟨5268,1,16030⟩,⟨258,2,387⟩,⟨16937,1,893⟩],[⟨10256,1,15384⟩,⟨5316,1,16102⟩,⟨258,2,387⟩,⟨16937,1,893⟩],[⟨4288,1,14560⟩,⟨10516,1,15774⟩,⟨1026,2,1539⟩,⟨16937,1,893⟩],[⟨4240,1,14488⟩,⟨10564,1,15846⟩,⟨1026,2,1539⟩,⟨16937,1,893⟩]]
def rows3 : List (List Block) := [[⟨10304,1,15456⟩,⟨260,2,390⟩,⟨5266,1,16027⟩,⟨16937,1,893⟩],[⟨10256,1,15384⟩,⟨260,2,390⟩,⟨5314,1,16099⟩,⟨16937,1,893⟩],[⟨4288,1,14560⟩,⟨1028,2,1542⟩,⟨10514,1,15771⟩,⟨16937,1,893⟩],[⟨4240,1,14488⟩,⟨1028,2,1542⟩,⟨10562,1,15843⟩,⟨16937,1,893⟩]]
def rows4 : List (List Block) := [[⟨4288,1,14560⟩,⟨10516,1,15774⟩,⟨514,2,771⟩,⟨17449,1,1661⟩],[⟨4240,1,14488⟩,⟨10564,1,15846⟩,⟨514,2,771⟩,⟨17449,1,1661⟩],[⟨320,2,480⟩,⟨10244,1,15366⟩,⟨4754,1,15259⟩,⟨17449,1,1661⟩],[⟨272,2,408⟩,⟨10244,1,15366⟩,⟨4802,1,15331⟩,⟨17449,1,1661⟩]]
def rows5 : List (List Block) := [[⟨320,2,480⟩,⟨4756,1,15262⟩,⟨10242,1,15363⟩,⟨17449,1,1661⟩],[⟨272,2,408⟩,⟨4804,1,15334⟩,⟨10242,1,15363⟩,⟨17449,1,1661⟩],[⟨4288,1,14560⟩,⟨516,2,774⟩,⟨10514,1,15771⟩,⟨17449,1,1661⟩],[⟨4240,1,14488⟩,⟨516,2,774⟩,⟨10562,1,15843⟩,⟨17449,1,1661⟩]]
def rows6 : List (List Block) := [[⟨576,2,864⟩,⟨10244,1,15366⟩,⟨4226,1,14467⟩,⟨17721,1,2021⟩],[⟨576,2,864⟩,⟨4228,1,14470⟩,⟨10242,1,15363⟩,⟨17721,1,2021⟩],[⟨528,2,792⟩,⟨10244,1,15366⟩,⟨4226,1,14467⟩,⟨17769,1,1949⟩],[⟨528,2,792⟩,⟨4228,1,14470⟩,⟨10242,1,15363⟩,⟨17769,1,1949⟩]]
def census : List (List Block) := rows0 ++ rows1 ++ rows2 ++ rows3 ++ rows4 ++ rows5 ++ rows6 ++ []


open WeightMasks
set_option maxRecDepth 100000
set_option maxHeartbeats 0

theorem covered : coversCheck record.model census=true := by decide +kernel


set_option maxRecDepth 100000
set_option maxHeartbeats 0

def odd0 : OddDual.Ready := ⟨⟨#[],32⟩,[(0,5),(1,5),(2,5),(3,5),(4,5),(5,6),(5,7),(5,8),(5,9),(5,10),(5,11),(5,12),(5,13)]⟩
def odd1 : OddDual.Ready := ⟨⟨#[],1⟩,[(0,1),(0,2),(0,3),(0,4),(0,5),(0,6),(0,7),(0,8),(0,9),(0,10),(0,11),(0,12),(0,13)]⟩
def odd2 : OddDual.Ready := ⟨⟨#[],8⟩,[(0,3),(1,3),(2,3),(3,4),(3,5),(3,6),(3,7),(3,8),(3,9),(3,10),(3,11),(3,12),(3,13)]⟩
def odd3 : OddDual.Ready := ⟨⟨#[1,-1,0,1,-1,-1,-1],0⟩,[(3,4),(3,5),(4,5),(3,6),(4,6),(3,11),(4,11),(5,11),(6,11),(3,12),(4,12),(5,12),(6,12),(11,12),(3,13),(4,13),(5,13),(6,13),(11,13),(12,13)]⟩
def odd4 : OddDual.Ready := ⟨⟨#[1,0,-1,1,-1,-1,-1],0⟩,[(3,5),(4,5),(3,6),(4,6),(5,6),(3,11),(4,11),(5,11),(6,11),(3,12),(4,12),(5,12),(6,12),(11,12),(3,13),(4,13),(5,13),(6,13),(11,13),(12,13)]⟩
def odd5 : OddDual.Ready := ⟨⟨#[],2⟩,[(0,1),(1,2),(1,3),(1,4),(1,5),(1,6),(1,7),(1,8),(1,9),(1,10),(1,11),(1,12),(1,13)]⟩
def odd6 : OddDual.Ready := ⟨⟨#[1,0,-1,1,1,-1,-1],1⟩,[(0,5),(3,5),(4,5),(0,6),(3,6),(4,6),(5,6),(0,12),(3,12),(4,12),(5,12),(6,12),(0,13),(3,13),(4,13),(5,13),(6,13),(12,13)]⟩
def odd7 : OddDual.Ready := ⟨⟨#[1,-1,0,1,1,-1,-1],1⟩,[(0,3),(0,4),(3,4),(3,5),(4,5),(3,6),(4,6),(0,12),(3,12),(4,12),(5,12),(6,12),(0,13),(3,13),(4,13),(5,13),(6,13),(12,13)]⟩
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

def data0 : List (List Block × Array Nat) := rows0.zip [#[0,0,1],#[2,2,1],#[0,3,1],#[2,4,1]]
theorem reject0 : OddDual.Rejects record.model rows0 := by
  apply OddDual.of_rows (data:=data0) prepared <;> decide +kernel


set_option maxRecDepth 100000
set_option maxHeartbeats 0

def data1 : List (List Block × Array Nat) := rows1.zip [#[0,0,5],#[2,2,5],#[0,3,5],#[2,4,5]]
theorem reject1 : OddDual.Rejects record.model rows1 := by
  apply OddDual.of_rows (data:=data1) prepared <;> decide +kernel


set_option maxRecDepth 100000
set_option maxHeartbeats 0

def data2 : List (List Block × Array Nat) := rows2.zip [#[0,0,1],#[2,2,1],#[0,0,1],#[2,2,1]]
theorem reject2 : OddDual.Rejects record.model rows2 := by
  apply OddDual.of_rows (data:=data2) prepared <;> decide +kernel


set_option maxRecDepth 100000
set_option maxHeartbeats 0

def data3 : List (List Block × Array Nat) := rows3.zip [#[0,0,5],#[2,2,5],#[0,0,5],#[2,2,5]]
theorem reject3 : OddDual.Rejects record.model rows3 := by
  apply OddDual.of_rows (data:=data3) prepared <;> decide +kernel


set_option maxRecDepth 100000
set_option maxHeartbeats 0

def data4 : List (List Block × Array Nat) := rows4.zip [#[0,0,1],#[2,2,1],#[0,3,5],#[2,4,5]]
theorem reject4 : OddDual.Rejects record.model rows4 := by
  apply OddDual.of_rows (data:=data4) prepared <;> decide +kernel


set_option maxRecDepth 100000
set_option maxHeartbeats 0

def data5 : List (List Block × Array Nat) := rows5.zip [#[0,3,1],#[2,4,1],#[0,0,5],#[2,2,5]]
theorem reject5 : OddDual.Rejects record.model rows5 := by
  apply OddDual.of_rows (data:=data5) prepared <;> decide +kernel


set_option maxRecDepth 100000
set_option maxHeartbeats 0

def data6 : List (List Block × Array Nat) := rows6.zip [#[6,2,1],#[6,2,1],#[7,0,1],#[7,0,1]]
theorem reject6 : OddDual.Rejects record.model rows6 := by
  apply OddDual.of_rows (data:=data6) prepared <;> decide +kernel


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
  · intro _ h; exact (List.not_mem_nil h).elim

end PolygonDissection.ExteriorPortWords.Search.Run0P198L0
#print axioms PolygonDissection.ExteriorPortWords.Search.Run0P198L0.excluded
