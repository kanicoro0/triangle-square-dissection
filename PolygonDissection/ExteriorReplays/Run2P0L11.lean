import PolygonDissection.ExteriorReplayParts.Run2P0L11.Data
import PolygonDissection.ExteriorOddCensus

namespace PolygonDissection.ExteriorPortWords.Search.Run2P0L11
set_option maxRecDepth 100000
set_option maxHeartbeats 0

open WeightMasks
set_option maxRecDepth 100000
set_option maxHeartbeats 0

def table : Array (Array (Nat × Nat)) := #[#[(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0)],#[(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0)],#[(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0)],#[(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0)],#[(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0)],#[(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0)],#[(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0)],#[(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0)],#[(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0)],#[(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0)],#[(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0)],#[(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0)],#[(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0)],#[(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0)],#[(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0)],#[(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0)],#[(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0)],#[(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0)]]
def rows0 : List (List Block) := [[⟨32768,2,184320⟩,⟨5152,1,3888⟩,⟨648,1,2508⟩,⟨26967,1,186108⟩],[⟨32768,2,184320⟩,⟨4640,1,3504⟩,⟨1160,1,2892⟩,⟨26967,1,186108⟩],[⟨32768,2,184320⟩,⟨1184,1,2928⟩,⟨4616,1,3468⟩,⟨26967,1,186108⟩],[⟨32768,2,184320⟩,⟨672,1,2544⟩,⟨5128,1,3852⟩,⟨26967,1,186108⟩]]
def rows1 : List (List Block) := [[⟨32768,2,184320⟩,⟨5152,1,3888⟩,⟨642,1,2499⟩,⟨26973,1,186099⟩],[⟨32768,2,184320⟩,⟨4640,1,3504⟩,⟨1154,1,2883⟩,⟨26973,1,186099⟩],[⟨32768,2,184320⟩,⟨1184,1,2928⟩,⟨4610,1,3459⟩,⟨26973,1,186099⟩],[⟨32768,2,184320⟩,⟨672,1,2544⟩,⟨5122,1,3843⟩,⟨26973,1,186099⟩]]
def rows2 : List (List Block) := [[⟨32768,2,184320⟩,⟨5128,1,3852⟩,⟨642,1,2499⟩,⟨26997,1,186063⟩],[⟨32768,2,184320⟩,⟨4616,1,3468⟩,⟨1154,1,2883⟩,⟨26997,1,186063⟩],[⟨32768,2,184320⟩,⟨1160,1,2892⟩,⟨4610,1,3459⟩,⟨26997,1,186063⟩],[⟨32768,2,184320⟩,⟨648,1,2508⟩,⟨5122,1,3843⟩,⟨26997,1,186063⟩]]
def rows3 : List (List Block) := [[⟨16416,2,196656⟩,⟨5128,1,3852⟩,⟨642,1,2499⟩,⟨43349,1,198399⟩],[⟨5152,1,3888⟩,⟨16392,2,196620⟩,⟨642,1,2499⟩,⟨43349,1,198399⟩],[⟨16416,2,196656⟩,⟨4616,1,3468⟩,⟨1154,1,2883⟩,⟨43349,1,198399⟩],[⟨4640,1,3504⟩,⟨16392,2,196620⟩,⟨1154,1,2883⟩,⟨43349,1,198399⟩]]
def rows4 : List (List Block) := [[⟨16416,2,196656⟩,⟨1160,1,2892⟩,⟨4610,1,3459⟩,⟨43349,1,198399⟩],[⟨1184,1,2928⟩,⟨16392,2,196620⟩,⟨4610,1,3459⟩,⟨43349,1,198399⟩],[⟨16416,2,196656⟩,⟨648,1,2508⟩,⟨5122,1,3843⟩,⟨43349,1,198399⟩],[⟨672,1,2544⟩,⟨16392,2,196620⟩,⟨5122,1,3843⟩,⟨43349,1,198399⟩]]
def rows5 : List (List Block) := [[⟨5152,1,3888⟩,⟨648,1,2508⟩,⟨16386,2,196611⟩,⟨43349,1,198399⟩],[⟨4640,1,3504⟩,⟨1160,1,2892⟩,⟨16386,2,196611⟩,⟨43349,1,198399⟩],[⟨1184,1,2928⟩,⟨4616,1,3468⟩,⟨16386,2,196611⟩,⟨43349,1,198399⟩],[⟨672,1,2544⟩,⟨5128,1,3852⟩,⟨16386,2,196611⟩,⟨43349,1,198399⟩]]
def rows6 : List (List Block) := [[⟨8224,2,24624⟩,⟨5128,1,3852⟩,⟨642,1,2499⟩,⟨51541,1,26367⟩],[⟨5152,1,3888⟩,⟨8200,2,24588⟩,⟨642,1,2499⟩,⟨51541,1,26367⟩],[⟨8224,2,24624⟩,⟨4616,1,3468⟩,⟨1154,1,2883⟩,⟨51541,1,26367⟩],[⟨4640,1,3504⟩,⟨8200,2,24588⟩,⟨1154,1,2883⟩,⟨51541,1,26367⟩]]
def rows7 : List (List Block) := [[⟨8224,2,24624⟩,⟨1160,1,2892⟩,⟨4610,1,3459⟩,⟨51541,1,26367⟩],[⟨1184,1,2928⟩,⟨8200,2,24588⟩,⟨4610,1,3459⟩,⟨51541,1,26367⟩],[⟨8224,2,24624⟩,⟨648,1,2508⟩,⟨5122,1,3843⟩,⟨51541,1,26367⟩],[⟨672,1,2544⟩,⟨8200,2,24588⟩,⟨5122,1,3843⟩,⟨51541,1,26367⟩]]
def rows8 : List (List Block) := [[⟨5152,1,3888⟩,⟨648,1,2508⟩,⟨8194,2,24579⟩,⟨51541,1,26367⟩],[⟨4640,1,3504⟩,⟨1160,1,2892⟩,⟨8194,2,24579⟩,⟨51541,1,26367⟩],[⟨1184,1,2928⟩,⟨4616,1,3468⟩,⟨8194,2,24579⟩,⟨51541,1,26367⟩],[⟨672,1,2544⟩,⟨5128,1,3852⟩,⟨8194,2,24579⟩,⟨51541,1,26367⟩]]
def rows9 : List (List Block) := [[⟨5152,1,3888⟩,⟨2056,2,99852⟩,⟨642,1,2499⟩,⟨57685,1,98559⟩],[⟨2080,2,99888⟩,⟨5128,1,3852⟩,⟨642,1,2499⟩,⟨57685,1,98559⟩],[⟨5152,1,3888⟩,⟨648,1,2508⟩,⟨2050,2,99843⟩,⟨57685,1,98559⟩],[⟨672,1,2544⟩,⟨5128,1,3852⟩,⟨2050,2,99843⟩,⟨57685,1,98559⟩]]
def rows10 : List (List Block) := [[⟨2080,2,99888⟩,⟨648,1,2508⟩,⟨5122,1,3843⟩,⟨57685,1,98559⟩],[⟨672,1,2544⟩,⟨2056,2,99852⟩,⟨5122,1,3843⟩,⟨57685,1,98559⟩],[⟨5152,1,3888⟩,⟨648,1,2508⟩,⟨258,2,12483⟩,⟨59477,1,13887⟩],[⟨672,1,2544⟩,⟨5128,1,3852⟩,⟨258,2,12483⟩,⟨59477,1,13887⟩]]
def rows11 : List (List Block) := [[⟨5152,1,3888⟩,⟨264,2,12492⟩,⟨642,1,2499⟩,⟨59477,1,13887⟩],[⟨288,2,12528⟩,⟨5128,1,3852⟩,⟨642,1,2499⟩,⟨59477,1,13887⟩],[⟨672,1,2544⟩,⟨264,2,12492⟩,⟨5122,1,3843⟩,⟨59477,1,13887⟩],[⟨288,2,12528⟩,⟨648,1,2508⟩,⟨5122,1,3843⟩,⟨59477,1,13887⟩]]
def census : List (List Block) := rows0 ++ rows1 ++ rows2 ++ rows3 ++ rows4 ++ rows5 ++ rows6 ++ rows7 ++ rows8 ++ rows9 ++ rows10 ++ rows11 ++ []


