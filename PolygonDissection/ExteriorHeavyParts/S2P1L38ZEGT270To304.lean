import PolygonDissection.ExteriorHeavyParts.S2P1L38Data
import PolygonDissection.ExteriorAllBans
import PolygonDissection.ExteriorOddBan
import PolygonDissection.ExteriorPartitionRows
import PolygonDissection.ExteriorGroupedJobs
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS2P1L38.ZEGT270To304
open OddDual
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def c270 : List Block := [⟨8200,2,196620⟩,⟨18741,1,1743⟩,⟨198208,1,221824⟩]
def c271 : List Block := [⟨8200,2,196620⟩,⟨18741,1,1743⟩,⟨230080,1,211392⟩]
def c272 : List Block := [⟨8200,2,196620⟩,⟨18741,1,1743⟩,⟨230592,1,211776⟩]
def c274 : List Block := [⟨8200,2,196620⟩,⟨18773,1,26367⟩,⟨230018,1,223683⟩]
def c275 : List Block := [⟨8200,2,196620⟩,⟨18773,1,26367⟩,⟨230530,1,224067⟩]
def c276 : List Block := [⟨8200,2,196620⟩,⟨49429,1,20735⟩,⟨198146,1,209539⟩]
def c278 : List Block := [⟨8200,2,196620⟩,⟨49429,1,20735⟩,⟨199842,1,212339⟩]
def c279 : List Block := [⟨8200,2,196620⟩,⟨49429,1,20735⟩,⟨203842,1,219395⟩]
def c280 : List Block := [⟨8256,2,221184⟩,⟨18717,1,1779⟩,⟨98976,1,121328⟩]
def c281 : List Block := [⟨8256,2,221184⟩,⟨18717,1,1779⟩,⟨99488,1,121712⟩]
def c282 : List Block := [⟨8256,2,221184⟩,⟨18717,1,1779⟩,⟨198176,1,197296⟩]
def c283 : List Block := [⟨8256,2,221184⟩,⟨66178,1,113091⟩,⟨182293,1,185919⟩]
def c284 : List Block := [⟨8256,2,221184⟩,⟨66178,1,113091⟩,⟨182557,1,186099⟩]
def c285 : List Block := [⟨8256,2,221184⟩,⟨66442,1,112911⟩,⟨182293,1,185919⟩]
def c286 : List Block := [⟨8256,2,221184⟩,⟨66690,1,113475⟩,⟨182557,1,186099⟩]
def c288 : List Block := [⟨8256,2,221184⟩,⟨84247,1,112380⟩,⟨164488,1,186828⟩]
def c289 : List Block := [⟨8256,2,221184⟩,⟨84247,1,112380⟩,⟨165000,1,187212⟩]
def c290 : List Block := [⟨8458,2,209103⟩,⟨18453,1,1599⟩,⟨230080,1,211392⟩]
def c291 : List Block := [⟨8458,2,209103⟩,⟨66720,1,101232⟩,⟨182293,1,185919⟩]
def c292 : List Block := [⟨8488,2,196860⟩,⟨18453,1,1599⟩,⟨230080,1,211392⟩]
def c293 : List Block := [⟨8488,2,196860⟩,⟨51221,1,22079⟩,⟨66690,1,113475⟩]
def c294 : List Block := [⟨8520,2,221388⟩,⟨66720,1,101232⟩,⟨182293,1,185919⟩]
def c295 : List Block := [⟨8842,1,211407⟩,⟨16661,1,255⟩,⟨70720,1,126720⟩]
def c296 : List Block := [⟨8842,1,211407⟩,⟨18741,1,1743⟩,⟨98304,2,118784⟩]
def c297 : List Block := [⟨8842,1,211407⟩,⟨65856,2,123072⟩,⟨182293,1,185919⟩]
def c298 : List Block := [⟨8904,1,223692⟩,⟨18741,1,1743⟩,⟨98304,2,118784⟩]
def c299 : List Block := [⟨8904,1,223692⟩,⟨65794,2,110787⟩,⟨182293,1,185919⟩]
def c300 : List Block := [⟨8904,1,223692⟩,⟨84247,1,112380⟩,⟨163840,2,184320⟩]
def c301 : List Block := [⟨9354,1,211791⟩,⟨18741,1,1743⟩,⟨98304,2,118784⟩]
def c302 : List Block := [⟨9354,1,211791⟩,⟨33056,2,20720⟩,⟨83989,1,99903⟩]
def c303 : List Block := [⟨9354,1,211791⟩,⟨49429,1,20735⟩,⟨67616,2,99888⟩]
def c304 : List Block := [⟨9384,1,199548⟩,⟨65794,2,110787⟩,⟨182293,1,185919⟩]
def covers := [c270,c271,c272,c274,c275,c276,c278,c279,c280,c281,c282,c283,c284,c285,c286,c288,c289,c290,c291,c292,c293,c294,c295,c296,c297,c298,c299,c300,c301,c302,c303,c304]
private def nodes : Array Node := #[.dual ⟨#[0,0,0,0,0,0,0,0,0],8192⟩,.dual ⟨#[0,0,0,0,0,0,0,0,0],64⟩,.palette #[5,1,5,3,5,5,17,17,11,1,17,11,1,13,14,17,17,17],.palette #[5,1,5,3,5,5,17,10,11,12,10,11,12,13,14,17,17,17],.palette #[11,12,11,3,11,11,17,10,11,12,10,11,12,13,14,17,17,17],.dual ⟨#[0,0,0,0,0,0,0,0,0],16⟩,.dual ⟨#[0,0,0,0,0,0,0,0,0],4⟩,.dual ⟨#[0,0,-1,0,-1,1,1,0,0],0⟩,.pivot 9 [(⟨4,9,true⟩,7),(⟨5,9,false⟩,7)],.pivot 0 [(⟨0,7,false⟩,8),(⟨0,14,true⟩,8)],.pivot 0 [(⟨0,6,true⟩,8),(⟨0,14,true⟩,8)],.pivot 13 [(⟨6,13,true⟩,9),(⟨7,13,false⟩,10)],.dual ⟨#[-1,0,0,1,0,0,0,0,0],0⟩,.dual ⟨#[0,0,0,0,0,0,0,0,0],256⟩,.dual ⟨#[0,-1,0,1,-1,0,1,0,0],0⟩,.palette #[4,17,4,3,4,17,6,17,15,6,17,17,6,13,14,15,17,17],.dual ⟨#[0,0,0,0,0,0,0,-1,-1],8192⟩,.dual ⟨#[-1,0,1,1,-1,1,-1,-1,-1],128⟩,.dual ⟨#[-1,-1,1,1,0,0,0,0,0],0⟩,.dual ⟨#[0,0,0,0,0,0,0,0,0],4096⟩,.dual ⟨#[0,0,-1,1,0,0,0,0,0],0⟩,.dual ⟨#[0,0,-1,1,-1,0,1,0,0],0⟩,.palette #[11,17,11,11,11,10,13,10,11,17,10,11,17,13,14,16,16,17],.dual ⟨#[-1,0,-1,1,0,1,0,0,0],0⟩,.palette #[17,16,17,12,17,12,13,9,12,9,12,17,12,13,14,17,16,17],.palette #[17,16,17,16,17,12,13,9,9,9,12,17,12,13,14,17,16,17],.palette #[17,16,17,17,17,5,13,10,11,12,10,11,12,13,14,17,16,17],.palette #[11,16,11,11,11,12,13,16,11,12,16,11,12,13,14,17,16,17],.dual ⟨#[-1,0,-1,1,-1,1,1,-1,1],0⟩,.palette #[16,16,16,17,16,5,13,10,11,12,10,11,12,13,14,17,16,17],.palette #[16,16,16,10,16,12,13,10,16,12,10,16,12,13,14,17,16,17],.palette #[0,0,0,1,0,2,3,1,0,2,1,0,2,3,4,5,0,5],.dual ⟨#[0,-1,-1,1,-1,1,1,1,-1],0⟩,.dual ⟨#[0,-1,-1,1,-1,1,1,-1,1],0⟩,.pivot 3 [(⟨3,9,false⟩,31),(⟨3,12,true⟩,32),(⟨3,15,true⟩,33)],.pivot 3 [(⟨3,6,false⟩,31),(⟨3,12,true⟩,32),(⟨3,15,true⟩,33)],.palette #[0,0,0,1,0,2,3,4,0,2,4,0,2,3,5,1,0,1],.pivot 3 [(⟨3,6,false⟩,32),(⟨3,9,false⟩,32),(⟨3,15,true⟩,36)],.pivot 3 [(⟨3,6,false⟩,33),(⟨3,9,false⟩,33),(⟨3,12,true⟩,36)],.pivot 2 [(⟨2,6,true⟩,34),(⟨2,9,true⟩,35),(⟨2,12,false⟩,37),(⟨2,15,false⟩,38)],.pivot 1 [(⟨0,1,true⟩,8),(⟨1,3,false⟩,8)],.dual ⟨#[1,-1,1,-1,-1,-1,1,-1,-1],0⟩,.dual ⟨#[-1,1,1,-1,-1,-1,1,-1,-1],0⟩,.palette #[0,1,0,1,2,3,4,3,1,4,3,2,4,1,5,2,3,0],.pivot 12 [(⟨0,12,true⟩,41),(⟨1,12,false⟩,41),(⟨2,12,true⟩,42),(⟨3,12,false⟩,43),(⟨12,17,true⟩,42)],.palette #[0,1,2,1,2,3,4,3,1,4,3,0,4,1,5,0,3,2],.pivot 12 [(⟨0,12,true⟩,45),(⟨1,12,false⟩,41),(⟨2,12,true⟩,42),(⟨3,12,false⟩,42),(⟨12,17,true⟩,42)],.pivot 4 [(⟨4,9,true⟩,44),(⟨4,15,true⟩,46)],.palette #[11,12,11,3,11,5,17,17,13,17,12,11,12,13,14,17,17,17],.dual ⟨#[-1,0,0,0,0,1,0,0,0],0⟩,.pivot 9 [(⟨0,9,true⟩,49),(⟨1,9,false⟩,49)],.pivot 3 [(⟨2,3,true⟩,48),(⟨3,5,false⟩,50)],.pivot 4 [(⟨4,9,true⟩,41),(⟨4,15,true⟩,41)],.pivot 2 [(⟨2,14,false⟩,52),(⟨2,17,false⟩,52)],.pivot 0 [(⟨0,10,false⟩,47),(⟨0,12,true⟩,53)],.palette #[0,1,2,1,0,3,4,1,2,1,4,5,4,1,6,5,4,5],.dual ⟨#[-1,-1,0,1,-1,1,1,-1,-1],0⟩,.pivot 0 [(⟨0,3,true⟩,55),(⟨0,6,true⟩,56),(⟨0,7,false⟩,56)],.pivot 0 [(⟨0,2,false⟩,16),(⟨0,17,false⟩,8)],.pivot 1 [(⟨1,3,false⟩,58),(⟨1,17,true⟩,8)],.dual ⟨#[0,-1,0,1,0,0,0,0,0],0⟩,.pivot 2 [(⟨2,14,false⟩,8),(⟨2,17,false⟩,8)],.palette #[4,13,4,13,4,5,17,13,15,17,13,16,17,13,14,15,16,17],.dual ⟨#[-1,1,0,1,-1,1,-1,-1,-1],128⟩,.dual ⟨#[0,0,0,0,-1,0,1,0,-1],16384⟩,.palette #[4,16,4,5,4,5,6,13,16,6,13,17,6,13,14,17,16,17],.dual ⟨#[1,1,-1,-1,-1,-1,1,-1,-1],0⟩,.palette #[0,1,2,3,2,3,4,3,1,4,3,0,4,3,5,0,1,2],.palette #[0,1,0,2,0,2,3,4,1,3,4,0,3,4,5,0,1,0],.pivot 9 [(⟨2,9,true⟩,66),(⟨3,9,false⟩,66),(⟨4,9,true⟩,41),(⟨5,9,false⟩,67),(⟨9,17,true⟩,68)],.palette #[0,1,2,3,0,3,4,3,1,4,3,2,4,3,5,2,1,0],.pivot 9 [(⟨2,9,true⟩,70),(⟨3,9,false⟩,66),(⟨4,9,true⟩,41),(⟨5,9,false⟩,41),(⟨9,17,true⟩,68)],.pivot 0 [(⟨0,12,true⟩,69),(⟨0,15,true⟩,71)]]
private def groups : List PartitionJobs := [(c270,[((.cut 0),0)]),(c271,[((.cut 0),1)]),(c272,[((.cut 1),2),((.cut 13),3),((.cut 3),4),(.anchor,5),(.half,6)]),(c274,[((.cut 0),11)]),(c275,[((.cut 1),12),((.cut 13),0),((.cut 3),0),(.anchor,13),(.half,14)]),(c276,[((.cut 0),12)]),(c278,[((.cut 1),15),((.cut 13),0),((.cut 3),16),(.anchor,17),(.half,18)]),(c279,[((.cut 0),19)]),(c280,[((.cut 0),20)]),(c281,[((.cut 1),5),((.cut 13),21),((.cut 3),22),(.anchor,6),(.half,23)]),(c282,[((.cut 1),5),((.cut 13),21),((.cut 3),16),(.anchor,6),(.half,23)]),(c283,[((.cut 0),24)]),(c284,[((.cut 0),8)]),(c285,[((.cut 0),25)]),(c286,[((.cut 1),12),((.cut 13),26),((.cut 3),27),(.anchor,14),(.half,28)]),(c288,[((.cut 0),8)]),(c289,[((.cut 1),14),((.cut 13),29),((.cut 3),30),(.anchor,12),(.half,39)]),(c290,[((.cut 0),40)]),(c291,[((.cut 1),21),((.cut 13),0),((.cut 3),16),(.anchor,13),(.half,47)]),(c292,[((.cut 0),51)]),(c293,[((.cut 0),49)]),(c294,[((.cut 1),21),((.cut 13),0),((.cut 3),16),(.anchor,13),(.half,54)]),(c295,[((.cut 1),1),((.cut 13),16),((.cut 3),16),(.anchor,57),(.half,5)]),(c296,[((.cut 0),16)]),(c297,[((.cut 0),59)]),(c298,[((.cut 0),60)]),(c299,[((.cut 0),61)]),(c300,[((.cut 0),8)]),(c301,[((.cut 0),16)]),(c302,[((.cut 1),62),((.cut 13),16),((.cut 3),16),(.anchor,63),(.half,5)]),(c303,[((.cut 1),62),((.cut 13),64),((.cut 3),16),(.anchor,63),(.half,5)]),(c304,[((.cut 1),65),((.cut 13),0),((.cut 3),0),(.anchor,13),(.half,72)])]
private theorem checked : groups.all (partitionTest record.model nodes 4)=true := by decide +kernel
theorem rejects : Rejects record.model covers := rejects_partitionTests checked
def t270 : RejectedPartition record.model := ⟨c270,rejects _ (by decide +kernel)⟩
def t271 : RejectedPartition record.model := ⟨c271,rejects _ (by decide +kernel)⟩
def t272 : RejectedPartition record.model := ⟨c272,rejects _ (by decide +kernel)⟩
def t274 : RejectedPartition record.model := ⟨c274,rejects _ (by decide +kernel)⟩
def t275 : RejectedPartition record.model := ⟨c275,rejects _ (by decide +kernel)⟩
def t276 : RejectedPartition record.model := ⟨c276,rejects _ (by decide +kernel)⟩
def t278 : RejectedPartition record.model := ⟨c278,rejects _ (by decide +kernel)⟩
def t279 : RejectedPartition record.model := ⟨c279,rejects _ (by decide +kernel)⟩
def t280 : RejectedPartition record.model := ⟨c280,rejects _ (by decide +kernel)⟩
def t281 : RejectedPartition record.model := ⟨c281,rejects _ (by decide +kernel)⟩
def t282 : RejectedPartition record.model := ⟨c282,rejects _ (by decide +kernel)⟩
def t283 : RejectedPartition record.model := ⟨c283,rejects _ (by decide +kernel)⟩
def t284 : RejectedPartition record.model := ⟨c284,rejects _ (by decide +kernel)⟩
def t285 : RejectedPartition record.model := ⟨c285,rejects _ (by decide +kernel)⟩
def t286 : RejectedPartition record.model := ⟨c286,rejects _ (by decide +kernel)⟩
def t288 : RejectedPartition record.model := ⟨c288,rejects _ (by decide +kernel)⟩
def t289 : RejectedPartition record.model := ⟨c289,rejects _ (by decide +kernel)⟩
def t290 : RejectedPartition record.model := ⟨c290,rejects _ (by decide +kernel)⟩
def t291 : RejectedPartition record.model := ⟨c291,rejects _ (by decide +kernel)⟩
def t292 : RejectedPartition record.model := ⟨c292,rejects _ (by decide +kernel)⟩
def t293 : RejectedPartition record.model := ⟨c293,rejects _ (by decide +kernel)⟩
def t294 : RejectedPartition record.model := ⟨c294,rejects _ (by decide +kernel)⟩
def t295 : RejectedPartition record.model := ⟨c295,rejects _ (by decide +kernel)⟩
def t296 : RejectedPartition record.model := ⟨c296,rejects _ (by decide +kernel)⟩
def t297 : RejectedPartition record.model := ⟨c297,rejects _ (by decide +kernel)⟩
def t298 : RejectedPartition record.model := ⟨c298,rejects _ (by decide +kernel)⟩
def t299 : RejectedPartition record.model := ⟨c299,rejects _ (by decide +kernel)⟩
def t300 : RejectedPartition record.model := ⟨c300,rejects _ (by decide +kernel)⟩
def t301 : RejectedPartition record.model := ⟨c301,rejects _ (by decide +kernel)⟩
def t302 : RejectedPartition record.model := ⟨c302,rejects _ (by decide +kernel)⟩
def t303 : RejectedPartition record.model := ⟨c303,rejects _ (by decide +kernel)⟩
def t304 : RejectedPartition record.model := ⟨c304,rejects _ (by decide +kernel)⟩
end PolygonDissection.ExteriorPortWords.Search.HeavyS2P1L38.ZEGT270To304
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS2P1L38.ZEGT270To304.rejects
