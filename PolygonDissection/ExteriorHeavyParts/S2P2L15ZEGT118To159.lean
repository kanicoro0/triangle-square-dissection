import PolygonDissection.ExteriorHeavyParts.S2P2L15Data
import PolygonDissection.ExteriorAllBans
import PolygonDissection.ExteriorOddBan
import PolygonDissection.ExteriorPartitionRows
import PolygonDissection.ExteriorGroupedJobs
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS2P2L15.ZEGT118To159
open OddDual
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def c118 : List Block := [⟨704,1,27072⟩,⟨2333,1,100083⟩,⟨57346,2,122883⟩]
def c119 : List Block := [⟨906,1,112911⟩,⟨2069,1,1599⟩,⟨8256,2,221184⟩]
def c120 : List Block := [⟨906,1,112911⟩,⟨2069,1,1599⟩,⟨24608,2,217136⟩]
def c121 : List Block := [⟨906,1,112911⟩,⟨2069,1,1599⟩,⟨49152,2,184320⟩]
def c122 : List Block := [⟨906,1,112911⟩,⟨2069,1,1599⟩,⟨57408,2,110592⟩]
def c123 : List Block := [⟨906,1,112911⟩,⟨8256,2,221184⟩,⟨51221,1,185919⟩]
def c124 : List Block := [⟨906,1,112911⟩,⟨10325,1,222783⟩,⟨49152,2,184320⟩]
def c125 : List Block := [⟨936,1,100668⟩,⟨2069,1,1599⟩,⟨16384,2,20480⟩]
def c126 : List Block := [⟨936,1,100668⟩,⟨2069,1,1599⟩,⟨57346,2,122883⟩]
def c127 : List Block := [⟨936,1,100668⟩,⟨2069,1,1599⟩,⟨57408,2,110592⟩]
def c128 : List Block := [⟨968,1,125196⟩,⟨2069,1,1599⟩,⟨8194,2,208899⟩]
def c129 : List Block := [⟨968,1,125196⟩,⟨2069,1,1599⟩,⟨24608,2,217136⟩]
def c130 : List Block := [⟨968,1,125196⟩,⟨2069,1,1599⟩,⟨49152,2,184320⟩]
def c131 : List Block := [⟨968,1,125196⟩,⟨2069,1,1599⟩,⟨57346,2,122883⟩]
def c132 : List Block := [⟨968,1,125196⟩,⟨8194,2,208899⟩,⟨51221,1,185919⟩]
def c133 : List Block := [⟨1154,1,15171⟩,⟨8200,2,196620⟩,⟨18453,1,22079⟩]
def c134 : List Block := [⟨1154,1,15171⟩,⟨8200,2,196620⟩,⟨51541,1,210687⟩]
def c135 : List Block := [⟨1154,1,15171⟩,⟨18453,1,22079⟩,⟨32768,2,163840⟩]
def c136 : List Block := [⟨1154,1,15171⟩,⟨26973,1,177907⟩,⟨32768,2,163840⟩]
def c146 : List Block := [⟨1160,1,2892⟩,⟨26967,1,165628⟩,⟨32768,2,163840⟩]
def c147 : List Block := [⟨1216,1,27456⟩,⟨2333,1,100083⟩,⟨57346,2,122883⟩]
def c148 : List Block := [⟨1216,1,27456⟩,⟨18453,1,22079⟩,⟨32768,2,163840⟩]
def c149 : List Block := [⟨1474,1,121731⟩,⟨16384,2,20480⟩,⟨34837,1,165439⟩]
def c150 : List Block := [⟨1832,1,98940⟩,⟨16384,2,20480⟩,⟨34837,1,165439⟩]
def c151 : List Block := [⟨2069,1,1599⟩,⟨5122,1,16131⟩,⟨57672,2,12492⟩]
def c152 : List Block := [⟨2069,1,1599⟩,⟨5128,1,3852⟩,⟨8514,2,184515⟩]
def c153 : List Block := [⟨2069,1,1599⟩,⟨5128,1,3852⟩,⟨24898,2,164035⟩]
def c154 : List Block := [⟨2069,1,1599⟩,⟨5128,1,3852⟩,⟨24928,2,176368⟩]
def c155 : List Block := [⟨2069,1,1599⟩,⟨5128,1,3852⟩,⟨41282,2,20675⟩]
def c156 : List Block := [⟨2069,1,1599⟩,⟨5128,1,3852⟩,⟨49410,2,221379⟩]
def c157 : List Block := [⟨2069,1,1599⟩,⟨8194,2,208899⟩,⟨17320,1,121148⟩]
def c159 : List Block := [⟨2069,1,1599⟩,⟨8194,2,208899⟩,⟨49800,1,186828⟩]
def covers := [c118,c119,c120,c121,c122,c123,c124,c125,c126,c127,c128,c129,c130,c131,c132,c133,c134,c135,c136,c146,c147,c148,c149,c150,c151,c152,c153,c154,c155,c156,c157,c159]
private def nodes : Array Node := #[.dual ⟨#[0,0,0,0,0,0,0,0,0],8384⟩,.dual ⟨#[-1,1,-1,0,0,1,0,0,0],0⟩,.pivot 9 [(⟨4,9,true⟩,1),(⟨5,9,false⟩,1)],.pivot 1 [(⟨1,3,false⟩,2)],.palette #[4,3,4,3,4,5,15,3,3,3,15,11,15,13,13,15],.dual ⟨#[0,0,-1,0,-1,1,1,0,0],0⟩,.pivot 9 [(⟨4,9,true⟩,5),(⟨5,9,false⟩,5)],.pivot 1 [(⟨1,3,false⟩,6)],.palette #[11,9,11,9,11,12,13,9,9,9,12,11,12,13,15,15],.pivot 0 [(⟨0,2,false⟩,8),(⟨0,15,true⟩,6)],.pivot 1 [(⟨1,3,false⟩,9),(⟨1,15,false⟩,6)],.pivot 0 [(⟨0,2,false⟩,8),(⟨0,16,false⟩,6)],.pivot 1 [(⟨1,3,false⟩,11),(⟨1,16,true⟩,6)],.palette #[11,13,11,5,11,5,13,9,9,9,13,11,13,13,14,13],.dual ⟨#[0,0,0,0,0,0,0,-1,-1],8192⟩,.dual ⟨#[0,0,0,0,0,0,0,0,0],32768⟩,.dual ⟨#[0,0,0,0,0,0,0,0,0],4⟩,.dual ⟨#[0,-1,0,0,-1,1,1,0,0],0⟩,.pivot 2 [(⟨2,14,false⟩,6),(⟨2,15,true⟩,6)],.dual ⟨#[0,0,0,0,0,0,0,0,0],4096⟩,.pivot 0 [(⟨0,9,true⟩,19)],.pivot 1 [(⟨1,9,false⟩,19)],.pivot 1 [(⟨1,6,false⟩,19)],.pivot 0 [(⟨0,6,true⟩,21),(⟨0,9,true⟩,22)],.dual ⟨#[0,0,0,0,0,0,0,0,-1],128⟩,.dual ⟨#[0,0,0,0,-1,0,1,-1,0],65539⟩,.pivot 12 [(⟨12,13,false⟩,25),(⟨12,14,false⟩,14),(⟨12,16,false⟩,14),(⟨12,16,true⟩,14)],.dual ⟨#[0,-1,-1,1,-1,1,1,0,0],0⟩,.pivot 4 [(⟨4,5,true⟩,26),(⟨4,7,false⟩,27),(⟨4,10,false⟩,27)],.pivot 2 [(⟨2,6,true⟩,28),(⟨2,9,true⟩,28)],.dual ⟨#[0,0,0,0,0,0,0,0,0],256⟩,.dual ⟨#[0,0,0,0,0,0,0,0,0],8192⟩,.dual ⟨#[0,0,0,0,0,0,0,-1,0],64⟩,.dual ⟨#[0,0,0,0,0,0,0,0,0],64⟩,.palette #[4,13,4,5,4,5,15,14,14,14,15,11,15,13,14,15]]
private def groups : List PartitionJobs := [(c118,[((.cut 0),0)]),(c119,[((.cut 0),3)]),(c120,[((.cut 0),4)]),(c121,[((.cut 0),3)]),(c122,[((.cut 0),7)]),(c123,[((.cut 0),10)]),(c124,[((.cut 0),12)]),(c125,[((.cut 0),13)]),(c126,[((.cut 0),14)]),(c127,[((.cut 0),15)]),(c128,[((.cut 0),16)]),(c129,[((.cut 0),16)]),(c130,[((.cut 0),16)]),(c131,[((.cut 0),17)]),(c132,[((.cut 0),18)]),(c133,[((.cut 0),20)]),(c134,[((.cut 0),23)]),(c135,[((.cut 0),24)]),(c136,[((.cut 0),23)]),(c146,[((.cut 1),17),((.cut 13),17),((.cut 3),29),(.anchor,30),(.half,27)]),(c147,[((.cut 0),31)]),(c148,[((.cut 0),24)]),(c149,[((.cut 0),32)]),(c150,[((.cut 0),33)]),(c151,[((.cut 0),0)]),(c152,[((.cut 0),17)]),(c153,[((.cut 0),17)]),(c154,[((.cut 0),17)]),(c155,[((.cut 0),17)]),(c156,[((.cut 0),17)]),(c157,[((.cut 0),34)]),(c159,[((.cut 0),16)])]
private theorem checked : groups.all (partitionTest record.model nodes 4)=true := by decide +kernel
theorem rejects : Rejects record.model covers := rejects_partitionTests checked
def t118 : RejectedPartition record.model := ⟨c118,rejects _ (by decide +kernel)⟩
def t119 : RejectedPartition record.model := ⟨c119,rejects _ (by decide +kernel)⟩
def t120 : RejectedPartition record.model := ⟨c120,rejects _ (by decide +kernel)⟩
def t121 : RejectedPartition record.model := ⟨c121,rejects _ (by decide +kernel)⟩
def t122 : RejectedPartition record.model := ⟨c122,rejects _ (by decide +kernel)⟩
def t123 : RejectedPartition record.model := ⟨c123,rejects _ (by decide +kernel)⟩
def t124 : RejectedPartition record.model := ⟨c124,rejects _ (by decide +kernel)⟩
def t125 : RejectedPartition record.model := ⟨c125,rejects _ (by decide +kernel)⟩
def t126 : RejectedPartition record.model := ⟨c126,rejects _ (by decide +kernel)⟩
def t127 : RejectedPartition record.model := ⟨c127,rejects _ (by decide +kernel)⟩
def t128 : RejectedPartition record.model := ⟨c128,rejects _ (by decide +kernel)⟩
def t129 : RejectedPartition record.model := ⟨c129,rejects _ (by decide +kernel)⟩
def t130 : RejectedPartition record.model := ⟨c130,rejects _ (by decide +kernel)⟩
def t131 : RejectedPartition record.model := ⟨c131,rejects _ (by decide +kernel)⟩
def t132 : RejectedPartition record.model := ⟨c132,rejects _ (by decide +kernel)⟩
def t133 : RejectedPartition record.model := ⟨c133,rejects _ (by decide +kernel)⟩
def t134 : RejectedPartition record.model := ⟨c134,rejects _ (by decide +kernel)⟩
def t135 : RejectedPartition record.model := ⟨c135,rejects _ (by decide +kernel)⟩
def t136 : RejectedPartition record.model := ⟨c136,rejects _ (by decide +kernel)⟩
def t146 : RejectedPartition record.model := ⟨c146,rejects _ (by decide +kernel)⟩
def t147 : RejectedPartition record.model := ⟨c147,rejects _ (by decide +kernel)⟩
def t148 : RejectedPartition record.model := ⟨c148,rejects _ (by decide +kernel)⟩
def t149 : RejectedPartition record.model := ⟨c149,rejects _ (by decide +kernel)⟩
def t150 : RejectedPartition record.model := ⟨c150,rejects _ (by decide +kernel)⟩
def t151 : RejectedPartition record.model := ⟨c151,rejects _ (by decide +kernel)⟩
def t152 : RejectedPartition record.model := ⟨c152,rejects _ (by decide +kernel)⟩
def t153 : RejectedPartition record.model := ⟨c153,rejects _ (by decide +kernel)⟩
def t154 : RejectedPartition record.model := ⟨c154,rejects _ (by decide +kernel)⟩
def t155 : RejectedPartition record.model := ⟨c155,rejects _ (by decide +kernel)⟩
def t156 : RejectedPartition record.model := ⟨c156,rejects _ (by decide +kernel)⟩
def t157 : RejectedPartition record.model := ⟨c157,rejects _ (by decide +kernel)⟩
def t159 : RejectedPartition record.model := ⟨c159,rejects _ (by decide +kernel)⟩
end PolygonDissection.ExteriorPortWords.Search.HeavyS2P2L15.ZEGT118To159
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS2P2L15.ZEGT118To159.rejects