open WeightMasks
set_option maxRecDepth 100000
set_option maxHeartbeats 0

theorem covered : coversCheck record.model census=true := by decide +kernel


set_option maxRecDepth 100000
set_option maxHeartbeats 0

def odd0 : OddDual.Ready := ⟨⟨#[0,-1,-1,1,1,1,-1],0⟩,[(0,2),(1,2),(0,3),(1,3),(2,3),(0,4),(1,4),(2,4),(3,4),(0,5),(1,5),(2,5),(3,5),(4,5),(0,11),(1,11),(2,11),(3,11),(4,11),(5,11),(2,12),(3,12),(4,12),(5,12),(11,12),(2,13),(3,13),(4,13),(5,13),(11,13),(2,14),(3,14),(4,14),(5,14),(11,14),(2,15),(3,15),(4,15),(5,15),(11,15),(2,16),(3,16),(4,16),(5,16),(11,16),(2,17),(3,17),(4,17),(5,17),(11,17)]⟩
def odd1 : OddDual.Ready := ⟨⟨#[],4⟩,[(0,2),(1,2),(2,3),(2,4),(2,5),(2,6),(2,7),(2,8),(2,9),(2,10),(2,11),(2,12),(2,13),(2,14),(2,15),(2,16),(2,17)]⟩
def odd2 : OddDual.Ready := ⟨⟨#[],65536⟩,[(0,16),(1,16),(2,16),(3,16),(4,16),(5,16),(6,16),(7,16),(8,16),(9,16),(10,16),(11,16),(12,16),(13,16),(14,16),(15,16),(16,17)]⟩
def odd3 : OddDual.Ready := ⟨⟨#[],8192⟩,[(0,13),(1,13),(2,13),(3,13),(4,13),(5,13),(6,13),(7,13),(8,13),(9,13),(10,13),(11,13),(12,13),(13,14),(13,15),(13,16),(13,17)]⟩
def odd4 : OddDual.Ready := ⟨⟨#[],256⟩,[(0,8),(1,8),(2,8),(3,8),(4,8),(5,8),(6,8),(7,8),(8,9),(8,10),(8,11),(8,12),(8,13),(8,14),(8,15),(8,16),(8,17)]⟩
def odd5 : OddDual.Ready := ⟨⟨#[-1,0,-1,1,1,1,-1],0⟩,[(0,1),(0,2),(1,2),(0,3),(1,3),(0,4),(1,4),(2,4),(3,4),(0,5),(1,5),(2,5),(3,5),(4,5),(0,11),(1,11),(2,11),(3,11),(4,11),(5,11),(0,12),(1,12),(4,12),(5,12),(11,12),(0,13),(1,13),(4,13),(5,13),(11,13),(0,14),(1,14),(4,14),(5,14),(11,14),(0,15),(1,15),(4,15),(5,15),(11,15),(0,16),(1,16),(4,16),(5,16),(11,16),(0,17),(1,17),(4,17),(5,17),(11,17)]⟩
def odd6 : OddDual.Ready := ⟨⟨#[],1⟩,[(0,1),(0,2),(0,3),(0,4),(0,5),(0,6),(0,7),(0,8),(0,9),(0,10),(0,11),(0,12),(0,13),(0,14),(0,15),(0,16),(0,17)]⟩
def odd7 : OddDual.Ready := ⟨⟨#[-1,-1,0,1,1,1,-1],0⟩,[(0,1),(0,2),(1,2),(0,3),(1,3),(2,3),(0,4),(1,4),(2,4),(3,4),(0,5),(1,5),(2,5),(3,5),(0,11),(1,11),(2,11),(3,11),(4,11),(5,11),(0,12),(1,12),(2,12),(3,12),(11,12),(0,13),(1,13),(2,13),(3,13),(11,13),(0,14),(1,14),(2,14),(3,14),(11,14),(0,15),(1,15),(2,15),(3,15),(11,15),(0,16),(1,16),(2,16),(3,16),(11,16),(0,17),(1,17),(2,17),(3,17),(11,17)]⟩
def odd8 : OddDual.Ready := ⟨⟨#[],32768⟩,[(0,15),(1,15),(2,15),(3,15),(4,15),(5,15),(6,15),(7,15),(8,15),(9,15),(10,15),(11,15),(12,15),(13,15),(14,15),(15,16),(15,17)]⟩
def odd9 : OddDual.Ready := ⟨⟨#[],4096⟩,[(0,12),(1,12),(2,12),(3,12),(4,12),(5,12),(6,12),(7,12),(8,12),(9,12),(10,12),(11,12),(12,13),(12,14),(12,15),(12,16),(12,17)]⟩
def odd10 : OddDual.Ready := ⟨⟨#[],16⟩,[(0,4),(1,4),(2,4),(3,4),(4,5),(4,6),(4,7),(4,8),(4,9),(4,10),(4,11),(4,12),(4,13),(4,14),(4,15),(4,16),(4,17)]⟩
def entries : List OddDual.Ready := [odd0,odd1,odd2,odd3,odd4,odd5,odd6,odd7,odd8,odd9,odd10]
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

