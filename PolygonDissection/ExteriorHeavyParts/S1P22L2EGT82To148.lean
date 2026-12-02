import PolygonDissection.ExteriorHeavyParts.S1P22L2Data
import PolygonDissection.ExteriorAllBans
import PolygonDissection.ExteriorOddBan
import PolygonDissection.ExteriorPartitionRows
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS1P22L2.EGT82To148
open OddDual
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def c82 : List Block := [⟨8194,2,49155⟩,⟨18793,1,28061⟩,⟨33412,1,45958⟩]
def c83 : List Block := [⟨8194,2,49155⟩,⟨18793,1,28061⟩,⟨33924,1,46726⟩]
def c84 : List Block := [⟨8194,2,49155⟩,⟨18793,1,28061⟩,⟨37892,1,48646⟩]
def c85 : List Block := [⟨8208,2,49176⟩,⟨18473,1,3197⟩,⟨34242,1,55139⟩]
def c86 : List Block := [⟨8208,2,49176⟩,⟨18473,1,3197⟩,⟨34244,1,55142⟩]
def c87 : List Block := [⟨9110,1,45597⟩,⟨18473,1,3197⟩,⟨32768,2,40960⟩]
def c88 : List Block := [⟨9424,1,55032⟩,⟨16681,1,25085⟩,⟨34818,2,44035⟩]
def c89 : List Block := [⟨9682,1,46971⟩,⟨18473,1,3197⟩,⟨32768,2,40960⟩]
def c90 : List Block := [⟨10258,2,52251⟩,⟨16681,1,25085⟩,⟨33412,1,45958⟩]
def c91 : List Block := [⟨10258,2,52251⟩,⟨16681,1,25085⟩,⟨37892,1,48646⟩]
def c92 : List Block := [⟨10260,2,52254⟩,⟨16681,1,25085⟩,⟨33410,1,45955⟩]
def c93 : List Block := [⟨10260,2,52254⟩,⟨16681,1,25085⟩,⟨37890,1,48643⟩]
def c94 : List Block := [⟨13330,1,56859⟩,⟨16681,1,25085⟩,⟨34820,2,44038⟩]
def c95 : List Block := [⟨13332,1,56862⟩,⟨16681,1,25085⟩,⟨34818,2,44035⟩]
def c101 : List Block := [⟨642,1,4995⟩,⟨59437,1,27771⟩]
def c102 : List Block := [⟨656,1,5016⟩,⟨59435,1,27774⟩]
def c103 : List Block := [⟨656,1,5016⟩,⟨59437,1,27771⟩]
def c104 : List Block := [⟨914,1,29211⟩,⟨59437,1,27771⟩]
def c105 : List Block := [⟨916,1,29214⟩,⟨59435,1,27774⟩]
def c111 : List Block := [⟨5122,1,7683⟩,⟨24877,1,41467⟩]
def c112 : List Block := [⟨5122,1,7683⟩,⟨57645,1,507⟩]
def c113 : List Block := [⟨5136,1,7704⟩,⟨24875,1,41470⟩]
def c114 : List Block := [⟨5136,1,7704⟩,⟨24877,1,41467⟩]
def c115 : List Block := [⟨5136,1,7704⟩,⟨57643,1,510⟩]
def c116 : List Block := [⟨5136,1,7704⟩,⟨57645,1,507⟩]
def c117 : List Block := [⟨7186,1,4635⟩,⟨24877,1,41467⟩]
def c118 : List Block := [⟨7186,1,4635⟩,⟨57645,1,507⟩]
def c119 : List Block := [⟨7188,1,4638⟩,⟨24875,1,41470⟩]
def c120 : List Block := [⟨7188,1,4638⟩,⟨57643,1,510⟩]
def c121 : List Block := [⟨7248,1,4728⟩,⟨24875,1,41470⟩]
def c122 : List Block := [⟨7248,1,4728⟩,⟨57643,1,510⟩]
def c131 : List Block := [⟨8454,2,41349⟩,⟨18473,1,3197⟩]
def c138 : List Block := [⟨18473,1,3197⟩,⟨41222,2,389⟩]
def c141 : List Block := [⟨24875,1,41470⟩,⟨37892,1,48646⟩]
def c142 : List Block := [⟨24875,1,41470⟩,⟨37904,1,48664⟩]
def c143 : List Block := [⟨24875,1,41470⟩,⟨37952,1,48736⟩]
def c144 : List Block := [⟨24875,1,41470⟩,⟨39956,1,45598⟩]
def c145 : List Block := [⟨24875,1,41470⟩,⟨40004,1,45670⟩]
def c146 : List Block := [⟨24875,1,41470⟩,⟨40016,1,45688⟩]
def c148 : List Block := [⟨26939,1,44518⟩,⟨32768,2,40960⟩]
def covers := [c82,c83,c84,c85,c86,c87,c88,c89,c90,c91,c92,c93,c94,c95,c101,c102,c103,c104,c105,c111,c112,c113,c114,c115,c116,c117,c118,c119,c120,c121,c122,c131,c138,c141,c142,c143,c144,c145,c146,c148]
private def nodes : Array Node := #[.dual ⟨#[0,0,0,0,0,0,0,-1],256⟩,.pivot 7 [(⟨2,7,false⟩,0)],.palette #[11,13,15,11,4,11,11,10,11,12,10,11,12,13,14,15],.dual ⟨#[0,0,0,0,0,0,0,0],512⟩,.dual ⟨#[-1,-1,0,1,-1,1,1,-1],0⟩,.palette #[0,1,2,0,3,0,0,4,0,3,4,0,3,1,5,2],.pivot 7 [(⟨2,7,false⟩,4),(⟨7,10,false⟩,5)],.dual ⟨#[0,-1,0,1,-1,0,1,0],0⟩,.pivot 7 [(⟨3,7,true⟩,7),(⟨4,7,false⟩,7)],.dual ⟨#[0,0,0,0,0,0,0,-1],128⟩,.dual ⟨#[0,0,-1,0,0,1,0,0],0⟩,.dual ⟨#[0,0,0,0,0,0,0,0],8⟩,.dual ⟨#[1,0,-1,1,-1,1,-1,-1],1⟩,.dual ⟨#[1,-1,0,0,-1,0,1,-1],2⟩,.dual ⟨#[1,1,-1,-1,-1,-1,1,-1],0⟩,.dual ⟨#[1,-1,1,-1,-1,-1,1,-1],0⟩,.pivot 7 [(⟨3,7,true⟩,14),(⟨4,7,false⟩,14),(⟨5,7,true⟩,15),(⟨6,7,false⟩,15)],.dual ⟨#[0,0,-1,1,-1,0,1,0],0⟩,.pivot 7 [(⟨5,7,true⟩,17),(⟨6,7,false⟩,17)],.pivot 7 [(⟨0,7,true⟩,0)],.pivot 2 [(⟨2,4,false⟩,13),(⟨2,14,false⟩,18)],.dual ⟨#[0,0,0,0,0,0,0,0],1⟩,.pivot 10 [(⟨5,10,true⟩,10),(⟨6,10,false⟩,10)],.palette #[13,4,13,13,4,13,15,15,13,15,12,12,12,13,14,15],.palette #[13,4,13,13,4,13,9,9,13,9,12,12,12,13,14,13],.palette #[13,13,4,13,4,13,15,15,13,15,12,12,12,13,14,15],.palette #[13,13,4,13,4,13,9,9,13,9,12,12,12,13,14,13],.palette #[13,13,15,13,6,13,6,15,13,15,12,12,12,13,14,15],.palette #[13,13,9,13,6,13,6,9,13,9,12,12,12,13,14,13],.palette #[5,8,8,5,6,5,6,12,8,12,12,11,12,8,14,15],.palette #[3,8,8,3,12,11,12,15,8,15,12,11,12,8,14,15],.dual ⟨#[0,-1,0,0,0,1,0,0],0⟩,.pivot 3 [(⟨3,6,true⟩,30),(⟨3,11,false⟩,31)],.pivot 3 [(⟨3,6,true⟩,30),(⟨3,10,true⟩,31)],.pivot 4 [(⟨3,4,true⟩,22),(⟨4,10,false⟩,32),(⟨4,11,true⟩,33)],.palette #[3,13,13,3,12,11,12,15,13,15,12,11,12,13,14,15],.pivot 3 [(⟨3,6,true⟩,35),(⟨3,11,false⟩,31)],.pivot 3 [(⟨3,6,true⟩,35),(⟨3,10,true⟩,31)],.pivot 4 [(⟨3,4,true⟩,22),(⟨4,10,false⟩,36),(⟨4,11,true⟩,37)],.pivot 1 [(⟨1,14,false⟩,34),(⟨1,14,true⟩,38)],.palette #[5,13,13,5,6,5,6,12,13,12,12,11,12,13,14,13],.palette #[3,13,13,3,12,11,12,9,13,9,12,11,12,13,14,13],.pivot 3 [(⟨3,6,true⟩,41),(⟨3,11,false⟩,31)],.pivot 3 [(⟨3,6,true⟩,41),(⟨3,10,true⟩,31)],.pivot 4 [(⟨3,4,true⟩,22),(⟨4,10,false⟩,42),(⟨4,11,true⟩,43)],.palette #[13,13,15,13,11,13,11,11,13,11,12,11,12,13,14,15],.palette #[13,13,11,13,15,13,11,11,13,11,12,11,12,13,14,15],.palette #[13,13,11,13,11,13,15,11,13,11,12,11,12,13,14,15],.palette #[13,13,15,13,15,13,9,9,13,9,12,12,12,13,14,15],.palette #[13,13,15,13,9,13,15,9,13,9,12,12,12,13,14,15],.palette #[13,13,9,13,15,13,15,9,13,9,12,12,12,13,14,15],.dual ⟨#[0,0,0,0,-1,0,1,-1],25⟩]
private def rows : List (Job × Nat) := [((c82,(.cut 0)),1),((c83,(.cut 5)),2),((c83,.anchor),3),((c83,.half),6),((c84,(.cut 0)),8),((c85,(.cut 5)),9),((c85,.anchor),10),((c85,.half),11),((c86,(.cut 5)),9),((c86,.anchor),12),((c86,.half),11),((c87,(.cut 0)),13),((c88,(.cut 0)),16),((c89,(.cut 0)),9),((c90,(.cut 0)),1),((c91,(.cut 0)),18),((c92,(.cut 0)),19),((c93,(.cut 0)),20),((c94,(.cut 0)),13),((c95,(.cut 0)),13),((c101,(.cut 0)),21),((c102,(.cut 0)),11),((c103,(.cut 0)),11),((c104,(.cut 0)),22),((c105,(.cut 0)),22),((c111,(.cut 0)),21),((c112,(.cut 0)),21),((c113,(.cut 0)),11),((c114,(.cut 0)),11),((c115,(.cut 0)),11),((c116,(.cut 0)),11),((c117,(.cut 0)),23),((c118,(.cut 0)),24),((c119,(.cut 0)),25),((c120,(.cut 0)),26),((c121,(.cut 0)),27),((c122,(.cut 0)),28),((c131,(.cut 5)),29),((c131,.anchor),39),((c131,.half),21),((c138,(.cut 5)),40),((c138,.anchor),44),((c138,.half),21),((c141,(.cut 0)),45),((c142,(.cut 0)),46),((c143,(.cut 0)),47),((c144,(.cut 0)),48),((c145,(.cut 0)),49),((c146,(.cut 0)),50),((c148,(.cut 0)),51)]
private theorem checked : jobsCheck record.model nodes 4 rows=true := by decide +kernel
theorem rejects : Rejects record.model covers := rejects_even checked (by decide +kernel)
def t82 : RejectedPartition record.model := ⟨c82,rejects _ (by decide +kernel)⟩
def t83 : RejectedPartition record.model := ⟨c83,rejects _ (by decide +kernel)⟩
def t84 : RejectedPartition record.model := ⟨c84,rejects _ (by decide +kernel)⟩
def t85 : RejectedPartition record.model := ⟨c85,rejects _ (by decide +kernel)⟩
def t86 : RejectedPartition record.model := ⟨c86,rejects _ (by decide +kernel)⟩
def t87 : RejectedPartition record.model := ⟨c87,rejects _ (by decide +kernel)⟩
def t88 : RejectedPartition record.model := ⟨c88,rejects _ (by decide +kernel)⟩
def t89 : RejectedPartition record.model := ⟨c89,rejects _ (by decide +kernel)⟩
def t90 : RejectedPartition record.model := ⟨c90,rejects _ (by decide +kernel)⟩
def t91 : RejectedPartition record.model := ⟨c91,rejects _ (by decide +kernel)⟩
def t92 : RejectedPartition record.model := ⟨c92,rejects _ (by decide +kernel)⟩
def t93 : RejectedPartition record.model := ⟨c93,rejects _ (by decide +kernel)⟩
def t94 : RejectedPartition record.model := ⟨c94,rejects _ (by decide +kernel)⟩
def t95 : RejectedPartition record.model := ⟨c95,rejects _ (by decide +kernel)⟩
def t101 : RejectedPartition record.model := ⟨c101,rejects _ (by decide +kernel)⟩
def t102 : RejectedPartition record.model := ⟨c102,rejects _ (by decide +kernel)⟩
def t103 : RejectedPartition record.model := ⟨c103,rejects _ (by decide +kernel)⟩
def t104 : RejectedPartition record.model := ⟨c104,rejects _ (by decide +kernel)⟩
def t105 : RejectedPartition record.model := ⟨c105,rejects _ (by decide +kernel)⟩
def t111 : RejectedPartition record.model := ⟨c111,rejects _ (by decide +kernel)⟩
def t112 : RejectedPartition record.model := ⟨c112,rejects _ (by decide +kernel)⟩
def t113 : RejectedPartition record.model := ⟨c113,rejects _ (by decide +kernel)⟩
def t114 : RejectedPartition record.model := ⟨c114,rejects _ (by decide +kernel)⟩
def t115 : RejectedPartition record.model := ⟨c115,rejects _ (by decide +kernel)⟩
def t116 : RejectedPartition record.model := ⟨c116,rejects _ (by decide +kernel)⟩
def t117 : RejectedPartition record.model := ⟨c117,rejects _ (by decide +kernel)⟩
def t118 : RejectedPartition record.model := ⟨c118,rejects _ (by decide +kernel)⟩
def t119 : RejectedPartition record.model := ⟨c119,rejects _ (by decide +kernel)⟩
def t120 : RejectedPartition record.model := ⟨c120,rejects _ (by decide +kernel)⟩
def t121 : RejectedPartition record.model := ⟨c121,rejects _ (by decide +kernel)⟩
def t122 : RejectedPartition record.model := ⟨c122,rejects _ (by decide +kernel)⟩
def t131 : RejectedPartition record.model := ⟨c131,rejects _ (by decide +kernel)⟩
def t138 : RejectedPartition record.model := ⟨c138,rejects _ (by decide +kernel)⟩
def t141 : RejectedPartition record.model := ⟨c141,rejects _ (by decide +kernel)⟩
def t142 : RejectedPartition record.model := ⟨c142,rejects _ (by decide +kernel)⟩
def t143 : RejectedPartition record.model := ⟨c143,rejects _ (by decide +kernel)⟩
def t144 : RejectedPartition record.model := ⟨c144,rejects _ (by decide +kernel)⟩
def t145 : RejectedPartition record.model := ⟨c145,rejects _ (by decide +kernel)⟩
def t146 : RejectedPartition record.model := ⟨c146,rejects _ (by decide +kernel)⟩
def t148 : RejectedPartition record.model := ⟨c148,rejects _ (by decide +kernel)⟩
end PolygonDissection.ExteriorPortWords.Search.HeavyS1P22L2.EGT82To148
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS1P22L2.EGT82To148.rejects
