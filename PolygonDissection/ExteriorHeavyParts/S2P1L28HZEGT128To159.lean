import PolygonDissection.ExteriorHeavyParts.S2P1L28Data
import PolygonDissection.ExteriorAllBans
import PolygonDissection.ExteriorOddBan
import PolygonDissection.ExteriorPartitionRows
import PolygonDissection.ExteriorGroupedJobs
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS2P1L28.HZEGT128To159
open OddDual
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def c128 : List Block := [⟨8200,2,196620⟩,⟨51221,1,22079⟩,⟨66978,1,211891⟩]
def c129 : List Block := [⟨8256,2,221184⟩,⟨18711,1,112380⟩,⟨98952,1,186828⟩]
def c130 : List Block := [⟨8256,2,221184⟩,⟨18711,1,112380⟩,⟨99464,1,187212⟩]
def c131 : List Block := [⟨8256,2,221184⟩,⟨49429,1,119039⟩,⟨72714,1,178447⟩]
def c132 : List Block := [⟨8256,2,221184⟩,⟨51485,1,120563⟩,⟨66178,1,178627⟩]
def c133 : List Block := [⟨8256,2,221184⟩,⟨51485,1,120563⟩,⟨70658,1,179971⟩]
def c134 : List Block := [⟨8842,1,211407⟩,⟨18453,1,1599⟩]
def c135 : List Block := [⟨8872,1,199164⟩,⟨18453,1,1599⟩]
def c136 : List Block := [⟨8904,1,223692⟩,⟨18453,1,1599⟩]
def c137 : List Block := [⟨8904,1,223692⟩,⟨18711,1,112380⟩,⟨98304,2,184320⟩]
def c138 : List Block := [⟨9162,1,186639⟩,⟨18453,1,1599⟩]
def c139 : List Block := [⟨9354,1,211791⟩,⟨16661,1,98559⟩,⟨34848,2,22064⟩]
def c140 : List Block := [⟨9384,1,199548⟩,⟨49429,1,119039⟩,⟨67586,2,177667⟩]
def c141 : List Block := [⟨9384,1,199548⟩,⟨49429,1,119039⟩,⟨67648,2,189952⟩]
def c142 : List Block := [⟨9416,1,224076⟩,⟨18711,1,112380⟩,⟨98304,2,184320⟩]
def c143 : List Block := [⟨10250,2,210447⟩,⟨49429,1,119039⟩,⟨66720,1,166768⟩]
def c144 : List Block := [⟨10312,2,222732⟩,⟨49429,1,119039⟩,⟨66720,1,166768⟩]
def c145 : List Block := [⟨13322,1,212751⟩,⟨18453,1,1599⟩,⟨66240,1,190912⟩]
def c146 : List Block := [⟨13322,1,212751⟩,⟨49429,1,119039⟩,⟨67648,2,189952⟩]
def c147 : List Block := [⟨13384,1,225036⟩,⟨49429,1,119039⟩,⟨67586,2,177667⟩]
def c148 : List Block := [⟨16661,1,98559⟩,⟨33416,1,22988⟩]
def c149 : List Block := [⟨16661,1,98559⟩,⟨34824,2,22028⟩,⟨66690,1,179011⟩]
def c150 : List Block := [⟨16661,1,98559⟩,⟨34824,2,22028⟩,⟨74434,1,121283⟩]
def c151 : List Block := [⟨16661,1,98559⟩,⟨34824,2,22028⟩,⟨78914,1,122627⟩]
def c152 : List Block := [⟨16661,1,98559⟩,⟨37920,1,24368⟩]
def c153 : List Block := [⟨16661,1,98559⟩,⟨66752,1,191296⟩]
def c154 : List Block := [⟨16661,1,98559⟩,⟨106560,2,110592⟩]
def c155 : List Block := [⟨16661,1,98559⟩,⟨107208,1,113100⟩]
def c156 : List Block := [⟨16661,1,98559⟩,⟨108554,2,124431⟩]
def c157 : List Block := [⟨16661,1,98559⟩,⟨111626,1,126735⟩]
def c158 : List Block := [⟨18453,1,1599⟩,⟨33416,1,22988⟩]
def c159 : List Block := [⟨18453,1,1599⟩,⟨33704,1,121148⟩]
def covers := [c128,c129,c130,c131,c132,c133,c134,c135,c136,c137,c138,c139,c140,c141,c142,c143,c144,c145,c146,c147,c148,c149,c150,c151,c152,c153,c154,c155,c156,c157,c158,c159]
private def nodes : Array Node := #[.palette #[4,16,4,3,4,16,6,16,16,6,16,15,6,13,14,15,16],.dual ⟨#[0,0,0,0,0,0,0,0,0],64⟩,.palette #[15,16,4,3,4,16,6,16,16,6,16,15,6,13,14,15,16],.pivot 1 [(⟨1,4,true⟩,2)],.pivot 0 [(⟨0,9,true⟩,3)],.dual ⟨#[0,0,0,0,0,0,0,0,0],4⟩,.dual ⟨#[0,0,-1,0,-1,1,1,0,0],0⟩,.pivot 9 [(⟨4,9,true⟩,6),(⟨5,9,false⟩,6)],.palette #[11,11,11,16,11,5,13,10,11,12,10,11,12,13,14,16,16],.palette #[11,11,11,10,11,12,13,10,11,12,10,11,12,13,14,16,16],.dual ⟨#[-1,0,0,1,0,0,0,0,0],0⟩,.palette #[0,0,0,1,0,2,3,1,0,2,1,0,2,3,4,5,5],.dual ⟨#[0,-1,-1,1,-1,1,1,1,-1],0⟩,.dual ⟨#[0,-1,-1,1,-1,1,1,-1,1],0⟩,.pivot 3 [(⟨3,9,false⟩,11),(⟨3,12,true⟩,12),(⟨3,15,true⟩,13)],.pivot 6 [(⟨3,6,false⟩,11),(⟨6,12,true⟩,13)],.palette #[0,0,0,1,0,2,3,4,0,2,4,0,2,3,5,1,1],.pivot 6 [(⟨3,6,false⟩,12),(⟨6,9,false⟩,16)],.pivot 3 [(⟨3,6,false⟩,13),(⟨3,9,false⟩,13),(⟨3,12,true⟩,16)],.pivot 2 [(⟨2,6,true⟩,14),(⟨2,9,true⟩,15),(⟨2,12,false⟩,17),(⟨2,15,false⟩,18)],.palette #[15,16,15,16,15,9,13,9,15,9,12,12,12,13,14,15,16],.dual ⟨#[0,0,-1,1,-1,0,1,0,0],0⟩,.pivot 6 [(⟨4,6,true⟩,21),(⟨5,6,false⟩,21)],.dual ⟨#[-1,1,-1,0,0,1,0,0,0],0⟩,.pivot 9 [(⟨4,9,true⟩,23),(⟨5,9,false⟩,23)],.pivot 1 [(⟨1,3,false⟩,24)],.palette #[11,16,11,5,11,5,16,13,16,13,16,11,16,13,14,16,16],.dual ⟨#[0,0,0,0,0,0,0,0,0],128⟩,.dual ⟨#[0,0,0,0,0,0,0,0,0],256⟩,.dual ⟨#[1,1,-1,-1,-1,-1,1,-1,-1],0⟩,.dual ⟨#[1,-1,1,-1,-1,-1,1,-1,-1],0⟩,.pivot 6 [(⟨2,6,true⟩,29),(⟨3,6,false⟩,29),(⟨4,6,true⟩,30),(⟨5,6,false⟩,30)],.pivot 0 [(⟨0,12,true⟩,31),(⟨0,15,false⟩,31)],.dual ⟨#[0,0,0,0,0,0,0,-1,0],512⟩,.pivot 0 [(⟨0,7,false⟩,31),(⟨0,12,true⟩,31)],.palette #[11,11,11,13,11,5,13,10,11,12,10,11,12,13,14,16,16],.pivot 3 [(⟨3,9,false⟩,11),(⟨3,13,false⟩,13),(⟨3,16,false⟩,12)],.pivot 6 [(⟨3,6,false⟩,11),(⟨6,13,false⟩,12)],.palette #[0,0,0,1,0,2,1,3,0,2,3,0,2,1,4,5,5],.pivot 6 [(⟨3,6,false⟩,13),(⟨6,9,false⟩,38)],.pivot 3 [(⟨3,6,false⟩,12),(⟨3,9,false⟩,12),(⟨3,13,false⟩,38)],.pivot 2 [(⟨2,6,true⟩,36),(⟨2,9,true⟩,37),(⟨2,13,true⟩,39),(⟨2,16,true⟩,40)],.dual ⟨#[0,0,0,0,0,0,0,0,0],16⟩,.dual ⟨#[-1,1,1,-1,-1,-1,1,-1,-1],0⟩,.pivot 12 [(⟨0,12,true⟩,30),(⟨1,12,false⟩,30),(⟨2,12,true⟩,43),(⟨3,12,false⟩,43),(⟨12,16,false⟩,43)],.pivot 0 [(⟨0,7,false⟩,30),(⟨0,12,true⟩,30)],.dual ⟨#[0,0,0,0,0,0,0,0,0],512⟩,.dual ⟨#[0,0,0,0,0,0,0,-1,-1],8192⟩,.palette #[0,1,2,1,0,3,4,4,5,4,1,2,1,1,6,5,4],.dual ⟨#[-1,-1,0,0,0,1,0,0,0],0⟩,.pivot 0 [(⟨0,3,true⟩,48),(⟨0,9,true⟩,49),(⟨0,10,false⟩,49)],.pivot 0 [(⟨0,2,false⟩,47),(⟨0,16,true⟩,22)],.pivot 1 [(⟨1,3,false⟩,51),(⟨1,16,false⟩,22)],.pivot 2 [(⟨2,14,false⟩,22),(⟨2,16,true⟩,22)],.dual ⟨#[0,-1,0,1,0,0,0,0,0],0⟩,.dual ⟨#[1,0,-1,1,-1,1,-1,-1,-1],32771⟩,.pivot 7 [(⟨4,7,false⟩,55),(⟨5,7,true⟩,55)],.dual ⟨#[0,0,0,0,-1,0,1,-1,0],8192⟩,.dual ⟨#[0,0,0,0,0,0,0,0,0],32768⟩,.pivot 7 [(⟨3,7,true⟩,54)],.pivot 7 [(⟨2,7,false⟩,54)],.pivot 6 [(⟨2,6,true⟩,59),(⟨3,6,false⟩,60)],.dual ⟨#[0,0,-1,1,0,0,0,0,0],0⟩,.pivot 6 [(⟨4,6,true⟩,62),(⟨5,6,false⟩,62)],.palette #[11,13,11,5,11,5,13,15,15,15,13,11,13,13,14,15,13]]
private def groups : List PartitionJobs := [(c128,[((.cut 1),0),((.cut 13),1),((.cut 3),1),(.anchor,4),(.half,5)]),(c129,[((.cut 0),7)]),(c130,[((.cut 1),5),((.cut 13),8),((.cut 3),9),(.anchor,10),(.half,19)]),(c131,[((.cut 0),20)]),(c132,[((.cut 0),7)]),(c133,[((.cut 0),22)]),(c134,[((.cut 0),25)]),(c135,[((.cut 0),26)]),(c136,[((.cut 0),5)]),(c137,[((.cut 0),7)]),(c138,[((.cut 0),25)]),(c139,[((.cut 0),27)]),(c140,[((.cut 1),1),((.cut 13),27),((.cut 3),27),(.anchor,28),(.half,32)]),(c141,[((.cut 1),1),((.cut 13),27),((.cut 3),33),(.anchor,28),(.half,34)]),(c142,[((.cut 1),5),((.cut 13),35),((.cut 3),9),(.anchor,10),(.half,41)]),(c143,[((.cut 1),42),((.cut 13),27),((.cut 3),27),(.anchor,28),(.half,44)]),(c144,[((.cut 1),42),((.cut 13),27),((.cut 3),21),(.anchor,28),(.half,45)]),(c145,[((.cut 1),46),((.cut 13),46),((.cut 3),47),(.anchor,50),(.half,42)]),(c146,[((.cut 0),52)]),(c147,[((.cut 0),53)]),(c148,[((.cut 0),54)]),(c149,[((.cut 1),10),((.cut 13),27),((.cut 3),10),(.anchor,56),(.half,5)]),(c150,[((.cut 0),57)]),(c151,[((.cut 0),22)]),(c152,[((.cut 0),42)]),(c153,[((.cut 0),1)]),(c154,[((.cut 0),58)]),(c155,[((.cut 0),61)]),(c156,[((.cut 0),22)]),(c157,[((.cut 0),63)]),(c158,[((.cut 0),5)]),(c159,[((.cut 0),64)])]
private theorem checked : groups.all (partitionTest record.model nodes 4)=true := by decide +kernel
theorem rejects : Rejects record.model covers := rejects_partitionTests checked
def t128 : RejectedPartition record.model := ⟨c128,rejects _ (by decide +kernel)⟩
def t129 : RejectedPartition record.model := ⟨c129,rejects _ (by decide +kernel)⟩
def t130 : RejectedPartition record.model := ⟨c130,rejects _ (by decide +kernel)⟩
def t131 : RejectedPartition record.model := ⟨c131,rejects _ (by decide +kernel)⟩
def t132 : RejectedPartition record.model := ⟨c132,rejects _ (by decide +kernel)⟩
def t133 : RejectedPartition record.model := ⟨c133,rejects _ (by decide +kernel)⟩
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
def t154 : RejectedPartition record.model := ⟨c154,rejects _ (by decide +kernel)⟩
def t155 : RejectedPartition record.model := ⟨c155,rejects _ (by decide +kernel)⟩
def t156 : RejectedPartition record.model := ⟨c156,rejects _ (by decide +kernel)⟩
def t157 : RejectedPartition record.model := ⟨c157,rejects _ (by decide +kernel)⟩
def t158 : RejectedPartition record.model := ⟨c158,rejects _ (by decide +kernel)⟩
def t159 : RejectedPartition record.model := ⟨c159,rejects _ (by decide +kernel)⟩
end PolygonDissection.ExteriorPortWords.Search.HeavyS2P1L28.HZEGT128To159
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS2P1L28.HZEGT128To159.rejects
