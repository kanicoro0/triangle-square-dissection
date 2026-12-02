import PolygonDissection.ExteriorHeavyParts.S2P1L158Data
import PolygonDissection.ExteriorAllBans
import PolygonDissection.ExteriorOddBan
import PolygonDissection.ExteriorPartitionRows
import PolygonDissection.ExteriorGroupedJobs
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS2P1L158.ZEGT273To309
open OddDual
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def c273 : List Block := [⟨26647,1,198204⟩,⟨32768,2,12288⟩,⟨67016,1,113548⟩]
def c274 : List Block := [⟨26647,1,198204⟩,⟨32768,2,12288⟩,⟨132232,1,166732⟩]
def c275 : List Block := [⟨26647,1,198204⟩,⟨32768,2,12288⟩,⟨197576,1,211212⟩]
def c276 : List Block := [⟨26647,1,198204⟩,⟨32768,2,12288⟩,⟨198208,1,176768⟩]
def c277 : List Block := [⟨26709,1,222783⟩,⟨33026,2,110787⟩,⟨66696,1,23372⟩]
def c278 : List Block := [⟨26709,1,222783⟩,⟨33026,2,110787⟩,⟨132232,1,166732⟩]
def c279 : List Block := [⟨26709,1,222783⟩,⟨33026,2,110787⟩,⟨197256,1,186828⟩]
def c280 : List Block := [⟨26709,1,222783⟩,⟨33674,1,112911⟩,⟨196608,2,184320⟩]
def c281 : List Block := [⟨32768,2,12288⟩,⟨67010,1,113539⟩,⟨149525,1,165439⟩]
def c282 : List Block := [⟨32768,2,12288⟩,⟨74698,1,178447⟩,⟨149525,1,165439⟩]
def c283 : List Block := [⟨32768,2,12288⟩,⟨75330,1,209539⟩,⟨149525,1,165439⟩]
def c284 : List Block := [⟨33026,2,110787⟩,⟨90133,1,217151⟩,⟨136256,1,192256⟩]
def c285 : List Block := [⟨33026,2,110787⟩,⟨90133,1,217151⟩,⟨138312,1,190732⟩]
def c286 : List Block := [⟨33026,2,110787⟩,⟨92189,1,218675⟩,⟨132256,1,166768⟩]
def c287 : List Block := [⟨33410,1,14787⟩,⟨74056,2,176332⟩,⟨149525,1,165439⟩]
def c288 : List Block := [⟨33922,1,15171⟩,⟨82197,1,119039⟩,⟨133184,2,189952⟩]
def c289 : List Block := [⟨33922,1,15171⟩,⟨83989,1,22079⟩,⟨131072,2,163840⟩]
def c290 : List Block := [⟨38154,1,114639⟩,⟨90133,1,217151⟩,⟨133184,2,189952⟩]
def c291 : List Block := [⟨40962,2,208899⟩,⟨82197,1,119039⟩,⟨136256,1,192256⟩]
def c292 : List Block := [⟨40962,2,208899⟩,⟨82197,1,119039⟩,⟨138312,1,190732⟩]
def c293 : List Block := [⟨40962,2,208899⟩,⟨84253,1,120563⟩,⟨131776,1,190912⟩]
def c294 : List Block := [⟨40962,2,208899⟩,⟨84253,1,120563⟩,⟨132288,1,191296⟩]
def c295 : List Block := [⟨40962,2,208899⟩,⟨84253,1,120563⟩,⟨136256,1,192256⟩]
def c296 : List Block := [⟨41282,2,184515⟩,⟨83989,1,22079⟩,⟨131720,1,166348⟩]
def c297 : List Block := [⟨41930,1,186639⟩,⟨83989,1,22079⟩,⟨131072,2,163840⟩]
def c298 : List Block := [⟨42410,1,179135⟩,⟨83989,1,22079⟩,⟨131072,2,163840⟩]
def c299 : List Block := [⟨43018,2,210447⟩,⟨82197,1,119039⟩,⟨132256,1,166768⟩]
def c300 : List Block := [⟨46090,1,212751⟩,⟨82197,1,119039⟩,⟨133184,2,189952⟩]
def c306 : List Block := [⟨320,2,123072⟩,⟨253973,1,122943⟩]
def c307 : List Block := [⟨642,1,2499⟩,⟨18453,1,1599⟩]
def c308 : List Block := [⟨642,1,2499⟩,⟨190549,1,120383⟩]
def c309 : List Block := [⟨642,1,2499⟩,⟨256029,1,124467⟩]
def covers := [c273,c274,c275,c276,c277,c278,c279,c280,c281,c282,c283,c284,c285,c286,c287,c288,c289,c290,c291,c292,c293,c294,c295,c296,c297,c298,c299,c300,c306,c307,c308,c309]
private def nodes : Array Node := #[.dual ⟨#[0,0,0,0,0,0,0,-1,0],64⟩,.dual ⟨#[0,0,0,0,0,0,0,-1,0],128⟩,.dual ⟨#[0,0,0,0,-1,0,1,-1,0],16384⟩,.dual ⟨#[0,0,0,0,-1,0,0,-1,0],0⟩,.dual ⟨#[0,0,0,0,0,0,0,0,0],4⟩,.dual ⟨#[0,0,0,0,0,0,0,0,0],64⟩,.dual ⟨#[0,0,0,0,0,0,0,0,0],256⟩,.dual ⟨#[-1,-1,-1,1,-1,1,1,-1,-1],0⟩,.dual ⟨#[0,0,-1,0,-1,1,1,0,0],0⟩,.pivot 9 [(⟨4,9,true⟩,8),(⟨5,9,false⟩,8)],.pivot 2 [(⟨2,14,true⟩,9),(⟨2,17,true⟩,9)],.palette #[13,8,13,5,13,5,17,11,8,11,12,11,12,13,14,8,13,17],.palette #[13,8,13,17,13,5,17,9,8,9,12,12,12,13,14,8,13,17],.dual ⟨#[0,0,0,0,0,0,0,0,0],16⟩,.dual ⟨#[-1,0,-1,1,-1,1,1,1,-1],0⟩,.dual ⟨#[-1,0,0,1,-1,0,1,0,0],0⟩,.dual ⟨#[1,1,-1,-1,-1,-1,1,-1,-1],0⟩,.dual ⟨#[1,-1,1,-1,-1,-1,1,-1,-1],0⟩,.pivot 7 [(⟨2,7,false⟩,16),(⟨3,7,true⟩,16),(⟨4,7,false⟩,17),(⟨5,7,true⟩,17)],.pivot 0 [(⟨0,6,true⟩,18),(⟨0,12,true⟩,18)],.dual ⟨#[0,0,0,0,0,0,0,0,-1],128⟩,.palette #[4,3,4,3,4,5,17,9,15,9,15,17,15,13,14,15,13,17],.dual ⟨#[1,-1,0,1,-1,0,-1,-1,-1],0⟩,.dual ⟨#[-1,1,0,1,-1,0,-1,-1,-1],0⟩,.pivot 0 [(⟨0,2,false⟩,22),(⟨0,12,true⟩,22),(⟨0,16,false⟩,23)],.palette #[0,1,0,1,0,2,3,1,0,4,3,5,3,1,6,4,0,3],.pivot 12 [(⟨0,12,true⟩,22),(⟨1,12,false⟩,22),(⟨2,12,true⟩,23),(⟨3,12,false⟩,23),(⟨6,12,false⟩,23),(⟨7,12,true⟩,25),(⟨12,16,false⟩,23)],.pivot 1 [(⟨1,3,false⟩,24),(⟨1,12,false⟩,22),(⟨1,16,true⟩,26)],.pivot 6 [(⟨6,8,false⟩,27),(⟨6,11,true⟩,27)],.palette #[4,3,4,3,4,5,17,9,12,9,12,11,12,13,14,12,13,17],.palette #[4,15,13,15,4,5,17,7,15,9,15,17,15,13,14,15,13,17],.pivot 2 [(⟨2,16,false⟩,30)],.dual ⟨#[-1,1,0,1,-1,1,-1,-1,-1],196619⟩,.pivot 2 [(⟨2,12,true⟩,32)],.pivot 1 [(⟨1,12,false⟩,31),(⟨1,16,true⟩,33)],.pivot 6 [(⟨6,11,true⟩,34)],.palette #[16,13,16,11,16,11,17,11,16,11,12,11,12,13,14,13,16,17],.palette #[16,13,16,17,16,9,17,9,16,9,12,12,12,13,14,13,16,17],.dual ⟨#[0,0,0,0,0,0,0,0,0],128⟩,.pivot 14 [(⟨6,14,true⟩,38),(⟨7,14,false⟩,5),(⟨14,15,false⟩,5)],.palette #[4,1,4,4,4,5,17,17,16,12,17,16,12,13,14,13,16,17],.palette #[11,13,11,11,11,5,17,10,11,12,10,11,12,13,14,13,11,17],.dual ⟨#[0,0,0,0,0,0,0,-1,-1],8192⟩,.palette #[0,1,0,0,0,2,3,4,0,2,4,0,2,1,5,1,0,3],.pivot 6 [(⟨6,9,false⟩,43),(⟨6,14,true⟩,14)],.dual ⟨#[0,0,-1,1,0,0,0,0,0],0⟩,.pivot 6 [(⟨4,6,true⟩,45),(⟨5,6,false⟩,45)],.dual ⟨#[0,0,0,0,0,0,0,0,-1],64⟩,.dual ⟨#[-1,1,1,-1,-1,-1,1,-1,-1],0⟩,.pivot 12 [(⟨0,12,true⟩,17),(⟨1,12,false⟩,17),(⟨2,12,true⟩,48),(⟨3,12,false⟩,48),(⟨12,16,false⟩,48)],.palette #[4,5,4,5,4,5,8,12,8,12,12,12,12,13,14,13,13,13]]
private def groups : List PartitionJobs := [(c273,[((.cut 0),0)]),(c274,[((.cut 0),1)]),(c275,[((.cut 0),2)]),(c276,[((.cut 0),3)]),(c277,[((.cut 1),4),((.cut 13),5),((.cut 3),5),(.anchor,6),(.half,7)]),(c278,[((.cut 1),4),((.cut 13),5),((.cut 3),5),(.anchor,6),(.half,7)]),(c279,[((.cut 0),10)]),(c280,[((.cut 0),9)]),(c281,[((.cut 0),0)]),(c282,[((.cut 0),2)]),(c283,[((.cut 0),3)]),(c284,[((.cut 0),11)]),(c285,[((.cut 0),12)]),(c286,[((.cut 1),13),((.cut 13),5),((.cut 3),5),(.anchor,4),(.half,14)]),(c287,[((.cut 0),15)]),(c288,[((.cut 1),15),((.cut 13),5),((.cut 3),15),(.anchor,6),(.half,19)]),(c289,[((.cut 0),20)]),(c290,[((.cut 1),21),((.cut 13),28),((.cut 3),29),(.anchor,35),(.half,13)]),(c291,[((.cut 0),36)]),(c292,[((.cut 0),37)]),(c293,[((.cut 0),39)]),(c294,[((.cut 1),40),((.cut 13),41),((.cut 3),42),(.anchor,4),(.half,44)]),(c295,[((.cut 0),46)]),(c296,[((.cut 0),4)]),(c297,[((.cut 0),9)]),(c298,[((.cut 0),47)]),(c299,[((.cut 1),13),((.cut 13),5),((.cut 3),45),(.anchor,6),(.half,49)]),(c300,[((.cut 0),46)]),(c306,[((.cut 0),50)]),(c307,[((.cut 0),15)]),(c308,[((.cut 0),15)]),(c309,[((.cut 0),15)])]
private theorem checked : groups.all (partitionTest record.model nodes 4)=true := by decide +kernel
theorem rejects : Rejects record.model covers := rejects_partitionTests checked
def t273 : RejectedPartition record.model := ⟨c273,rejects _ (by decide +kernel)⟩
def t274 : RejectedPartition record.model := ⟨c274,rejects _ (by decide +kernel)⟩
def t275 : RejectedPartition record.model := ⟨c275,rejects _ (by decide +kernel)⟩
def t276 : RejectedPartition record.model := ⟨c276,rejects _ (by decide +kernel)⟩
def t277 : RejectedPartition record.model := ⟨c277,rejects _ (by decide +kernel)⟩
def t278 : RejectedPartition record.model := ⟨c278,rejects _ (by decide +kernel)⟩
def t279 : RejectedPartition record.model := ⟨c279,rejects _ (by decide +kernel)⟩
def t280 : RejectedPartition record.model := ⟨c280,rejects _ (by decide +kernel)⟩
def t281 : RejectedPartition record.model := ⟨c281,rejects _ (by decide +kernel)⟩
def t282 : RejectedPartition record.model := ⟨c282,rejects _ (by decide +kernel)⟩
def t283 : RejectedPartition record.model := ⟨c283,rejects _ (by decide +kernel)⟩
def t284 : RejectedPartition record.model := ⟨c284,rejects _ (by decide +kernel)⟩
def t285 : RejectedPartition record.model := ⟨c285,rejects _ (by decide +kernel)⟩
def t286 : RejectedPartition record.model := ⟨c286,rejects _ (by decide +kernel)⟩
def t287 : RejectedPartition record.model := ⟨c287,rejects _ (by decide +kernel)⟩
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
def t306 : RejectedPartition record.model := ⟨c306,rejects _ (by decide +kernel)⟩
def t307 : RejectedPartition record.model := ⟨c307,rejects _ (by decide +kernel)⟩
def t308 : RejectedPartition record.model := ⟨c308,rejects _ (by decide +kernel)⟩
def t309 : RejectedPartition record.model := ⟨c309,rejects _ (by decide +kernel)⟩
end PolygonDissection.ExteriorPortWords.Search.HeavyS2P1L158.ZEGT273To309
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS2P1L158.ZEGT273To309.rejects
