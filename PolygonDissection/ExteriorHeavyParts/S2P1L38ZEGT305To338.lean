import PolygonDissection.ExteriorHeavyParts.S2P1L38Data
import PolygonDissection.ExteriorAllBans
import PolygonDissection.ExteriorOddBan
import PolygonDissection.ExteriorPartitionRows
import PolygonDissection.ExteriorGroupedJobs
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS2P1L38.ZEGT305To338
open OddDual
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def c305 : List Block := [⟨9384,1,199548⟩,⟨65856,2,123072⟩,⟨182293,1,185919⟩]
def c306 : List Block := [⟨9416,1,224076⟩,⟨18741,1,1743⟩,⟨98304,2,118784⟩]
def c307 : List Block := [⟨9416,1,224076⟩,⟨33056,2,20720⟩,⟨83989,1,99903⟩]
def c308 : List Block := [⟨9416,1,224076⟩,⟨84247,1,112380⟩,⟨163840,2,184320⟩]
def c309 : List Block := [⟨9674,1,220047⟩,⟨32768,2,20480⟩,⟨83989,1,99903⟩]
def c310 : List Block := [⟨9794,1,217731⟩,⟨18717,1,1779⟩,⟨32768,2,20480⟩]
def c311 : List Block := [⟨9794,1,217731⟩,⟨32768,2,20480⟩,⟨82197,1,98559⟩]
def c312 : List Block := [⟨10922,1,212991⟩,⟨16661,1,255⟩,⟨70720,1,126720⟩]
def c313 : List Block := [⟨16661,1,255⟩,⟨41640,1,219644⟩,⟨70720,1,126720⟩]
def c314 : List Block := [⟨16661,1,255⟩,⟨66178,1,113091⟩,⟨136256,1,192256⟩]
def c315 : List Block := [⟨16661,1,255⟩,⟨68234,1,114639⟩,⟨136256,1,192256⟩]
def c316 : List Block := [⟨16661,1,255⟩,⟨70720,1,126720⟩,⟨164488,1,186828⟩]
def c317 : List Block := [⟨16661,1,255⟩,⟨70720,1,126720⟩,⟨166568,1,188412⟩]
def c318 : List Block := [⟨16661,1,255⟩,⟨70720,1,126720⟩,⟨172682,1,125391⟩]
def c320 : List Block := [⟨18717,1,1779⟩,⟨32768,2,20480⟩,⟨74434,1,186819⟩]
def c321 : List Block := [⟨18717,1,1779⟩,⟨32768,2,20480⟩,⟨74946,1,187203⟩]
def c322 : List Block := [⟨18717,1,1779⟩,⟨32768,2,20480⟩,⟨205506,1,22979⟩]
def c323 : List Block := [⟨18717,1,1779⟩,⟨32768,2,20480⟩,⟨206018,1,23363⟩]
def c324 : List Block := [⟨18717,1,1779⟩,⟨33440,1,23024⟩,⟨65536,2,98304⟩]
def c325 : List Block := [⟨18717,1,1779⟩,⟨33952,1,23408⟩,⟨65536,2,98304⟩]
def c326 : List Block := [⟨18717,1,1779⟩,⟨40992,2,217136⟩,⟨66240,1,125376⟩]
def c327 : List Block := [⟨18717,1,1779⟩,⟨40992,2,217136⟩,⟨66752,1,125760⟩]
def c328 : List Block := [⟨18717,1,1779⟩,⟨65536,2,98304⟩,⟨140834,1,111283⟩]
def c329 : List Block := [⟨18717,1,1779⟩,⟨65536,2,98304⟩,⟨140896,1,123568⟩]
def c330 : List Block := [⟨18717,1,1779⟩,⟨65536,2,98304⟩,⟨172706,1,125427⟩]
def c331 : List Block := [⟨18717,1,1779⟩,⟨65536,2,98304⟩,⟨172768,1,113136⟩]
def c332 : List Block := [⟨18717,1,1779⟩,⟨65536,2,98304⟩,⟨173218,1,125811⟩]
def c333 : List Block := [⟨18717,1,1779⟩,⟨65536,2,98304⟩,⟨173280,1,113520⟩]
def c334 : List Block := [⟨18717,1,1779⟩,⟨66178,1,113091⟩,⟨172096,2,110592⟩]
def c335 : List Block := [⟨18717,1,1779⟩,⟨66240,1,125376⟩,⟨172034,2,122883⟩]
def c337 : List Block := [⟨18717,1,1779⟩,⟨66752,1,125760⟩,⟨172034,2,122883⟩]
def c338 : List Block := [⟨24597,1,196671⟩,⟨32768,2,20480⟩,⟨197570,1,219395⟩]
def covers := [c305,c306,c307,c308,c309,c310,c311,c312,c313,c314,c315,c316,c317,c318,c320,c321,c322,c323,c324,c325,c326,c327,c328,c329,c330,c331,c332,c333,c334,c335,c337,c338]
private def nodes : Array Node := #[.palette #[4,1,4,5,4,5,16,13,16,1,13,17,1,13,14,17,16,17],.dual ⟨#[0,0,0,0,0,0,0,0,0],8192⟩,.dual ⟨#[0,0,0,0,0,0,0,-1,-1],8192⟩,.dual ⟨#[0,0,0,0,0,0,0,0,0],256⟩,.dual ⟨#[1,-1,1,-1,-1,-1,1,-1,-1],0⟩,.dual ⟨#[1,1,-1,-1,-1,-1,1,-1,-1],0⟩,.pivot 2 [(⟨2,4,false⟩,4),(⟨2,9,true⟩,5),(⟨2,17,false⟩,4)],.pivot 4 [(⟨2,4,false⟩,4),(⟨4,9,true⟩,4)],.pivot 3 [(⟨3,5,false⟩,6),(⟨3,9,false⟩,5),(⟨3,17,true⟩,7)],.pivot 0 [(⟨0,10,false⟩,8),(⟨0,12,true⟩,8)],.dual ⟨#[0,0,0,0,0,0,0,0,0],4⟩,.dual ⟨#[0,-1,0,1,-1,0,1,0,0],0⟩,.palette #[11,17,11,10,11,11,13,10,11,17,10,11,17,13,14,16,16,17],.dual ⟨#[0,0,0,0,0,0,0,0,0],16⟩,.dual ⟨#[-1,-1,0,1,0,1,0,0,0],0⟩,.dual ⟨#[0,0,0,0,0,0,0,0,0],4096⟩,.dual ⟨#[1,-1,0,1,-1,1,-1,-1,-1],64⟩,.palette #[16,16,16,13,16,5,13,10,11,12,10,11,12,13,14,17,16,17],.palette #[16,16,16,10,16,12,13,10,16,12,10,16,12,13,14,17,16,17],.dual ⟨#[-1,0,0,1,0,0,0,0,0],0⟩,.palette #[0,0,0,1,0,2,3,1,0,2,1,0,2,3,4,5,0,5],.dual ⟨#[0,-1,-1,1,-1,1,1,-1,1],0⟩,.dual ⟨#[0,-1,-1,1,-1,1,1,1,-1],0⟩,.pivot 3 [(⟨3,9,false⟩,20),(⟨3,13,false⟩,21),(⟨3,16,false⟩,22)],.pivot 3 [(⟨3,6,false⟩,20),(⟨3,13,false⟩,21),(⟨3,16,false⟩,22)],.palette #[0,0,0,1,0,2,1,3,0,2,3,0,2,1,4,5,0,5],.pivot 3 [(⟨3,6,false⟩,21),(⟨3,9,false⟩,21),(⟨3,16,false⟩,25)],.pivot 3 [(⟨3,6,false⟩,22),(⟨3,9,false⟩,22),(⟨3,13,false⟩,25)],.pivot 2 [(⟨2,6,true⟩,23),(⟨2,9,true⟩,24),(⟨2,13,true⟩,26),(⟨2,16,true⟩,27)],.dual ⟨#[0,0,0,0,0,0,0,-1,0],64⟩,.dual ⟨#[1,0,0,0,-1,0,-1,-1,1],0⟩,.dual ⟨#[0,0,0,0,-1,0,0,-1,0],0⟩,.palette #[8,17,8,9,8,9,16,9,8,9,16,17,16,13,14,13,16,17],.dual ⟨#[0,-1,1,1,-1,1,-1,-1,-1],236⟩,.pivot 8 [(⟨8,11,true⟩,32),(⟨8,14,false⟩,33),(⟨8,16,false⟩,33)],.pivot 6 [(⟨2,6,true⟩,34),(⟨4,6,true⟩,34)],.dual ⟨#[0,-1,1,1,-1,1,-1,-1,-1],128⟩,.pivot 8 [(⟨8,11,true⟩,32),(⟨8,14,false⟩,36),(⟨8,16,false⟩,36)],.palette #[2,17,2,13,8,13,16,13,8,13,16,17,16,13,14,13,16,17],.pivot 4 [(⟨2,4,false⟩,37),(⟨4,7,false⟩,38)],.dual ⟨#[0,-1,1,1,-1,1,-1,-1,-1],64⟩,.pivot 8 [(⟨8,11,true⟩,32),(⟨8,14,false⟩,40),(⟨8,16,false⟩,40)],.pivot 4 [(⟨2,4,false⟩,41),(⟨4,6,true⟩,38)],.pivot 3 [(⟨3,5,false⟩,35),(⟨3,6,false⟩,39),(⟨3,7,true⟩,42)],.dual ⟨#[0,0,0,0,0,0,0,0,0],64⟩,.palette #[8,16,8,16,8,5,17,16,8,16,12,16,12,13,14,13,16,17],.palette #[0,1,2,1,0,3,4,1,2,1,4,1,4,5,6,5,1,4],.dual ⟨#[-1,-1,0,1,0,0,0,0,0],0⟩,.pivot 0 [(⟨0,3,true⟩,46),(⟨0,6,true⟩,47),(⟨0,7,false⟩,47)],.dual ⟨#[0,-1,0,1,0,0,0,0,0],0⟩,.palette #[0,1,0,2,3,2,4,2,3,2,4,2,4,1,5,2,4,2],.dual ⟨#[0,-1,-1,1,0,0,0,0,0],0⟩,.pivot 2 [(⟨2,5,true⟩,50),(⟨2,6,true⟩,51),(⟨2,7,false⟩,51)],.dual ⟨#[0,0,0,-1,-1,0,1,-1,-1],0⟩,.palette #[8,13,8,13,8,5,16,13,8,13,12,11,12,13,14,13,16,13],.palette #[0,1,2,1,0,3,4,1,2,1,4,5,4,1,6,1,4,1],.pivot 0 [(⟨0,3,true⟩,55),(⟨0,6,true⟩,47),(⟨0,7,false⟩,47)],.dual ⟨#[-1,0,-1,1,0,1,0,0,0],0⟩,.dual ⟨#[0,0,0,0,-1,0,1,-1,0],8192⟩,.dual ⟨#[0,0,-1,1,0,0,0,0,0],0⟩,.dual ⟨#[0,0,-1,1,-1,0,1,0,0],0⟩,.dual ⟨#[-1,0,-1,1,0,1,0,0,-1],0⟩,.palette #[4,17,4,4,4,5,16,16,11,17,16,11,17,13,14,13,16,17],.palette #[4,17,4,4,4,5,16,10,11,12,10,11,12,13,14,13,16,17],.palette #[11,17,11,11,11,5,16,10,11,17,10,11,17,13,14,13,16,17],.dual ⟨#[0,0,0,0,-1,0,1,0,-1],16384⟩,.palette #[11,13,11,11,11,12,16,10,11,12,10,11,12,13,14,13,16,13]]
private def groups : List PartitionJobs := [(c305,[((.cut 1),0),((.cut 13),1),((.cut 3),2),(.anchor,3),(.half,9)]),(c306,[((.cut 1),10),((.cut 13),11),((.cut 3),12),(.anchor,13),(.half,14)]),(c307,[((.cut 1),10),((.cut 13),15),((.cut 3),2),(.anchor,16),(.half,13)]),(c308,[((.cut 1),11),((.cut 13),17),((.cut 3),18),(.anchor,19),(.half,28)]),(c309,[((.cut 0),29)]),(c310,[((.cut 0),30)]),(c311,[((.cut 0),31)]),(c312,[((.cut 0),2)]),(c313,[((.cut 0),43)]),(c314,[((.cut 0),19)]),(c315,[((.cut 1),44),((.cut 13),44),((.cut 3),45),(.anchor,48),(.half,13)]),(c316,[((.cut 0),49)]),(c317,[((.cut 1),44),((.cut 13),2),((.cut 3),2),(.anchor,52),(.half,19)]),(c318,[((.cut 1),44),((.cut 13),53),((.cut 3),54),(.anchor,56),(.half,13)]),(c320,[((.cut 0),19)]),(c321,[((.cut 1),19),((.cut 13),19),((.cut 3),2),(.anchor,10),(.half,57)]),(c322,[((.cut 0),19)]),(c323,[((.cut 0),58)]),(c324,[((.cut 0),59)]),(c325,[((.cut 1),13),((.cut 13),60),((.cut 3),2),(.anchor,10),(.half,61)]),(c326,[((.cut 0),44)]),(c327,[((.cut 1),62),((.cut 13),63),((.cut 3),64),(.anchor,10),(.half,13)]),(c328,[((.cut 0),2)]),(c329,[((.cut 0),65)]),(c330,[((.cut 0),2)]),(c331,[((.cut 0),59)]),(c332,[((.cut 0),2)]),(c333,[((.cut 1),13),((.cut 13),60),((.cut 3),65),(.anchor,10),(.half,61)]),(c334,[((.cut 0),19)]),(c335,[((.cut 0),53)]),(c337,[((.cut 0),66)]),(c338,[((.cut 0),58)])]
private theorem checked : groups.all (partitionTest record.model nodes 4)=true := by decide +kernel
theorem rejects : Rejects record.model covers := rejects_partitionTests checked
def t305 : RejectedPartition record.model := ⟨c305,rejects _ (by decide +kernel)⟩
def t306 : RejectedPartition record.model := ⟨c306,rejects _ (by decide +kernel)⟩
def t307 : RejectedPartition record.model := ⟨c307,rejects _ (by decide +kernel)⟩
def t308 : RejectedPartition record.model := ⟨c308,rejects _ (by decide +kernel)⟩
def t309 : RejectedPartition record.model := ⟨c309,rejects _ (by decide +kernel)⟩
def t310 : RejectedPartition record.model := ⟨c310,rejects _ (by decide +kernel)⟩
def t311 : RejectedPartition record.model := ⟨c311,rejects _ (by decide +kernel)⟩
def t312 : RejectedPartition record.model := ⟨c312,rejects _ (by decide +kernel)⟩
def t313 : RejectedPartition record.model := ⟨c313,rejects _ (by decide +kernel)⟩
def t314 : RejectedPartition record.model := ⟨c314,rejects _ (by decide +kernel)⟩
def t315 : RejectedPartition record.model := ⟨c315,rejects _ (by decide +kernel)⟩
def t316 : RejectedPartition record.model := ⟨c316,rejects _ (by decide +kernel)⟩
def t317 : RejectedPartition record.model := ⟨c317,rejects _ (by decide +kernel)⟩
def t318 : RejectedPartition record.model := ⟨c318,rejects _ (by decide +kernel)⟩
def t320 : RejectedPartition record.model := ⟨c320,rejects _ (by decide +kernel)⟩
def t321 : RejectedPartition record.model := ⟨c321,rejects _ (by decide +kernel)⟩
def t322 : RejectedPartition record.model := ⟨c322,rejects _ (by decide +kernel)⟩
def t323 : RejectedPartition record.model := ⟨c323,rejects _ (by decide +kernel)⟩
def t324 : RejectedPartition record.model := ⟨c324,rejects _ (by decide +kernel)⟩
def t325 : RejectedPartition record.model := ⟨c325,rejects _ (by decide +kernel)⟩
def t326 : RejectedPartition record.model := ⟨c326,rejects _ (by decide +kernel)⟩
def t327 : RejectedPartition record.model := ⟨c327,rejects _ (by decide +kernel)⟩
def t328 : RejectedPartition record.model := ⟨c328,rejects _ (by decide +kernel)⟩
def t329 : RejectedPartition record.model := ⟨c329,rejects _ (by decide +kernel)⟩
def t330 : RejectedPartition record.model := ⟨c330,rejects _ (by decide +kernel)⟩
def t331 : RejectedPartition record.model := ⟨c331,rejects _ (by decide +kernel)⟩
def t332 : RejectedPartition record.model := ⟨c332,rejects _ (by decide +kernel)⟩
def t333 : RejectedPartition record.model := ⟨c333,rejects _ (by decide +kernel)⟩
def t334 : RejectedPartition record.model := ⟨c334,rejects _ (by decide +kernel)⟩
def t335 : RejectedPartition record.model := ⟨c335,rejects _ (by decide +kernel)⟩
def t337 : RejectedPartition record.model := ⟨c337,rejects _ (by decide +kernel)⟩
def t338 : RejectedPartition record.model := ⟨c338,rejects _ (by decide +kernel)⟩
end PolygonDissection.ExteriorPortWords.Search.HeavyS2P1L38.ZEGT305To338
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS2P1L38.ZEGT305To338.rejects