set_option maxRecDepth 100000
set_option maxHeartbeats 0

theorem prepared (i : Fin pool.size) : OddDual.checked record.model pool[i]=true := by
  have all : entries.all (OddDual.checked record.model)=true := by
    simp only [entries, List.all_cons, List.all_nil, Bool.true_and, pre0, pre1, pre2, pre3, pre4, pre5, pre6, pre7, pre8, pre9, pre10]
  apply List.all_eq_true.mp all
  exact List.getElem_mem (l:=entries) i.isLt


set_option maxRecDepth 100000
set_option maxHeartbeats 0

def data0 : List (List Block × Array Nat) := rows0.zip [#[0,0,1,0,1,2,1,3,1],#[0,4,1,0,1,2,1,3,1],#[0,4,1,0,1,2,1,3,1],#[0,0,1,0,1,2,1,3,1]]
theorem reject0 : OddDual.Rejects record.model rows0 := by
  apply OddDual.of_rows (data:=data0) prepared <;> decide +kernel


set_option maxRecDepth 100000
set_option maxHeartbeats 0

def data1 : List (List Block × Array Nat) := rows1.zip [#[5,5,6,5,6,2,6,3,6],#[5,4,6,5,6,2,6,3,6],#[5,4,6,5,6,2,6,3,6],#[5,5,6,5,6,2,6,3,6]]
theorem reject1 : OddDual.Rejects record.model rows1 := by
  apply OddDual.of_rows (data:=data1) prepared <;> decide +kernel


set_option maxRecDepth 100000
set_option maxHeartbeats 0

def data2 : List (List Block × Array Nat) := rows2.zip [#[7,7,6,7,6,2,6,3,6],#[7,4,6,7,6,2,6,3,6],#[7,4,6,7,6,2,6,3,6],#[7,7,6,7,6,2,6,3,6]]
theorem reject2 : OddDual.Rejects record.model rows2 := by
  apply OddDual.of_rows (data:=data2) prepared <;> decide +kernel


set_option maxRecDepth 100000
set_option maxHeartbeats 0

def data3 : List (List Block × Array Nat) := rows3.zip [#[7,7,6,7,6,8,6,8,6],#[5,5,6,5,6,8,6,8,6],#[7,4,6,7,6,8,6,8,6],#[5,4,6,5,6,8,6,8,6]]
theorem reject3 : OddDual.Rejects record.model rows3 := by
  apply OddDual.of_rows (data:=data3) prepared <;> decide +kernel


set_option maxRecDepth 100000
set_option maxHeartbeats 0

def data4 : List (List Block × Array Nat) := rows4.zip [#[7,4,6,7,6,8,6,8,6],#[5,4,6,5,6,8,6,8,6],#[7,7,6,7,6,8,6,8,6],#[5,5,6,5,6,8,6,8,6]]
theorem reject4 : OddDual.Rejects record.model rows4 := by
  apply OddDual.of_rows (data:=data4) prepared <;> decide +kernel


set_option maxRecDepth 100000
set_option maxHeartbeats 0

def data5 : List (List Block × Array Nat) := rows5.zip [#[0,0,1,0,1,8,1,8,1],#[0,4,1,0,1,8,1,8,1],#[0,4,1,0,1,8,1,8,1],#[0,0,1,0,1,8,1,8,1]]
theorem reject5 : OddDual.Rejects record.model rows5 := by
  apply OddDual.of_rows (data:=data5) prepared <;> decide +kernel


set_option maxRecDepth 100000
set_option maxHeartbeats 0

def data6 : List (List Block × Array Nat) := rows6.zip [#[7,7,6,7,6,9,6,9,6],#[5,5,6,5,6,9,6,9,6],#[7,4,6,7,6,9,6,9,6],#[5,4,6,5,6,9,6,9,6]]
theorem reject6 : OddDual.Rejects record.model rows6 := by
  apply OddDual.of_rows (data:=data6) prepared <;> decide +kernel


set_option maxRecDepth 100000
set_option maxHeartbeats 0

def data7 : List (List Block × Array Nat) := rows7.zip [#[7,4,6,7,6,9,6,9,6],#[5,4,6,5,6,9,6,9,6],#[7,7,6,7,6,9,6,9,6],#[5,5,6,5,6,9,6,9,6]]
theorem reject7 : OddDual.Rejects record.model rows7 := by
  apply OddDual.of_rows (data:=data7) prepared <;> decide +kernel


set_option maxRecDepth 100000
set_option maxHeartbeats 0

def data8 : List (List Block × Array Nat) := rows8.zip [#[0,0,1,0,1,9,1,9,1],#[0,4,1,0,1,9,1,9,1],#[0,4,1,0,1,9,1,9,1],#[0,0,1,0,1,9,1,9,1]]
theorem reject8 : OddDual.Rejects record.model rows8 := by
  apply OddDual.of_rows (data:=data8) prepared <;> decide +kernel


set_option maxRecDepth 100000
set_option maxHeartbeats 0

def data9 : List (List Block × Array Nat) := rows9.zip [#[10,10,6,10,6,10,6,10,6],#[1,1,6,1,6,1,6,1,6],#[10,10,1,10,1,10,1,10,1],#[1,1,1,1,1,1,1,1,1]]
theorem reject9 : OddDual.Rejects record.model rows9 := by
  apply OddDual.of_rows (data:=data9) prepared <;> decide +kernel


set_option maxRecDepth 100000
set_option maxHeartbeats 0

def data10 : List (List Block × Array Nat) := rows10.zip [#[6,6,6,6,6,6,6,6,6],#[6,6,6,6,6,6,6,6,6],#[1,1,1,1,1,1,1,1,1],#[10,10,1,10,1,10,1,10,1]]
theorem reject10 : OddDual.Rejects record.model rows10 := by
  apply OddDual.of_rows (data:=data10) prepared <;> decide +kernel


set_option maxRecDepth 100000
set_option maxHeartbeats 0

def data11 : List (List Block × Array Nat) := rows11.zip [#[6,6,6,6,6,6,6,6,6],#[6,6,6,6,6,6,6,6,6],#[10,10,6,10,6,10,6,10,6],#[1,1,6,1,6,1,6,1,6]]
theorem reject11 : OddDual.Rejects record.model rows11 := by
  apply OddDual.of_rows (data:=data11) prepared <;> decide +kernel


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
  · exact reject9
  · exact reject10
  · exact reject11
  · intro _ h; exact (List.not_mem_nil h).elim

end PolygonDissection.ExteriorPortWords.Search.Run2P0L11
#print axioms PolygonDissection.ExteriorPortWords.Search.Run2P0L11.excluded
