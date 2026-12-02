import PolygonDissection.ExteriorHeavyParts.S1P24L6Data
import PolygonDissection.ExteriorAllBans
import PolygonDissection.ExteriorOddBan
import PolygonDissection.ExteriorPartitionRows
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS1P24L6.EGT85To143
open OddDual
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def c85 : List Block := [⟨5136,1,7704⟩,⟨8516,2,49638⟩,⟨18473,1,27773⟩]
def c86 : List Block := [⟨5136,1,7704⟩,⟨10345,1,52253⟩,⟨16642,2,24963⟩]
def c87 : List Block := [⟨5136,1,7704⟩,⟨10345,1,52253⟩,⟨16644,2,24966⟩]
def c88 : List Block := [⟨5136,1,7704⟩,⟨16642,2,24963⟩,⟨43053,1,27771⟩]
def c89 : List Block := [⟨5136,1,7704⟩,⟨16704,2,25056⟩,⟨43051,1,27774⟩]
def c90 : List Block := [⟨5136,1,7704⟩,⟨16704,2,25056⟩,⟨43053,1,27771⟩]
def c91 : List Block := [⟨5136,1,7704⟩,⟨18473,1,27773⟩,⟨41222,2,24965⟩]
def c92 : List Block := [⟨8194,2,49155⟩,⟨17028,1,29574⟩,⟨34857,1,44157⟩]
def c93 : List Block := [⟨8194,2,49155⟩,⟨17028,1,29574⟩,⟨35129,1,44517⟩]
def c94 : List Block := [⟨8194,2,49155⟩,⟨17028,1,29574⟩,⟨35177,1,44445⟩]
def c95 : List Block := [⟨8194,2,49155⟩,⟨17300,1,29214⟩,⟨34857,1,44157⟩]
def c96 : List Block := [⟨8194,2,49155⟩,⟨17348,1,29286⟩,⟨34857,1,44157⟩]
def c97 : List Block := [⟨8194,2,49155⟩,⟨17540,1,30342⟩,⟨35129,1,44517⟩]
def c98 : List Block := [⟨8194,2,49155⟩,⟨17540,1,30342⟩,⟨35177,1,44445⟩]
def c99 : List Block := [⟨8194,2,49155⟩,⟨18745,1,28133⟩,⟨37892,1,48646⟩]
def c100 : List Block := [⟨8194,2,49155⟩,⟨18793,1,28061⟩,⟨37892,1,48646⟩]
def c101 : List Block := [⟨8466,2,49563⟩,⟨17600,1,30432⟩,⟨34857,1,44157⟩]
def c102 : List Block := [⟨8468,2,49566⟩,⟨17600,1,30432⟩,⟨34857,1,44157⟩]
def c103 : List Block := [⟨8850,1,54171⟩,⟨16644,2,24966⟩,⟨34857,1,44157⟩]
def c104 : List Block := [⟨8852,1,54174⟩,⟨16642,2,24963⟩,⟨34857,1,44157⟩]
def c105 : List Block := [⟨9424,1,55032⟩,⟨16642,2,24963⟩,⟨34857,1,44157⟩]
def c106 : List Block := [⟨10297,1,52325⟩,⟨16642,2,24963⟩,⟨33984,1,46816⟩]
def c107 : List Block := [⟨10297,1,52325⟩,⟨16644,2,24966⟩,⟨33984,1,46816⟩]
def c109 : List Block := [⟨258,2,387⟩,⟨59437,1,3195⟩]
def c111 : List Block := [⟨272,2,408⟩,⟨10345,1,52253⟩]
def c121 : List Block := [⟨2089,1,3197⟩,⟨57606,2,389⟩]
def c122 : List Block := [⟨2361,1,3557⟩,⟨8256,2,49248⟩]
def c137 : List Block := [⟨16384,2,24576⟩,⟨43323,1,28134⟩]
def c138 : List Block := [⟨16384,2,24576⟩,⟨43325,1,28131⟩]
def c143 : List Block := [⟨21520,1,32280⟩,⟨41222,2,24965⟩]
def covers := [c85,c86,c87,c88,c89,c90,c91,c92,c93,c94,c95,c96,c97,c98,c99,c100,c101,c102,c103,c104,c105,c106,c107,c109,c111,c121,c122,c137,c138,c143]
private def nodes : Array Node := #[.dual ⟨#[0,-1,0,0,0,1,0,0],0⟩,.palette #[15,13,14,15,12,15,12,9,12,9,12,15,12,13,14,15],.dual ⟨#[0,0,-1,0,0,1,0,0],0⟩,.pivot 10 [(⟨5,10,true⟩,2),(⟨6,10,false⟩,2)],.pivot 7 [(⟨2,7,false⟩,3),(⟨7,13,false⟩,3)],.pivot 10 [(⟨3,10,true⟩,0),(⟨4,10,false⟩,0)],.pivot 7 [(⟨2,7,false⟩,5),(⟨7,13,false⟩,5)],.palette #[15,13,14,15,14,15,12,9,9,9,12,15,12,13,14,15],.palette #[15,13,14,15,12,15,14,9,9,9,12,15,12,13,14,15],.palette #[15,13,14,15,15,15,6,10,11,12,10,11,12,13,14,15],.dual ⟨#[-1,0,-1,1,-1,1,1,-1],0⟩,.palette #[0,1,2,0,0,0,3,4,0,3,4,0,3,1,2,0],.pivot 2 [(⟨2,7,false⟩,10),(⟨2,10,false⟩,10),(⟨2,13,false⟩,11)],.palette #[15,13,14,15,4,15,15,10,11,12,10,11,12,13,14,15],.dual ⟨#[0,0,0,0,0,0,0,0],32⟩,.dual ⟨#[-1,-1,0,1,-1,1,1,-1],0⟩,.palette #[0,1,2,0,3,0,0,4,0,3,4,0,3,1,2,0],.pivot 2 [(⟨2,7,false⟩,15),(⟨2,10,false⟩,15),(⟨2,13,false⟩,16)],.dual ⟨#[0,0,-1,1,-1,0,1,0],0⟩,.pivot 7 [(⟨5,7,true⟩,18),(⟨6,7,false⟩,18)],.dual ⟨#[0,-1,0,1,-1,0,1,0],0⟩,.pivot 7 [(⟨3,7,true⟩,20),(⟨4,7,false⟩,20)],.palette #[15,13,2,15,13,15,14,7,8,12,7,11,12,13,14,15],.dual ⟨#[0,0,0,0,0,0,0,0],512⟩,.dual ⟨#[1,-1,1,-1,-1,-1,1,-1],0⟩,.pivot 5 [(⟨5,10,true⟩,24),(⟨5,13,true⟩,24)],.palette #[15,1,13,15,13,15,14,7,8,12,7,11,12,13,14,15],.palette #[0,1,2,3,2,3,4,4,2,1,4,0,1,2,4,3],.pivot 5 [(⟨5,10,true⟩,24),(⟨5,13,true⟩,27)],.dual ⟨#[1,-1,0,0,-1,0,1,-1],2⟩,.palette #[0,1,2,3,4,0,4,4,1,2,4,3,2,4,1,0],.dual ⟨#[1,1,-1,-1,-1,-1,1,-1],0⟩,.palette #[0,1,2,0,3,0,3,4,1,2,4,0,2,4,1,0],.pivot 10 [(⟨3,10,true⟩,30),(⟨4,10,false⟩,31),(⟨5,10,true⟩,24),(⟨6,10,false⟩,24),(⟨10,15,true⟩,32)],.palette #[13,1,13,13,6,13,6,12,8,12,12,11,12,13,13,13],.palette #[13,1,13,13,12,11,12,9,8,9,12,11,12,13,13,13],.pivot 3 [(⟨3,6,true⟩,35),(⟨3,11,false⟩,0)],.pivot 3 [(⟨3,6,true⟩,35),(⟨3,10,true⟩,0)],.pivot 4 [(⟨3,4,true⟩,3),(⟨4,10,false⟩,36),(⟨4,11,true⟩,37)],.palette #[0,1,2,0,3,0,3,4,5,2,1,0,2,5,4,2],.palette #[0,1,2,0,3,0,3,1,4,5,1,0,2,4,1,5],.pivot 1 [(⟨1,9,true⟩,39),(⟨1,12,true⟩,40),(⟨1,13,false⟩,24)],.palette #[13,15,15,13,4,13,13,12,8,12,12,11,12,13,15,15],.palette #[5,13,13,5,6,5,6,12,8,12,12,11,12,13,13,13],.palette #[3,13,13,3,12,11,12,9,8,9,12,11,12,13,13,13],.pivot 3 [(⟨3,6,true⟩,44),(⟨3,11,false⟩,0)],.pivot 3 [(⟨3,6,true⟩,44),(⟨3,10,true⟩,0)],.pivot 4 [(⟨3,4,true⟩,3),(⟨4,10,false⟩,45),(⟨4,11,true⟩,46)],.palette #[0,1,2,3,1,0,4,1,5,1,2,3,2,1,3,2],.palette #[0,1,2,0,3,0,4,1,5,1,2,0,2,1,0,2],.pivot 0 [(⟨0,4,true⟩,48),(⟨0,14,true⟩,49)],.palette #[5,15,15,5,5,5,6,12,11,12,12,11,12,13,15,15],.dual ⟨#[0,0,0,0,-1,0,1,-1],25⟩,.dual ⟨#[0,0,0,0,-1,0,1,-1],28⟩,.palette #[11,13,13,11,12,11,11,11,13,11,12,11,12,13,14,13]]
private def rows : List (Job × Nat) := [((c85,(.cut 0)),0),((c86,(.cut 0)),0),((c87,(.cut 0)),0),((c88,(.cut 0)),0),((c89,(.cut 0)),0),((c90,(.cut 0)),0),((c91,(.cut 0)),0),((c92,(.cut 0)),1),((c93,(.cut 0)),4),((c94,(.cut 0)),6),((c95,(.cut 0)),7),((c96,(.cut 0)),8),((c97,(.cut 5)),9),((c97,.anchor),0),((c97,.half),12),((c98,(.cut 5)),13),((c98,.anchor),14),((c98,.half),17),((c99,(.cut 0)),19),((c100,(.cut 0)),21),((c101,(.cut 5)),22),((c101,.anchor),23),((c101,.half),25),((c102,(.cut 5)),26),((c102,.anchor),23),((c102,.half),28),((c103,(.cut 0)),29),((c104,(.cut 0)),29),((c105,(.cut 0)),33),((c106,(.cut 0)),10),((c107,(.cut 0)),10),((c109,(.cut 5)),34),((c109,.anchor),38),((c109,.half),41),((c111,(.cut 5)),42),((c111,.anchor),14),((c111,.half),0),((c121,(.cut 5)),43),((c121,.anchor),47),((c121,.half),50),((c122,(.cut 5)),51),((c122,.anchor),0),((c122,.half),14),((c137,(.cut 0)),52),((c138,(.cut 0)),53),((c143,(.cut 0)),54)]
private theorem checked : jobsCheck record.model nodes 4 rows=true := by decide +kernel
theorem rejects : Rejects record.model covers := rejects_even checked (by decide +kernel)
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
def t109 : RejectedPartition record.model := ⟨c109,rejects _ (by decide +kernel)⟩
def t111 : RejectedPartition record.model := ⟨c111,rejects _ (by decide +kernel)⟩
def t121 : RejectedPartition record.model := ⟨c121,rejects _ (by decide +kernel)⟩
def t122 : RejectedPartition record.model := ⟨c122,rejects _ (by decide +kernel)⟩
def t137 : RejectedPartition record.model := ⟨c137,rejects _ (by decide +kernel)⟩
def t138 : RejectedPartition record.model := ⟨c138,rejects _ (by decide +kernel)⟩
def t143 : RejectedPartition record.model := ⟨c143,rejects _ (by decide +kernel)⟩
end PolygonDissection.ExteriorPortWords.Search.HeavyS1P24L6.EGT85To143
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS1P24L6.EGT85To143.rejects
