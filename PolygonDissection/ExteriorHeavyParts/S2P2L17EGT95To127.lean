import PolygonDissection.ExteriorHeavyParts.S2P2L17Data
import PolygonDissection.ExteriorAllBans
import PolygonDissection.ExteriorOddBan
import PolygonDissection.ExteriorPartitionRows
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS2P2L17.EGT95To127
open OddDual
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def c95 : List Block := [⟨2069,1,99903⟩,⟨16384,2,20480⟩,⟨33928,1,166732⟩]
def c96 : List Block := [⟨2069,1,99903⟩,⟨16384,2,20480⟩,⟨34242,1,187267⟩]
def c97 : List Block := [⟨2069,1,99903⟩,⟨16384,2,20480⟩,⟨34600,1,164476⟩]
def c98 : List Block := [⟨2069,1,99903⟩,⟨16384,2,20480⟩,⟨41666,1,121283⟩]
def c99 : List Block := [⟨2069,1,99903⟩,⟨16384,2,20480⟩,⟨41930,1,121103⟩]
def c100 : List Block := [⟨2069,1,99903⟩,⟨16648,2,20684⟩,⟨33922,1,179011⟩]
def c101 : List Block := [⟨2069,1,99903⟩,⟨16648,2,20684⟩,⟨41666,1,121283⟩]
def c102 : List Block := [⟨2069,1,99903⟩,⟨16648,2,20684⟩,⟨46146,1,122627⟩]
def c103 : List Block := [⟨2069,1,99903⟩,⟨17032,1,22988⟩,⟨41282,2,118979⟩]
def c104 : List Block := [⟨2327,1,112380⟩,⟨5128,1,3852⟩,⟨24608,2,217136⟩]
def c105 : List Block := [⟨2327,1,112380⟩,⟨8256,2,221184⟩,⟨49800,1,186828⟩]
def c106 : List Block := [⟨2327,1,112380⟩,⟨8256,2,221184⟩,⟨50312,1,187212⟩]
def c107 : List Block := [⟨2327,1,112380⟩,⟨8904,1,223692⟩,⟨49152,2,184320⟩]
def c108 : List Block := [⟨2327,1,112380⟩,⟨9416,1,224076⟩,⟨49152,2,184320⟩]
def c109 : List Block := [⟨2333,1,100083⟩,⟨5184,1,28416⟩,⟨57346,2,122883⟩]
def c110 : List Block := [⟨2333,1,100083⟩,⟨16384,2,20480⟩,⟨41666,1,121283⟩]
def c111 : List Block := [⟨2333,1,100083⟩,⟨16384,2,20480⟩,⟨42178,1,121667⟩]
def c112 : List Block := [⟨2333,1,100083⟩,⟨16384,2,20480⟩,⟨46146,1,122627⟩]
def c113 : List Block := [⟨2389,1,124671⟩,⟨8194,2,208899⟩,⟨49152,2,184320⟩]
def c114 : List Block := [⟨2389,1,124671⟩,⟨8194,2,208899⟩,⟨49800,1,186828⟩]
def c115 : List Block := [⟨2389,1,124671⟩,⟨8194,2,208899⟩,⟨50312,1,187212⟩]
def c116 : List Block := [⟨2389,1,124671⟩,⟨8194,2,208899⟩,⟨54280,1,188172⟩]
def c117 : List Block := [⟨2389,1,124671⟩,⟨24584,2,217100⟩,⟨33410,1,178627⟩]
def c119 : List Block := [⟨2389,1,124671⟩,⟨24584,2,217100⟩,⟨37890,1,179971⟩]
def c120 : List Block := [⟨5122,1,16131⟩,⟨8200,2,196620⟩,⟨51541,1,210687⟩]
def c121 : List Block := [⟨5122,1,16131⟩,⟨26973,1,177907⟩,⟨32768,2,163840⟩]
def c122 : List Block := [⟨5128,1,3852⟩,⟨8224,2,196656⟩,⟨51479,1,222972⟩]
def c123 : List Block := [⟨5128,1,3852⟩,⟨8482,2,209139⟩,⟨18453,1,120383⟩]
def c124 : List Block := [⟨5128,1,3852⟩,⟨8544,2,221424⟩,⟨18453,1,120383⟩]
def c125 : List Block := [⟨8194,2,208899⟩,⟨18453,1,120383⟩,⟨33472,1,190912⟩]
def c126 : List Block := [⟨8194,2,208899⟩,⟨18453,1,120383⟩,⟨33736,1,190732⟩]
def c127 : List Block := [⟨8194,2,208899⟩,⟨18717,1,120563⟩,⟨33472,1,190912⟩]
def covers := [c95,c96,c97,c98,c99,c100,c101,c102,c103,c104,c105,c106,c107,c108,c109,c110,c111,c112,c113,c114,c115,c116,c117,c119,c120,c121,c122,c123,c124,c125,c126,c127]
private def nodes : Array Node := #[.dual ⟨#[0,0,0,0,0,0,0,-1,0],128⟩,.dual ⟨#[0,0,0,0,0,0,0,-1,0],64⟩,.dual ⟨#[0,0,0,0,0,0,-1,-1,0],0⟩,.palette #[11,13,11,12,11,12,13,9,12,9,12,11,12,13,14,13],.dual ⟨#[0,0,0,0,-1,0,1,-1,0],8192⟩,.dual ⟨#[0,0,0,0,0,0,0,0,0],1⟩,.dual ⟨#[0,0,0,0,0,0,0,0,0],1024⟩,.dual ⟨#[-1,0,0,0,0,1,0,0,0],0⟩,.dual ⟨#[1,0,-1,1,-1,1,-1,-1,-1],32771⟩,.pivot 10 [(⟨4,10,false⟩,8),(⟨5,10,true⟩,8)],.pivot 8 [(⟨8,13,false⟩,9),(⟨8,17,true⟩,9)],.dual ⟨#[0,0,0,0,0,0,0,0,0],4⟩,.dual ⟨#[0,0,-1,0,-1,1,1,0,0],0⟩,.pivot 9 [(⟨4,9,true⟩,12),(⟨5,9,false⟩,12)],.dual ⟨#[0,-1,0,0,-1,1,1,0,0],0⟩,.palette #[11,11,11,15,11,5,13,10,11,12,10,11,12,13,15,15],.palette #[11,11,11,10,11,12,13,10,11,12,10,11,12,13,15,15],.palette #[0,0,0,1,0,2,3,1,0,2,1,0,2,3,4,4],.dual ⟨#[0,-1,-1,1,-1,1,1,-1,1],0⟩,.pivot 9 [(⟨3,9,false⟩,17),(⟨9,12,true⟩,18)],.dual ⟨#[0,-1,-1,1,-1,1,1,1,-1],0⟩,.pivot 3 [(⟨3,6,false⟩,17),(⟨3,12,true⟩,20),(⟨3,15,true⟩,18)],.palette #[0,0,0,1,0,2,3,4,0,2,4,0,2,3,1,1],.pivot 9 [(⟨3,9,false⟩,20),(⟨6,9,false⟩,22)],.pivot 3 [(⟨3,6,false⟩,18),(⟨3,9,false⟩,18),(⟨3,12,true⟩,22)],.pivot 2 [(⟨2,6,true⟩,19),(⟨2,9,true⟩,21),(⟨2,12,false⟩,23),(⟨2,15,false⟩,24)],.palette #[11,11,11,13,11,5,13,10,11,12,10,11,12,13,15,15],.pivot 9 [(⟨3,9,false⟩,17),(⟨9,13,false⟩,20)],.pivot 3 [(⟨3,6,false⟩,17),(⟨3,13,false⟩,18),(⟨3,16,false⟩,20)],.palette #[0,0,0,1,0,2,1,3,0,2,3,0,2,1,4,4],.pivot 9 [(⟨3,9,false⟩,18),(⟨6,9,false⟩,29)],.pivot 3 [(⟨3,6,false⟩,20),(⟨3,9,false⟩,20),(⟨3,13,false⟩,29)],.pivot 2 [(⟨2,6,true⟩,27),(⟨2,9,true⟩,28),(⟨2,13,true⟩,30),(⟨2,16,true⟩,31)],.dual ⟨#[0,0,0,0,-1,0,1,-1,-1],8192⟩,.palette #[11,13,11,15,11,5,11,10,11,12,10,11,12,13,15,15],.dual ⟨#[0,0,0,0,0,0,0,0,0],256⟩,.dual ⟨#[-1,1,0,0,-1,0,1,-1,-1],8⟩,.dual ⟨#[-1,1,0,0,-1,0,1,-1,-1],4⟩,.dual ⟨#[-1,-1,-1,1,-1,1,1,-1,-1],0⟩,.palette #[0,1,0,2,0,3,0,2,0,3,2,0,3,1,4,4],.pivot 15 [(⟨2,15,false⟩,36),(⟨3,15,true⟩,37),(⟨6,15,true⟩,38),(⟨14,15,true⟩,39)],.dual ⟨#[0,0,-1,1,-1,0,1,0,0],0⟩,.pivot 6 [(⟨4,6,true⟩,41),(⟨5,6,false⟩,41)],.palette #[14,13,14,12,14,12,15,9,12,9,12,14,12,13,14,15],.palette #[14,13,14,15,14,12,15,9,9,9,12,14,12,13,14,15],.pivot 6 [(⟨6,14,true⟩,13),(⟨6,15,true⟩,13)]]
private def rows : List (Job × Nat) := [((c95,(.cut 0)),0),((c96,(.cut 0)),1),((c97,(.cut 0)),2),((c98,(.cut 0)),3),((c99,(.cut 0)),4),((c100,(.cut 1)),5),((c100,(.cut 13)),6),((c100,(.cut 3)),7),((c100,.anchor),10),((c100,.half),11),((c101,(.cut 0)),13),((c102,(.cut 0)),4),((c103,(.cut 0)),14),((c104,(.cut 0)),14),((c105,(.cut 0)),13),((c106,(.cut 1)),14),((c106,(.cut 13)),15),((c106,(.cut 3)),16),((c106,.anchor),5),((c106,.half),25),((c107,(.cut 0)),13),((c108,(.cut 1)),14),((c108,(.cut 13)),26),((c108,(.cut 3)),16),((c108,.anchor),5),((c108,.half),32),((c109,(.cut 0)),6),((c110,(.cut 0)),4),((c111,(.cut 0)),4),((c112,(.cut 0)),4),((c113,(.cut 0)),33),((c114,(.cut 0)),13),((c115,(.cut 1)),14),((c115,(.cut 13)),34),((c115,(.cut 3)),33),((c115,.anchor),35),((c115,.half),40),((c116,(.cut 0)),42),((c117,(.cut 0)),13),((c119,(.cut 0)),42),((c120,(.cut 0)),7),((c121,(.cut 0)),7),((c122,(.cut 0)),14),((c123,(.cut 0)),14),((c124,(.cut 0)),14),((c125,(.cut 0)),43),((c126,(.cut 0)),44),((c127,(.cut 0)),45)]
private theorem checked : jobsCheck record.model nodes 4 rows=true := by decide +kernel
theorem rejects : Rejects record.model covers := rejects_even checked (by decide +kernel)
def t95 : RejectedPartition record.model := ⟨c95,rejects _ (by decide +kernel)⟩
def t96 : RejectedPartition record.model := ⟨c96,rejects _ (by decide +kernel)⟩
def t97 : RejectedPartition record.model := ⟨c97,rejects _ (by decide +kernel)⟩
def t98 : RejectedPartition record.model := ⟨c98,rejects _ (by decide +kernel)⟩
def t99 : RejectedPartition record.model := ⟨c99,rejects _ (by decide +kernel)⟩
def t100 : RejectedPartition record.model := ⟨c100,rejects _ (by decide +kernel)⟩
def t101 : RejectedPartition record.model := ⟨c101,rejects _ (by decide +kernel)⟩
def t102 : RejectedPartition record.model := ⟨c102,rejects _ (by decide +kernel)⟩
def t103 : RejectedPartition record.model := ⟨c103,rejects _ (by decide +kernel)⟩
def t104 : RejectedPartition record.model := ⟨c104,rejects _ (by decide +kernel)⟩
def t105 : RejectedPartition record.model := ⟨c105,rejects _ (by decide +kernel)⟩
def t106 : RejectedPartition record.model := ⟨c106,rejects _ (by decide +kernel)⟩
def t107 : RejectedPartition record.model := ⟨c107,rejects _ (by decide +kernel)⟩
def t108 : RejectedPartition record.model := ⟨c108,rejects _ (by decide +kernel)⟩
def t109 : RejectedPartition record.model := ⟨c109,rejects _ (by decide +kernel)⟩
def t110 : RejectedPartition record.model := ⟨c110,rejects _ (by decide +kernel)⟩
def t111 : RejectedPartition record.model := ⟨c111,rejects _ (by decide +kernel)⟩
def t112 : RejectedPartition record.model := ⟨c112,rejects _ (by decide +kernel)⟩
def t113 : RejectedPartition record.model := ⟨c113,rejects _ (by decide +kernel)⟩
def t114 : RejectedPartition record.model := ⟨c114,rejects _ (by decide +kernel)⟩
def t115 : RejectedPartition record.model := ⟨c115,rejects _ (by decide +kernel)⟩
def t116 : RejectedPartition record.model := ⟨c116,rejects _ (by decide +kernel)⟩
def t117 : RejectedPartition record.model := ⟨c117,rejects _ (by decide +kernel)⟩
def t119 : RejectedPartition record.model := ⟨c119,rejects _ (by decide +kernel)⟩
def t120 : RejectedPartition record.model := ⟨c120,rejects _ (by decide +kernel)⟩
def t121 : RejectedPartition record.model := ⟨c121,rejects _ (by decide +kernel)⟩
def t122 : RejectedPartition record.model := ⟨c122,rejects _ (by decide +kernel)⟩
def t123 : RejectedPartition record.model := ⟨c123,rejects _ (by decide +kernel)⟩
def t124 : RejectedPartition record.model := ⟨c124,rejects _ (by decide +kernel)⟩
def t125 : RejectedPartition record.model := ⟨c125,rejects _ (by decide +kernel)⟩
def t126 : RejectedPartition record.model := ⟨c126,rejects _ (by decide +kernel)⟩
def t127 : RejectedPartition record.model := ⟨c127,rejects _ (by decide +kernel)⟩
end PolygonDissection.ExteriorPortWords.Search.HeavyS2P2L17.EGT95To127
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS2P2L17.EGT95To127.rejects
