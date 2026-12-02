import PolygonDissection.ExteriorHeavyParts.S2P2L6Data
import PolygonDissection.ExteriorAllBans
import PolygonDissection.ExteriorOddBan
import PolygonDissection.ExteriorPartitionRows
import PolygonDissection.ExteriorGroupedJobs
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS2P2L6.ZEGT103To154
open OddDual
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def c103 : List Block := [⟨5152,1,3888⟩,⟨8194,2,208899⟩,⟨18717,1,120563⟩]
def c104 : List Block := [⟨5152,1,3888⟩,⟨10263,1,210492⟩,⟨16648,2,118988⟩]
def c105 : List Block := [⟨5152,1,3888⟩,⟨10325,1,222783⟩,⟨16642,2,110787⟩]
def c106 : List Block := [⟨8194,2,208899⟩,⟨17032,1,121292⟩,⟨35157,1,190207⟩]
def c107 : List Block := [⟨8194,2,208899⟩,⟨17544,1,121676⟩,⟨35157,1,190207⟩]
def c108 : List Block := [⟨8194,2,208899⟩,⟨18773,1,124671⟩,⟨37896,1,188172⟩]
def c109 : List Block := [⟨8256,2,221184⟩,⟨17026,1,113091⟩,⟨35101,1,186099⟩]
def c111 : List Block := [⟨8256,2,221184⟩,⟨18711,1,112380⟩,⟨37896,1,188172⟩]
def c112 : List Block := [⟨10263,1,210492⟩,⟨16648,2,118988⟩,⟨33952,1,166768⟩]
def c113 : List Block := [⟨10263,1,210492⟩,⟨16704,2,123072⟩,⟨33416,1,186828⟩]
def c114 : List Block := [⟨10263,1,210492⟩,⟨16704,2,123072⟩,⟨37896,1,188172⟩]
def c115 : List Block := [⟨10325,1,222783⟩,⟨16642,2,110787⟩,⟨33952,1,166768⟩]
def c117 : List Block := [⟨258,2,12483⟩,⟨10293,1,198159⟩]
def c129 : List Block := [⟨2069,1,1599⟩,⟨8482,2,209139⟩]
def c130 : List Block := [⟨2069,1,1599⟩,⟨8544,2,221424⟩]
def c133 : List Block := [⟨2069,1,1599⟩,⟨16672,2,98544⟩]
def c135 : List Block := [⟨2069,1,1599⟩,⟨24842,2,188623⟩]
def c137 : List Block := [⟨2069,1,1599⟩,⟨57610,2,24783⟩]
def c152 : List Block := [⟨16384,2,98304⟩,⟨43295,1,124656⟩]
def c154 : List Block := [⟨18453,1,99903⟩,⟨41226,2,123087⟩]
def covers := [c103,c104,c105,c106,c107,c108,c109,c111,c112,c113,c114,c115,c117,c129,c130,c133,c135,c137,c152,c154]
private def nodes : Array Node := #[.dual ⟨#[0,0,-1,0,-1,1,1,0,0],0⟩,.pivot 9 [(⟨4,9,true⟩,0),(⟨5,9,false⟩,0)],.dual ⟨#[0,0,0,0,0,0,0,0,0],4⟩,.palette #[15,13,15,14,15,5,15,10,11,12,10,11,12,13,14,15],.dual ⟨#[0,0,0,0,0,0,0,-1,-1],8192⟩,.dual ⟨#[0,0,0,0,0,0,0,0,0],256⟩,.dual ⟨#[-1,1,0,0,-1,0,1,-1,-1],8⟩,.dual ⟨#[-1,1,0,0,-1,0,1,-1,-1],4⟩,.dual ⟨#[-1,-1,-1,1,-1,1,1,-1,-1],0⟩,.pivot 15 [(⟨2,15,true⟩,6),(⟨3,15,false⟩,7),(⟨6,15,false⟩,8),(⟨9,15,false⟩,8),(⟨14,15,false⟩,8)],.dual ⟨#[0,0,-1,1,-1,0,1,0,0],0⟩,.pivot 6 [(⟨4,6,true⟩,10),(⟨5,6,false⟩,10)],.dual ⟨#[0,0,0,0,0,0,0,0,0],35072⟩,.dual ⟨#[0,0,0,0,0,0,0,0,0],1⟩,.dual ⟨#[0,-1,-1,1,-1,1,1,1,-1],0⟩,.dual ⟨#[0,0,0,0,0,0,0,0,0],4096⟩,.pivot 2 [(⟨2,17,true⟩,15)],.dual ⟨#[0,-1,0,0,0,1,0,0,0],0⟩,.dual ⟨#[0,0,-1,0,-1,1,1,-1,-1],0⟩,.dual ⟨#[0,-1,-1,1,-1,1,1,-1,-1],0⟩,.palette #[5,1,5,15,5,5,15,15,1,15,15,13,15,13,15,15],.dual ⟨#[0,0,0,0,0,0,0,0,0],515⟩,.dual ⟨#[0,0,0,0,0,0,0,0,0],65539⟩,.dual ⟨#[0,0,0,0,0,0,0,0,0],16⟩,.pivot 9 [(⟨2,9,true⟩,17),(⟨3,9,false⟩,17)],.pivot 0 [(⟨0,1,true⟩,24),(⟨0,4,false⟩,24)],.palette #[4,15,4,15,4,5,13,15,13,15,15,11,15,13,15,15],.palette #[4,15,4,15,4,5,13,12,8,12,12,11,12,13,15,15],.palette #[11,15,11,15,11,5,13,15,8,15,15,11,15,13,15,15],.palette #[4,15,11,15,4,5,13,15,13,15,15,11,15,13,15,15],.dual ⟨#[-1,0,0,0,0,1,0,0,0],0⟩,.pivot 0 [(⟨0,3,true⟩,29),(⟨0,10,false⟩,30)],.pivot 0 [(⟨0,3,true⟩,29),(⟨0,9,true⟩,30)],.pivot 1 [(⟨0,1,true⟩,24),(⟨1,9,false⟩,31),(⟨1,10,true⟩,32)],.dual ⟨#[-1,1,-1,0,0,1,0,0,0],0⟩,.palette #[4,13,4,13,4,5,13,13,14,13,13,11,13,13,14,13],.palette #[4,13,4,13,4,5,13,12,8,12,12,11,12,13,14,13],.palette #[11,13,11,13,11,5,13,13,8,13,13,11,13,13,14,13],.palette #[4,13,11,13,4,5,13,13,14,13,13,11,13,13,14,13],.pivot 0 [(⟨0,3,true⟩,38),(⟨0,10,false⟩,30)],.pivot 0 [(⟨0,3,true⟩,38),(⟨0,9,true⟩,30)],.pivot 1 [(⟨0,1,true⟩,24),(⟨1,9,false⟩,39),(⟨1,10,true⟩,40)],.pivot 1 [(⟨0,1,true⟩,1),(⟨1,3,false⟩,1)],.dual ⟨#[0,0,0,0,-1,0,1,0,-1],4111⟩]
private def groups : List PartitionJobs := [(c103,[((.cut 0),0)]),(c104,[((.cut 0),0)]),(c105,[((.cut 0),0)]),(c106,[((.cut 0),1)]),(c107,[((.cut 1),2),((.cut 13),3),((.cut 3),4),(.anchor,5),(.half,9)]),(c108,[((.cut 0),11)]),(c109,[((.cut 0),1)]),(c111,[((.cut 0),11)]),(c112,[((.cut 1),0),((.cut 13),12),((.cut 3),0),(.anchor,13),(.half,14)]),(c113,[((.cut 0),16)]),(c114,[((.cut 1),2),((.cut 13),4),((.cut 3),17),(.anchor,13),(.half,0)]),(c115,[((.cut 1),0),((.cut 13),18),((.cut 3),0),(.anchor,5),(.half,19)]),(c117,[((.cut 1),20),((.cut 13),21),((.cut 3),22),(.anchor,23),(.half,13)]),(c129,[((.cut 0),25)]),(c130,[((.cut 1),26),((.cut 13),27),((.cut 3),28),(.anchor,33),(.half,34)]),(c133,[((.cut 1),35),((.cut 13),36),((.cut 3),37),(.anchor,41),(.half,34)]),(c135,[((.cut 0),42)]),(c137,[((.cut 0),42)]),(c152,[((.cut 0),43)]),(c154,[((.cut 0),1)])]
private theorem checked : groups.all (partitionTest record.model nodes 4)=true := by decide +kernel
theorem rejects : Rejects record.model covers := rejects_partitionTests checked
def t103 : RejectedPartition record.model := ⟨c103,rejects _ (by decide +kernel)⟩
def t104 : RejectedPartition record.model := ⟨c104,rejects _ (by decide +kernel)⟩
def t105 : RejectedPartition record.model := ⟨c105,rejects _ (by decide +kernel)⟩
def t106 : RejectedPartition record.model := ⟨c106,rejects _ (by decide +kernel)⟩
def t107 : RejectedPartition record.model := ⟨c107,rejects _ (by decide +kernel)⟩
def t108 : RejectedPartition record.model := ⟨c108,rejects _ (by decide +kernel)⟩
def t109 : RejectedPartition record.model := ⟨c109,rejects _ (by decide +kernel)⟩
def t111 : RejectedPartition record.model := ⟨c111,rejects _ (by decide +kernel)⟩
def t112 : RejectedPartition record.model := ⟨c112,rejects _ (by decide +kernel)⟩
def t113 : RejectedPartition record.model := ⟨c113,rejects _ (by decide +kernel)⟩
def t114 : RejectedPartition record.model := ⟨c114,rejects _ (by decide +kernel)⟩
def t115 : RejectedPartition record.model := ⟨c115,rejects _ (by decide +kernel)⟩
def t117 : RejectedPartition record.model := ⟨c117,rejects _ (by decide +kernel)⟩
def t129 : RejectedPartition record.model := ⟨c129,rejects _ (by decide +kernel)⟩
def t130 : RejectedPartition record.model := ⟨c130,rejects _ (by decide +kernel)⟩
def t133 : RejectedPartition record.model := ⟨c133,rejects _ (by decide +kernel)⟩
def t135 : RejectedPartition record.model := ⟨c135,rejects _ (by decide +kernel)⟩
def t137 : RejectedPartition record.model := ⟨c137,rejects _ (by decide +kernel)⟩
def t152 : RejectedPartition record.model := ⟨c152,rejects _ (by decide +kernel)⟩
def t154 : RejectedPartition record.model := ⟨c154,rejects _ (by decide +kernel)⟩
end PolygonDissection.ExteriorPortWords.Search.HeavyS2P2L6.ZEGT103To154
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS2P2L6.ZEGT103To154.rejects
