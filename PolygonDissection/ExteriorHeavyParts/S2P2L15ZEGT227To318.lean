import PolygonDissection.ExteriorHeavyParts.S2P2L15Data
import PolygonDissection.ExteriorAllBans
import PolygonDissection.ExteriorOddBan
import PolygonDissection.ExteriorPartitionRows
import PolygonDissection.ExteriorGroupedJobs
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS2P2L15.ZEGT227To318
open OddDual
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def c227 : List Block := [⟨8194,2,208899⟩,⟨18717,1,120563⟩,⟨33984,1,191296⟩]
def c228 : List Block := [⟨8194,2,208899⟩,⟨18717,1,120563⟩,⟨37952,1,192256⟩]
def c229 : List Block := [⟨8200,2,196620⟩,⟨18453,1,22079⟩,⟨33730,1,219395⟩]
def c230 : List Block := [⟨8200,2,196620⟩,⟨18453,1,22079⟩,⟨34210,1,211891⟩]
def c232 : List Block := [⟨8256,2,221184⟩,⟨18717,1,120563⟩,⟨33410,1,178627⟩]
def c234 : List Block := [⟨8256,2,221184⟩,⟨18717,1,120563⟩,⟨37890,1,179971⟩]
def c235 : List Block := [⟨8514,2,184515⟩,⟨16384,2,20480⟩,⟨34837,1,165439⟩]
def c236 : List Block := [⟨9162,1,186639⟩,⟨16384,2,20480⟩,⟨34837,1,165439⟩]
def c237 : List Block := [⟨9162,1,186639⟩,⟨18453,1,22079⟩,⟨32768,2,163840⟩]
def c238 : List Block := [⟨9642,1,179135⟩,⟨18453,1,22079⟩,⟨32768,2,163840⟩]
def c239 : List Block := [⟨9704,1,191420⟩,⟨18453,1,22079⟩,⟨32768,2,163840⟩]
def c240 : List Block := [⟨10263,1,210492⟩,⟨16648,2,118988⟩,⟨33952,1,166768⟩]
def c241 : List Block := [⟨10269,1,198195⟩,⟨16384,2,20480⟩,⟨33952,1,166768⟩]
def c242 : List Block := [⟨10325,1,222783⟩,⟨16648,2,118988⟩,⟨33952,1,166768⟩]
def c264 : List Block := [⟨2069,1,1599⟩,⟨24842,2,188623⟩]
def c271 : List Block := [⟨2069,1,1599⟩,⟨57610,2,24783⟩]
def c280 : List Block := [⟨2333,1,100083⟩,⟨57408,2,110592⟩]
def c283 : List Block := [⟨2389,1,124671⟩,⟨49152,2,184320⟩]
def c289 : List Block := [⟨5184,1,28416⟩,⟨49410,2,221379⟩]
def c299 : List Block := [⟨8514,2,184515⟩,⟨21512,1,24332⟩]
def c300 : List Block := [⟨8514,2,184515⟩,⟨37896,1,167692⟩]
def c301 : List Block := [⟨8514,2,184515⟩,⟨54280,1,188172⟩]
def c303 : List Block := [⟨10263,1,210492⟩,⟨49152,2,184320⟩]
def c304 : List Block := [⟨10263,1,210492⟩,⟨49472,2,209088⟩]
def c306 : List Block := [⟨10269,1,198195⟩,⟨49472,2,209088⟩]
def c309 : List Block := [⟨10583,1,186108⟩,⟨16384,2,20480⟩]
def c310 : List Block := [⟨10583,1,186108⟩,⟨32768,2,163840⟩]
def c312 : List Block := [⟨13352,1,200508⟩,⟨49410,2,221379⟩]
def c313 : List Block := [⟨13384,1,225036⟩,⟨49410,2,221379⟩]
def c315 : List Block := [⟨16384,2,20480⟩,⟨43351,1,22268⟩]
def c317 : List Block := [⟨21512,1,24332⟩,⟨41282,2,20675⟩]
def c318 : List Block := [⟨24842,2,188623⟩,⟨34837,1,165439⟩]
def covers := [c227,c228,c229,c230,c232,c234,c235,c236,c237,c238,c239,c240,c241,c242,c264,c271,c280,c283,c289,c299,c300,c301,c303,c304,c306,c309,c310,c312,c313,c315,c317,c318]
private def nodes : Array Node := #[.palette #[4,13,4,4,4,5,15,15,14,12,15,14,12,13,14,15],.palette #[11,13,11,11,11,5,15,10,11,12,10,11,12,13,11,15],.dual ⟨#[0,0,0,0,0,0,0,-1,-1],8192⟩,.dual ⟨#[0,-1,0,0,-1,1,1,0,0],0⟩,.palette #[0,1,0,0,0,2,3,4,0,2,4,0,2,1,0,3],.dual ⟨#[-1,0,-1,1,-1,1,1,1,-1],0⟩,.pivot 6 [(⟨6,9,false⟩,4),(⟨6,14,true⟩,5)],.dual ⟨#[0,0,-1,1,-1,0,1,0,0],0⟩,.pivot 6 [(⟨4,6,true⟩,7),(⟨5,6,false⟩,7)],.dual ⟨#[0,0,0,0,0,0,0,0,0],4096⟩,.palette #[4,15,4,3,4,15,6,15,15,6,15,14,6,13,14,15],.dual ⟨#[0,0,0,0,0,0,0,0,0],32768⟩,.palette #[14,15,4,3,4,15,6,15,15,6,15,14,6,13,14,15],.pivot 1 [(⟨1,4,true⟩,12)],.pivot 0 [(⟨0,9,true⟩,13)],.dual ⟨#[-1,-1,1,0,0,1,0,0,0],0⟩,.dual ⟨#[0,0,-1,0,-1,1,1,0,0],0⟩,.pivot 9 [(⟨4,9,true⟩,16),(⟨5,9,false⟩,16)],.dual ⟨#[0,0,0,0,-1,0,1,-1,0],8192⟩,.pivot 12 [(⟨2,12,true⟩,17)],.pivot 1 [(⟨1,3,false⟩,19),(⟨1,14,true⟩,17)],.dual ⟨#[0,0,0,0,0,0,0,0,-1],64⟩,.dual ⟨#[0,0,0,0,0,0,0,0,0],8384⟩,.dual ⟨#[0,0,0,0,0,0,0,0,0],1⟩,.dual ⟨#[0,-1,-1,1,-1,1,1,1,-1],0⟩,.dual ⟨#[0,0,0,0,0,0,0,-1,0],128⟩,.dual ⟨#[0,0,-1,0,-1,1,1,-1,-1],0⟩,.dual ⟨#[0,0,0,0,0,0,0,0,0],256⟩,.dual ⟨#[-1,-1,-1,1,-1,1,1,-1,-1],0⟩,.pivot 1 [(⟨0,1,true⟩,17),(⟨1,3,false⟩,17)],.dual ⟨#[0,0,0,0,0,0,0,0,0],8192⟩,.palette #[11,13,11,12,11,11,13,11,13,11,12,11,12,13,15,15],.palette #[11,12,11,11,11,12,15,12,15,12,12,11,12,13,15,15],.dual ⟨#[0,0,0,0,-1,0,1,0,-1],8195⟩,.palette #[6,15,6,12,6,12,6,6,15,6,12,6,12,13,15,15],.palette #[11,15,11,12,11,11,13,11,15,11,12,11,12,13,15,15]]
private def groups : List PartitionJobs := [(c227,[((.cut 1),0),((.cut 13),1),((.cut 3),2),(.anchor,3),(.half,6)]),(c228,[((.cut 0),8)]),(c229,[((.cut 0),9)]),(c230,[((.cut 1),10),((.cut 13),11),((.cut 3),9),(.anchor,14),(.half,15)]),(c232,[((.cut 0),17)]),(c234,[((.cut 0),8)]),(c235,[((.cut 0),18)]),(c236,[((.cut 0),18)]),(c237,[((.cut 0),20)]),(c238,[((.cut 0),21)]),(c239,[((.cut 0),21)]),(c240,[((.cut 1),16),((.cut 13),22),((.cut 3),16),(.anchor,23),(.half,24)]),(c241,[((.cut 0),25)]),(c242,[((.cut 1),16),((.cut 13),26),((.cut 3),16),(.anchor,27),(.half,28)]),(c264,[((.cut 0),29)]),(c271,[((.cut 0),29)]),(c280,[((.cut 0),11)]),(c283,[((.cut 0),2)]),(c289,[((.cut 0),30)]),(c299,[((.cut 0),9)]),(c300,[((.cut 0),11)]),(c301,[((.cut 0),31)]),(c303,[((.cut 0),2)]),(c304,[((.cut 0),2)]),(c306,[((.cut 0),32)]),(c309,[((.cut 0),18)]),(c310,[((.cut 0),33)]),(c312,[((.cut 0),34)]),(c313,[((.cut 0),35)]),(c315,[((.cut 0),18)]),(c317,[((.cut 0),9)]),(c318,[((.cut 0),17)])]
private theorem checked : groups.all (partitionTest record.model nodes 4)=true := by decide +kernel
theorem rejects : Rejects record.model covers := rejects_partitionTests checked
def t227 : RejectedPartition record.model := ⟨c227,rejects _ (by decide +kernel)⟩
def t228 : RejectedPartition record.model := ⟨c228,rejects _ (by decide +kernel)⟩
def t229 : RejectedPartition record.model := ⟨c229,rejects _ (by decide +kernel)⟩
def t230 : RejectedPartition record.model := ⟨c230,rejects _ (by decide +kernel)⟩
def t232 : RejectedPartition record.model := ⟨c232,rejects _ (by decide +kernel)⟩
def t234 : RejectedPartition record.model := ⟨c234,rejects _ (by decide +kernel)⟩
def t235 : RejectedPartition record.model := ⟨c235,rejects _ (by decide +kernel)⟩
def t236 : RejectedPartition record.model := ⟨c236,rejects _ (by decide +kernel)⟩
def t237 : RejectedPartition record.model := ⟨c237,rejects _ (by decide +kernel)⟩
def t238 : RejectedPartition record.model := ⟨c238,rejects _ (by decide +kernel)⟩
def t239 : RejectedPartition record.model := ⟨c239,rejects _ (by decide +kernel)⟩
def t240 : RejectedPartition record.model := ⟨c240,rejects _ (by decide +kernel)⟩
def t241 : RejectedPartition record.model := ⟨c241,rejects _ (by decide +kernel)⟩
def t242 : RejectedPartition record.model := ⟨c242,rejects _ (by decide +kernel)⟩
def t264 : RejectedPartition record.model := ⟨c264,rejects _ (by decide +kernel)⟩
def t271 : RejectedPartition record.model := ⟨c271,rejects _ (by decide +kernel)⟩
def t280 : RejectedPartition record.model := ⟨c280,rejects _ (by decide +kernel)⟩
def t283 : RejectedPartition record.model := ⟨c283,rejects _ (by decide +kernel)⟩
def t289 : RejectedPartition record.model := ⟨c289,rejects _ (by decide +kernel)⟩
def t299 : RejectedPartition record.model := ⟨c299,rejects _ (by decide +kernel)⟩
def t300 : RejectedPartition record.model := ⟨c300,rejects _ (by decide +kernel)⟩
def t301 : RejectedPartition record.model := ⟨c301,rejects _ (by decide +kernel)⟩
def t303 : RejectedPartition record.model := ⟨c303,rejects _ (by decide +kernel)⟩
def t304 : RejectedPartition record.model := ⟨c304,rejects _ (by decide +kernel)⟩
def t306 : RejectedPartition record.model := ⟨c306,rejects _ (by decide +kernel)⟩
def t309 : RejectedPartition record.model := ⟨c309,rejects _ (by decide +kernel)⟩
def t310 : RejectedPartition record.model := ⟨c310,rejects _ (by decide +kernel)⟩
def t312 : RejectedPartition record.model := ⟨c312,rejects _ (by decide +kernel)⟩
def t313 : RejectedPartition record.model := ⟨c313,rejects _ (by decide +kernel)⟩
def t315 : RejectedPartition record.model := ⟨c315,rejects _ (by decide +kernel)⟩
def t317 : RejectedPartition record.model := ⟨c317,rejects _ (by decide +kernel)⟩
def t318 : RejectedPartition record.model := ⟨c318,rejects _ (by decide +kernel)⟩
end PolygonDissection.ExteriorPortWords.Search.HeavyS2P2L15.ZEGT227To318
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS2P2L15.ZEGT227To318.rejects
