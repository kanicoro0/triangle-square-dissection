import PolygonDissection.ExteriorHeavyParts.S2P2L87Data
import PolygonDissection.ExteriorAllBans
import PolygonDissection.ExteriorOddBan
import PolygonDissection.ExteriorPartitionRows
import PolygonDissection.ExteriorGroupedJobs
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS2P2L87.ZEGT119To153
open OddDual
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def c119 : List Block := [⟨9162,1,223503⟩,⟨18453,1,112191⟩,⟨98304,2,184320⟩]
def c120 : List Block := [⟨9354,1,199503⟩,⟨18453,1,112191⟩,⟨65856,2,188608⟩]
def c121 : List Block := [⟨9354,1,199503⟩,⟨18453,1,112191⟩,⟨98592,2,184560⟩]
def c122 : List Block := [⟨9410,1,224067⟩,⟨18717,1,112371⟩,⟨98304,2,184320⟩]
def c123 : List Block := [⟨17538,1,15171⟩,⟨34837,1,120383⟩,⟨65856,2,188608⟩]
def c124 : List Block := [⟨18453,1,112191⟩,⟨40962,2,217091⟩,⟨66240,1,190912⟩]
def c125 : List Block := [⟨18453,1,112191⟩,⟨40962,2,217091⟩,⟨66504,1,190732⟩]
def c126 : List Block := [⟨18453,1,112191⟩,⟨41226,2,217295⟩,⟨66720,1,166768⟩]
def c127 : List Block := [⟨18453,1,112191⟩,⟨41610,1,219599⟩,⟨65856,2,188608⟩]
def c128 : List Block := [⟨18711,1,112380⟩,⟨40968,2,217100⟩,⟨66240,1,190912⟩]
def c129 : List Block := [⟨18711,1,112380⟩,⟨40968,2,217100⟩,⟨66752,1,191296⟩]
def c130 : List Block := [⟨18711,1,112380⟩,⟨40968,2,217100⟩,⟨70720,1,192256⟩]
def c134 : List Block := [⟨642,1,2499⟩,⟨26709,1,185919⟩]
def c135 : List Block := [⟨642,1,2499⟩,⟨59421,1,190003⟩]
def c136 : List Block := [⟨642,1,2499⟩,⟨59477,1,165439⟩]
def c137 : List Block := [⟨642,1,2499⟩,⟨92245,1,22079⟩]
def c138 : List Block := [⟨642,1,2499⟩,⟨116757,1,222783⟩]
def c139 : List Block := [⟨642,1,2499⟩,⟨124957,1,26163⟩]
def c140 : List Block := [⟨642,1,2499⟩,⟨125013,1,1599⟩]
def c141 : List Block := [⟨704,1,27072⟩,⟨59415,1,190012⟩]
def c142 : List Block := [⟨704,1,27072⟩,⟨116757,1,222783⟩]
def c143 : List Block := [⟨704,1,27072⟩,⟨124951,1,26172⟩]
def c144 : List Block := [⟨906,1,2319⟩,⟨26709,1,185919⟩]
def c145 : List Block := [⟨906,1,2319⟩,⟨59445,1,189967⟩]
def c146 : List Block := [⟨906,1,2319⟩,⟨59477,1,165439⟩]
def c147 : List Block := [⟨906,1,2319⟩,⟨92245,1,22079⟩]
def c148 : List Block := [⟨906,1,2319⟩,⟨116757,1,222783⟩]
def c149 : List Block := [⟨906,1,2319⟩,⟨124981,1,26127⟩]
def c150 : List Block := [⟨906,1,2319⟩,⟨125013,1,1599⟩]
def c151 : List Block := [⟨962,1,26883⟩,⟨59421,1,190003⟩]
def c152 : List Block := [⟨962,1,26883⟩,⟨116757,1,222783⟩]
def c153 : List Block := [⟨962,1,26883⟩,⟨124957,1,26163⟩]
def covers := [c119,c120,c121,c122,c123,c124,c125,c126,c127,c128,c129,c130,c134,c135,c136,c137,c138,c139,c140,c141,c142,c143,c144,c145,c146,c147,c148,c149,c150,c151,c152,c153]
private def nodes : Array Node := #[.palette #[14,13,14,13,14,12,13,9,9,9,12,14,12,13,14,16,16],.dual ⟨#[0,0,0,0,0,0,0,0,0],512⟩,.dual ⟨#[0,0,0,0,0,0,0,-1,0],128⟩,.dual ⟨#[0,0,0,0,0,0,0,0,0],256⟩,.dual ⟨#[1,-1,1,-1,-1,-1,1,-1,-1],0⟩,.dual ⟨#[-1,1,1,-1,-1,-1,1,-1,-1],0⟩,.pivot 9 [(⟨0,9,true⟩,4),(⟨1,9,false⟩,4),(⟨2,9,true⟩,5),(⟨3,9,false⟩,5)],.pivot 4 [(⟨4,10,false⟩,6),(⟨4,12,false⟩,6)],.dual ⟨#[0,0,0,0,0,0,0,0,0],1024⟩,.pivot 4 [(⟨4,12,false⟩,6),(⟨4,15,false⟩,6)],.dual ⟨#[0,0,0,0,0,0,0,0,0],1⟩,.palette #[11,13,11,11,11,5,13,10,11,12,10,11,12,13,11,16,16],.palette #[11,10,11,11,11,12,13,10,11,12,10,11,12,13,11,16,16],.dual ⟨#[0,-1,0,0,0,1,0,0,0],0⟩,.palette #[0,1,0,0,0,2,3,1,0,2,1,0,2,3,0,4,4],.dual ⟨#[-1,0,-1,1,-1,1,1,1,-1],0⟩,.pivot 9 [(⟨1,9,false⟩,14),(⟨9,13,false⟩,15)],.dual ⟨#[-1,0,-1,1,-1,1,1,-1,1],0⟩,.pivot 1 [(⟨1,6,false⟩,14),(⟨1,13,false⟩,17),(⟨1,16,false⟩,15)],.palette #[0,1,0,0,0,2,1,3,0,2,3,0,2,1,0,4,4],.pivot 9 [(⟨1,9,false⟩,17),(⟨6,9,false⟩,19)],.pivot 1 [(⟨1,6,false⟩,15),(⟨1,9,false⟩,15),(⟨1,13,false⟩,19)],.pivot 0 [(⟨0,6,true⟩,16),(⟨0,9,true⟩,18),(⟨0,13,true⟩,20),(⟨0,16,true⟩,21)],.dual ⟨#[-1,0,0,0,-1,1,1,0,0],0⟩,.dual ⟨#[1,1,-1,-1,-1,-1,1,-1,-1],0⟩,.pivot 10 [(⟨2,10,false⟩,24),(⟨3,10,true⟩,24),(⟨4,10,false⟩,4),(⟨5,10,true⟩,4)],.pivot 0 [(⟨0,9,true⟩,25),(⟨0,12,true⟩,25)],.palette #[14,13,14,12,14,12,16,9,12,9,12,14,12,13,14,13,16],.palette #[14,13,14,16,14,12,16,9,9,9,12,14,12,13,14,13,16],.dual ⟨#[0,0,-1,0,0,1,0,0,0],0⟩,.pivot 12 [(⟨0,12,false⟩,4),(⟨1,12,true⟩,4),(⟨2,12,false⟩,5),(⟨3,12,true⟩,5),(⟨12,16,true⟩,5)],.pivot 9 [(⟨4,9,true⟩,29),(⟨5,9,false⟩,29)],.pivot 6 [(⟨6,13,false⟩,31),(⟨6,15,true⟩,31)],.palette #[4,4,4,3,4,5,16,16,14,12,16,14,12,13,14,13,16],.palette #[11,11,11,13,11,5,16,10,11,12,10,11,12,13,11,13,16],.dual ⟨#[0,0,0,0,-1,0,1,-1,-1],16384⟩,.palette #[0,0,0,1,0,2,3,4,0,2,4,0,2,1,0,1,3],.dual ⟨#[0,-1,-1,1,-1,1,1,1,-1],0⟩,.pivot 9 [(⟨6,9,false⟩,36),(⟨9,13,false⟩,37)],.pivot 13 [(⟨9,13,false⟩,8),(⟨10,13,true⟩,1),(⟨13,15,true⟩,1)],.dual ⟨#[0,0,0,0,0,0,0,0,0],8192⟩,.palette #[13,3,13,3,13,16,13,9,9,9,16,13,16,13,13,16,16],.palette #[13,3,13,3,13,13,16,9,9,9,16,13,16,13,13,13,16],.palette #[11,3,11,3,11,16,11,9,9,9,16,11,16,11,11,11,16],.palette #[13,3,13,3,13,15,13,9,9,9,15,13,15,13,13,15,13],.palette #[16,3,16,3,16,13,13,9,9,9,13,16,13,13,16,16,16],.palette #[13,3,13,3,13,13,6,9,9,9,6,13,6,13,13,13,13],.palette #[13,3,13,3,13,12,13,9,9,9,12,13,12,13,13,13,13],.palette #[13,6,13,13,13,16,6,9,9,9,16,13,16,13,13,13,16],.palette #[16,6,16,13,16,13,6,9,9,9,13,16,13,13,16,16,16],.palette #[13,6,13,13,13,12,6,9,9,9,12,13,12,13,13,13,13]]
private def groups : List PartitionJobs := [(c119,[((.cut 0),0)]),(c120,[((.cut 1),1),((.cut 13),1),((.cut 3),2),(.anchor,3),(.half,7)]),(c121,[((.cut 1),1),((.cut 13),1),((.cut 3),8),(.anchor,3),(.half,9)]),(c122,[((.cut 1),10),((.cut 13),11),((.cut 3),12),(.anchor,13),(.half,22)]),(c123,[((.cut 1),10),((.cut 13),1),((.cut 3),23),(.anchor,3),(.half,26)]),(c124,[((.cut 0),27)]),(c125,[((.cut 0),28)]),(c126,[((.cut 1),29),((.cut 13),1),((.cut 3),29),(.anchor,3),(.half,30)]),(c127,[((.cut 0),31)]),(c128,[((.cut 0),32)]),(c129,[((.cut 1),33),((.cut 13),34),((.cut 3),35),(.anchor,10),(.half,38)]),(c130,[((.cut 0),39)]),(c134,[((.cut 0),10)]),(c135,[((.cut 0),10)]),(c136,[((.cut 0),10)]),(c137,[((.cut 0),10)]),(c138,[((.cut 0),10)]),(c139,[((.cut 0),10)]),(c140,[((.cut 0),10)]),(c141,[((.cut 0),40)]),(c142,[((.cut 0),40)]),(c143,[((.cut 0),40)]),(c144,[((.cut 0),41)]),(c145,[((.cut 0),42)]),(c146,[((.cut 0),43)]),(c147,[((.cut 0),44)]),(c148,[((.cut 0),45)]),(c149,[((.cut 0),46)]),(c150,[((.cut 0),47)]),(c151,[((.cut 0),48)]),(c152,[((.cut 0),49)]),(c153,[((.cut 0),50)])]
private theorem checked : groups.all (partitionTest record.model nodes 4)=true := by decide +kernel
theorem rejects : Rejects record.model covers := rejects_partitionTests checked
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
def t134 : RejectedPartition record.model := ⟨c134,rejects _ (by decide +kernel)⟩
def t135 : RejectedPartition record.model := ⟨c135,rejects _ (by decide +kernel)⟩
def t136 : RejectedPartition record.model := ⟨c136,rejects _ (by decide +kernel)⟩
def t137 : RejectedPartition record.model := ⟨c137,rejects _ (by decide +kernel)⟩
def t138 : RejectedPartition record.model := ⟨c138,rejects _ (by decide +kernel)⟩
def t139 : RejectedPartition record.model := ⟨c139,rejects _ (by decide +kernel)⟩
def t140 : RejectedPartition record.model := ⟨c140,rejects _ (by decide +kernel)⟩
def t141 : RejectedPartition record.model := ⟨c141,rejects _ (by decide +kernel)⟩
def t142 : RejectedPartition record.model := ⟨c142,rejects _ (by decide +kernel)⟩
def t143 : RejectedPartition record.model := ⟨c143,rejects _ (by decide +kernel)⟩
def t144 : RejectedPartition record.model := ⟨c144,rejects _ (by decide +kernel)⟩
def t145 : RejectedPartition record.model := ⟨c145,rejects _ (by decide +kernel)⟩
def t146 : RejectedPartition record.model := ⟨c146,rejects _ (by decide +kernel)⟩
def t147 : RejectedPartition record.model := ⟨c147,rejects _ (by decide +kernel)⟩
def t148 : RejectedPartition record.model := ⟨c148,rejects _ (by decide +kernel)⟩
def t149 : RejectedPartition record.model := ⟨c149,rejects _ (by decide +kernel)⟩
def t150 : RejectedPartition record.model := ⟨c150,rejects _ (by decide +kernel)⟩
def t151 : RejectedPartition record.model := ⟨c151,rejects _ (by decide +kernel)⟩
def t152 : RejectedPartition record.model := ⟨c152,rejects _ (by decide +kernel)⟩
def t153 : RejectedPartition record.model := ⟨c153,rejects _ (by decide +kernel)⟩
end PolygonDissection.ExteriorPortWords.Search.HeavyS2P2L87.ZEGT119To153
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS2P2L87.ZEGT119To153.rejects
