import PolygonDissection.ExteriorHeavyParts.S2P1L2Data
import PolygonDissection.ExteriorAllBans
import PolygonDissection.ExteriorPartitionRows
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS2P1L2.T186To231
open OddDual
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def c186 : List Block := [⟨992,1,125232⟩,⟨8194,2,208899⟩,⟨18453,1,1599⟩]
def c187 : List Block := [⟨1154,1,15171⟩,⟨2056,2,22028⟩,⟨24597,1,196671⟩]
def c188 : List Block := [⟨1154,1,15171⟩,⟨2112,2,26112⟩,⟨24597,1,196671⟩]
def c189 : List Block := [⟨1154,1,15171⟩,⟨24597,1,196671⟩,⟨35144,2,210636⟩]
def c192 : List Block := [⟨1184,1,2928⟩,⟨24597,1,196671⟩,⟨35082,2,222927⟩]
def c199 : List Block := [⟨2050,2,13827⟩,⟨24597,1,196671⟩,⟨34216,1,220092⟩]
def c202 : List Block := [⟨2080,2,1584⟩,⟨5122,1,16131⟩,⟨24597,1,196671⟩]
def c219 : List Block := [⟨5122,1,16131⟩,⟨8520,2,176332⟩,⟨18453,1,1599⟩]
def c220 : List Block := [⟨5122,1,16131⟩,⟨8520,2,176332⟩,⟨51221,1,165439⟩]
def c222 : List Block := [⟨5122,1,16131⟩,⟨18453,1,1599⟩,⟨41288,2,12492⟩]
def c223 : List Block := [⟨5122,1,16131⟩,⟨24597,1,196671⟩,⟨35144,2,210636⟩]
def c225 : List Block := [⟨5152,1,3888⟩,⟨8194,2,208899⟩,⟨18453,1,1599⟩]
def c227 : List Block := [⟨5152,1,3888⟩,⟨8256,2,221184⟩,⟨18453,1,1599⟩]
def c228 : List Block := [⟨5152,1,3888⟩,⟨8458,2,188623⟩,⟨18453,1,1599⟩]
def c229 : List Block := [⟨5152,1,3888⟩,⟨8458,2,188623⟩,⟨51221,1,165439⟩]
def c231 : List Block := [⟨5152,1,3888⟩,⟨18453,1,1599⟩,⟨32768,2,163840⟩]
def covers := [c186,c187,c188,c189,c192,c199,c202,c219,c220,c222,c223,c225,c227,c228,c229,c231]
private def nodes : Array Node := #[.dual ⟨#[0,0,0,0,0,0,0,0,0],16⟩,.dual ⟨#[-1,0,0,1,0,0,0,0,0],0⟩,.dual ⟨#[0,0,0,0,0,0,0,0,0],131075⟩,.dual ⟨#[1,-1,0,1,-1,0,-1,-1,-1],0⟩,.dual ⟨#[-1,1,0,1,-1,0,-1,-1,-1],0⟩,.pivot 15 [(⟨0,15,false⟩,3),(⟨1,15,true⟩,3),(⟨2,15,false⟩,4),(⟨3,15,true⟩,4)],.pivot 13 [(⟨8,13,true⟩,5),(⟨11,13,false⟩,5)],.dual ⟨#[0,0,0,0,0,0,0,0,0],64⟩,.dual ⟨#[0,-1,1,1,-1,1,-1,-1,-1],196652⟩,.dual ⟨#[0,0,-1,0,-1,1,1,0,0],0⟩]
private def rows : List (Job × Nat) := [((c186,(.cut 0)),0),((c187,(.cut 0)),1),((c188,(.cut 0)),1),((c189,(.cut 0)),1),((c192,(.cut 0)),0),((c199,(.cut 1)),2),((c199,(.cut 11)),6),((c199,(.cut 13)),7),((c199,(.cut 3)),7),((c199,(.cut 5)),6),((c199,(.cut 7)),7),((c199,(.cut 9)),7),((c199,.anchor),8),((c199,.half),1),((c202,(.cut 0)),1),((c219,(.cut 0)),6),((c220,(.cut 0)),6),((c222,(.cut 0)),6),((c223,(.cut 0)),1),((c225,(.cut 0)),9),((c227,(.cut 0)),9),((c228,(.cut 0)),9),((c229,(.cut 0)),9),((c231,(.cut 0)),9)]
private theorem checked : jobsCheck record.model nodes 4 rows=true := by decide +kernel
theorem rejects : Rejects record.model covers := rejects_shared checked (by decide +kernel)
def t186 : RejectedPartition record.model := ⟨c186,rejects _ (by decide +kernel)⟩
def t187 : RejectedPartition record.model := ⟨c187,rejects _ (by decide +kernel)⟩
def t188 : RejectedPartition record.model := ⟨c188,rejects _ (by decide +kernel)⟩
def t189 : RejectedPartition record.model := ⟨c189,rejects _ (by decide +kernel)⟩
def t192 : RejectedPartition record.model := ⟨c192,rejects _ (by decide +kernel)⟩
def t199 : RejectedPartition record.model := ⟨c199,rejects _ (by decide +kernel)⟩
def t202 : RejectedPartition record.model := ⟨c202,rejects _ (by decide +kernel)⟩
def t219 : RejectedPartition record.model := ⟨c219,rejects _ (by decide +kernel)⟩
def t220 : RejectedPartition record.model := ⟨c220,rejects _ (by decide +kernel)⟩
def t222 : RejectedPartition record.model := ⟨c222,rejects _ (by decide +kernel)⟩
def t223 : RejectedPartition record.model := ⟨c223,rejects _ (by decide +kernel)⟩
def t225 : RejectedPartition record.model := ⟨c225,rejects _ (by decide +kernel)⟩
def t227 : RejectedPartition record.model := ⟨c227,rejects _ (by decide +kernel)⟩
def t228 : RejectedPartition record.model := ⟨c228,rejects _ (by decide +kernel)⟩
def t229 : RejectedPartition record.model := ⟨c229,rejects _ (by decide +kernel)⟩
def t231 : RejectedPartition record.model := ⟨c231,rejects _ (by decide +kernel)⟩
end PolygonDissection.ExteriorPortWords.Search.HeavyS2P1L2.T186To231
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS2P1L2.T186To231.rejects
