import PolygonDissection.ExteriorHeavyParts.S2P1L38Data
import PolygonDissection.ExteriorAllBans
import PolygonDissection.ExteriorOddBan
import PolygonDissection.ExteriorPartitionRows
import PolygonDissection.ExteriorGroupedJobs
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS2P1L38.ZEGT134To165
open OddDual
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def c134 : List Block := [⟨648,1,2508⟩,⟨8256,2,221184⟩,⟨18741,1,1743⟩]
def c135 : List Block := [⟨648,1,2508⟩,⟨8256,2,221184⟩,⟨116757,1,120383⟩]
def c136 : List Block := [⟨648,1,2508⟩,⟨8256,2,221184⟩,⟨248087,1,222972⟩]
def c137 : List Block := [⟨648,1,2508⟩,⟨8482,2,209139⟩,⟨116757,1,120383⟩]
def c138 : List Block := [⟨648,1,2508⟩,⟨8544,2,221424⟩,⟨116757,1,120383⟩]
def c139 : List Block := [⟨648,1,2508⟩,⟨10274,2,210483⟩,⟨114965,1,119039⟩]
def c140 : List Block := [⟨648,1,2508⟩,⟨10336,2,222768⟩,⟨114965,1,119039⟩]
def c141 : List Block := [⟨648,1,2508⟩,⟨16661,1,255⟩,⟨70720,1,126720⟩]
def c142 : List Block := [⟨648,1,2508⟩,⟨18741,1,1743⟩,⟨65536,2,98304⟩]
def c143 : List Block := [⟨648,1,2508⟩,⟨18741,1,1743⟩,⟨98304,2,118784⟩]
def c144 : List Block := [⟨648,1,2508⟩,⟨18773,1,26367⟩,⟨237570,2,24579⟩]
def c145 : List Block := [⟨648,1,2508⟩,⟨24597,1,196671⟩,⟨231426,2,222723⟩]
def c146 : List Block := [⟨648,1,2508⟩,⟨24597,1,196671⟩,⟨231714,2,222963⟩]
def c147 : List Block := [⟨648,1,2508⟩,⟨24597,1,196671⟩,⟨231746,2,198339⟩]
def c148 : List Block := [⟨648,1,2508⟩,⟨24855,1,209148⟩,⟨100384,2,120368⟩]
def c149 : List Block := [⟨648,1,2508⟩,⟨24917,1,221439⟩,⟨100384,2,120368⟩]
def c150 : List Block := [⟨648,1,2508⟩,⟨24917,1,221439⟩,⟨231426,2,222723⟩]
def c151 : List Block := [⟨648,1,2508⟩,⟨26647,1,210492⟩,⟨65856,2,123072⟩]
def c152 : List Block := [⟨648,1,2508⟩,⟨26647,1,210492⟩,⟨98592,2,119024⟩]
def c153 : List Block := [⟨648,1,2508⟩,⟨26709,1,222783⟩,⟨65794,2,110787⟩]
def c154 : List Block := [⟨648,1,2508⟩,⟨26709,1,222783⟩,⟨98304,2,118784⟩]
def c155 : List Block := [⟨648,1,2508⟩,⟨26709,1,222783⟩,⟨98592,2,119024⟩]
def c156 : List Block := [⟨648,1,2508⟩,⟨33056,2,20720⟩,⟨83989,1,99903⟩]
def c157 : List Block := [⟨648,1,2508⟩,⟨34848,2,22064⟩,⟨82197,1,98559⟩]
def c158 : List Block := [⟨648,1,2508⟩,⟨40992,2,217136⟩,⟨84247,1,112380⟩]
def c159 : List Block := [⟨648,1,2508⟩,⟨49429,1,20735⟩,⟨75842,2,185859⟩]
def c160 : List Block := [⟨648,1,2508⟩,⟨49429,1,20735⟩,⟨206914,2,22019⟩]
def c161 : List Block := [⟨648,1,2508⟩,⟨51221,1,22079⟩,⟨65536,2,98304⟩]
def c162 : List Block := [⟨648,1,2508⟩,⟨57365,1,217151⟩,⟨65856,2,123072⟩]
def c163 : List Block := [⟨648,1,2508⟩,⟨57365,1,217151⟩,⟨67586,2,112131⟩]
def c164 : List Block := [⟨648,1,2508⟩,⟨57365,1,217151⟩,⟨67874,2,112371⟩]
def c165 : List Block := [⟨648,1,2508⟩,⟨57365,1,217151⟩,⟨198978,2,218819⟩]
def covers := [c134,c135,c136,c137,c138,c139,c140,c141,c142,c143,c144,c145,c146,c147,c148,c149,c150,c151,c152,c153,c154,c155,c156,c157,c158,c159,c160,c161,c162,c163,c164,c165]
private def nodes : Array Node := #[.dual ⟨#[0,-1,0,1,-1,0,1,0,0],0⟩]
private def groups : List PartitionJobs := [(c134,[((.cut 0),0)]),(c135,[((.cut 0),0)]),(c136,[((.cut 0),0)]),(c137,[((.cut 0),0)]),(c138,[((.cut 0),0)]),(c139,[((.cut 0),0)]),(c140,[((.cut 0),0)]),(c141,[((.cut 0),0)]),(c142,[((.cut 0),0)]),(c143,[((.cut 0),0)]),(c144,[((.cut 0),0)]),(c145,[((.cut 0),0)]),(c146,[((.cut 0),0)]),(c147,[((.cut 0),0)]),(c148,[((.cut 0),0)]),(c149,[((.cut 0),0)]),(c150,[((.cut 0),0)]),(c151,[((.cut 0),0)]),(c152,[((.cut 0),0)]),(c153,[((.cut 0),0)]),(c154,[((.cut 0),0)]),(c155,[((.cut 0),0)]),(c156,[((.cut 0),0)]),(c157,[((.cut 0),0)]),(c158,[((.cut 0),0)]),(c159,[((.cut 0),0)]),(c160,[((.cut 0),0)]),(c161,[((.cut 0),0)]),(c162,[((.cut 0),0)]),(c163,[((.cut 0),0)]),(c164,[((.cut 0),0)]),(c165,[((.cut 0),0)])]
private theorem checked : groups.all (partitionTest record.model nodes 4)=true := by decide +kernel
theorem rejects : Rejects record.model covers := rejects_partitionTests checked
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
def t160 : RejectedPartition record.model := ⟨c160,rejects _ (by decide +kernel)⟩
def t161 : RejectedPartition record.model := ⟨c161,rejects _ (by decide +kernel)⟩
def t162 : RejectedPartition record.model := ⟨c162,rejects _ (by decide +kernel)⟩
def t163 : RejectedPartition record.model := ⟨c163,rejects _ (by decide +kernel)⟩
def t164 : RejectedPartition record.model := ⟨c164,rejects _ (by decide +kernel)⟩
def t165 : RejectedPartition record.model := ⟨c165,rejects _ (by decide +kernel)⟩
end PolygonDissection.ExteriorPortWords.Search.HeavyS2P1L38.ZEGT134To165
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS2P1L38.ZEGT134To165.rejects
