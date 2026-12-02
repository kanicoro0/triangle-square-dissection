import PolygonDissection.ExteriorHeavyParts.S2P1L158Data
import PolygonDissection.ExteriorAllBans
import PolygonDissection.ExteriorOddBan
import PolygonDissection.ExteriorPartitionRows
import PolygonDissection.ExteriorGroupedJobs
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS2P1L158.ZEGT207To239
open OddDual
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def c207 : List Block := [⟨8194,2,196611⟩,⟨51221,1,13887⟩,⟨132552,1,224140⟩]
def c208 : List Block := [⟨8194,2,196611⟩,⟨51221,1,13887⟩,⟨196928,2,209088⟩]
def c209 : List Block := [⟨8194,2,196611⟩,⟨51221,1,13887⟩,⟨197576,1,211212⟩]
def c210 : List Block := [⟨8194,2,196611⟩,⟨51221,1,13887⟩,⟨198056,1,220092⟩]
def c212 : List Block := [⟨8256,2,221184⟩,⟨33674,1,112911⟩,⟨215061,1,185919⟩]
def c213 : List Block := [⟨8256,2,221184⟩,⟨49429,1,110847⟩,⟨201730,1,188163⟩]
def c214 : List Block := [⟨8256,2,221184⟩,⟨49429,1,110847⟩,⟨203786,1,186639⟩]
def c215 : List Block := [⟨8256,2,221184⟩,⟨51479,1,112380⟩,⟨197256,1,186828⟩]
def c216 : List Block := [⟨8256,2,221184⟩,⟨51479,1,112380⟩,⟨197768,1,187212⟩]
def c217 : List Block := [⟨8898,1,223683⟩,⟨33032,2,110796⟩,⟨215061,1,185919⟩]
def c218 : List Block := [⟨8898,1,223683⟩,⟨51485,1,112371⟩,⟨196608,2,184320⟩]
def c219 : List Block := [⟨9354,1,199503⟩,⟨32768,2,12288⟩,⟨149525,1,165439⟩]
def c220 : List Block := [⟨9354,1,199503⟩,⟨33056,2,110832⟩,⟨215061,1,185919⟩]
def c221 : List Block := [⟨9354,1,199503⟩,⟨49429,1,110847⟩,⟨133184,2,189952⟩]
def c222 : List Block := [⟨9354,1,199503⟩,⟨49429,1,110847⟩,⟨198688,2,185904⟩]
def c223 : List Block := [⟨9410,1,224067⟩,⟨16661,1,98559⟩,⟨34824,2,13836⟩]
def c224 : List Block := [⟨9410,1,224067⟩,⟨51485,1,112371⟩,⟨196608,2,184320⟩]
def c225 : List Block := [⟨9674,1,191375⟩,⟨51221,1,13887⟩,⟨131072,2,163840⟩]
def c226 : List Block := [⟨10306,2,222723⟩,⟨33928,1,15180⟩,⟨82197,1,119039⟩]
def c227 : List Block := [⟨10306,2,222723⟩,⟨49429,1,110847⟩,⟨132232,1,166732⟩]
def c228 : List Block := [⟨10306,2,222723⟩,⟨49429,1,110847⟩,⟨201736,1,188172⟩]
def c229 : List Block := [⟨13378,1,225027⟩,⟨49429,1,110847⟩,⟨196608,2,184320⟩]
def c230 : List Block := [⟨13378,1,225027⟩,⟨49429,1,110847⟩,⟨198664,2,185868⟩]
def c231 : List Block := [⟨15434,1,223503⟩,⟨49429,1,110847⟩,⟨196608,2,184320⟩]
def c232 : List Block := [⟨16661,1,98559⟩,⟨32768,2,12288⟩,⟨75330,1,209539⟩]
def c233 : List Block := [⟨16661,1,98559⟩,⟨32768,2,12288⟩,⟨77002,1,212303⟩]
def c234 : List Block := [⟨16661,1,98559⟩,⟨32768,2,12288⟩,⟨198208,1,176768⟩]
def c235 : List Block := [⟨16661,1,98559⟩,⟨32768,2,12288⟩,⟨199874,1,179523⟩]
def c236 : List Block := [⟨16661,1,98559⟩,⟨32768,2,12288⟩,⟨204864,2,110592⟩]
def c237 : List Block := [⟨16661,1,98559⟩,⟨32768,2,12288⟩,⟨205506,1,113091⟩]
def c238 : List Block := [⟨16661,1,98559⟩,⟨32768,2,12288⟩,⟨206914,2,112131⟩]
def c239 : List Block := [⟨16661,1,98559⟩,⟨32768,2,12288⟩,⟨207562,1,114639⟩]
def covers := [c207,c208,c209,c210,c212,c213,c214,c215,c216,c217,c218,c219,c220,c221,c222,c223,c224,c225,c226,c227,c228,c229,c230,c231,c232,c233,c234,c235,c236,c237,c238,c239]
private def nodes : Array Node := #[.dual ⟨#[0,0,0,0,0,0,0,0,0],4⟩,.dual ⟨#[0,0,0,0,0,0,0,0,0],64⟩,.dual ⟨#[0,-1,1,1,-1,1,-1,-1,-1],65536⟩,.dual ⟨#[0,0,0,0,0,0,0,0,0],1⟩,.dual ⟨#[0,0,0,0,0,0,0,-1,-1],8192⟩,.dual ⟨#[0,0,-1,0,-1,1,1,0,0],0⟩,.pivot 9 [(⟨4,9,true⟩,5),(⟨5,9,false⟩,5)],.palette #[4,1,4,5,4,5,6,17,17,6,17,15,6,13,14,15,17,17],.pivot 4 [(⟨4,12,false⟩,2)],.dual ⟨#[0,1,-1,1,-1,1,-1,-1,-1],65536⟩,.pivot 3 [(⟨3,9,false⟩,8),(⟨3,12,true⟩,9)],.palette #[15,17,15,11,15,11,13,11,15,11,12,11,12,13,14,15,17,17],.palette #[15,17,15,17,15,9,13,9,15,9,12,12,12,13,14,15,17,17],.palette #[11,11,11,17,11,5,13,10,11,12,10,11,12,13,14,11,17,17],.palette #[11,11,11,10,11,12,13,10,11,12,10,11,12,13,14,11,17,17],.dual ⟨#[-1,0,0,1,-1,0,1,0,0],0⟩,.palette #[0,0,0,1,0,2,3,1,0,2,1,0,2,3,4,0,5,5],.dual ⟨#[0,-1,-1,1,-1,1,1,1,-1],0⟩,.dual ⟨#[0,-1,-1,1,-1,1,1,-1,1],0⟩,.pivot 3 [(⟨3,9,false⟩,16),(⟨3,12,true⟩,17),(⟨3,15,true⟩,18)],.pivot 6 [(⟨3,6,false⟩,16),(⟨6,12,true⟩,18)],.palette #[0,0,0,1,0,2,3,4,0,2,4,0,2,3,5,0,1,1],.pivot 6 [(⟨3,6,false⟩,17),(⟨6,9,false⟩,21)],.pivot 3 [(⟨3,6,false⟩,18),(⟨3,9,false⟩,18),(⟨3,12,true⟩,21)],.pivot 2 [(⟨2,6,true⟩,19),(⟨2,9,true⟩,20),(⟨2,12,false⟩,22),(⟨2,15,false⟩,23)],.pivot 0 [(⟨0,14,false⟩,6),(⟨0,17,false⟩,6)],.dual ⟨#[0,0,0,0,0,0,0,-1,0],128⟩,.palette #[4,3,4,3,4,5,6,13,15,6,13,17,6,13,14,15,17,17],.dual ⟨#[0,0,0,0,0,0,0,0,0],256⟩,.dual ⟨#[1,-1,1,-1,-1,-1,1,-1,-1],0⟩,.dual ⟨#[-1,1,1,-1,-1,-1,1,-1,-1],0⟩,.palette #[0,1,0,1,2,3,4,1,3,4,1,2,4,1,5,3,2,0],.palette #[0,1,0,1,0,2,3,4,2,3,4,0,3,4,5,2,0,0],.pivot 9 [(⟨0,9,true⟩,29),(⟨1,9,false⟩,29),(⟨2,9,true⟩,30),(⟨3,9,false⟩,31),(⟨9,17,true⟩,32)],.palette #[0,1,2,1,2,3,4,1,3,4,1,0,4,1,5,3,0,2],.pivot 9 [(⟨0,9,true⟩,34),(⟨1,9,false⟩,29),(⟨2,9,true⟩,30),(⟨3,9,false⟩,30),(⟨9,17,true⟩,32)],.pivot 4 [(⟨4,12,true⟩,33),(⟨4,15,true⟩,35)],.dual ⟨#[0,0,0,0,0,0,0,-1,0],1024⟩,.pivot 6 [(⟨0,6,true⟩,29),(⟨1,6,false⟩,29),(⟨2,6,true⟩,30),(⟨3,6,false⟩,30)],.pivot 4 [(⟨4,7,false⟩,38),(⟨4,12,false⟩,38)],.dual ⟨#[0,0,0,0,0,0,0,0,0],128⟩,.pivot 4 [(⟨4,12,false⟩,38),(⟨4,15,false⟩,38)],.dual ⟨#[-1,0,1,1,-1,1,-1,-1,-1],32816⟩,.palette #[11,13,11,11,11,5,13,10,11,12,10,11,12,13,14,11,17,17],.palette #[11,10,11,11,11,12,13,10,11,12,10,11,12,13,14,11,17,17],.palette #[0,1,0,0,0,2,3,1,0,2,1,0,2,3,4,0,5,5],.dual ⟨#[-1,0,-1,1,-1,1,1,-1,1],0⟩,.dual ⟨#[-1,0,-1,1,-1,1,1,1,-1],0⟩,.pivot 1 [(⟨1,9,false⟩,45),(⟨1,13,false⟩,46),(⟨1,16,false⟩,47)],.pivot 6 [(⟨1,6,false⟩,45),(⟨6,13,false⟩,47)],.palette #[0,1,0,0,0,2,1,3,0,2,3,0,2,1,4,0,5,5],.pivot 6 [(⟨1,6,false⟩,46),(⟨6,9,false⟩,50)],.pivot 1 [(⟨1,6,false⟩,47),(⟨1,9,false⟩,47),(⟨1,13,false⟩,50)],.pivot 0 [(⟨0,6,true⟩,48),(⟨0,9,true⟩,49),(⟨0,13,true⟩,51),(⟨0,16,true⟩,52)],.dual ⟨#[0,0,0,0,0,0,0,0,-1],64⟩,.dual ⟨#[0,-1,0,1,0,0,0,0,0],0⟩,.pivot 2 [(⟨2,6,true⟩,30),(⟨2,12,true⟩,30)],.dual ⟨#[0,0,-1,1,0,0,0,0,0],0⟩,.pivot 6 [(⟨4,6,true⟩,57),(⟨5,6,false⟩,57)],.pivot 2 [(⟨2,12,false⟩,58),(⟨2,15,false⟩,58)],.palette #[15,13,15,11,15,11,13,11,15,11,12,11,12,13,14,15,17,17],.pivot 0 [(⟨0,13,true⟩,58),(⟨0,16,true⟩,58)],.palette #[15,13,15,13,15,9,13,9,15,9,12,12,12,13,14,15,17,17],.dual ⟨#[0,0,0,0,-1,0,0,-1,0],0⟩,.dual ⟨#[0,0,0,0,0,0,0,-1,0],512⟩,.dual ⟨#[0,0,0,0,0,0,0,0,0],32768⟩,.dual ⟨#[0,0,0,0,-1,0,1,-1,0],16384⟩,.dual ⟨#[0,0,0,0,-1,1,-1,-1,0],0⟩,.pivot 9 [(⟨8,9,true⟩,67),(⟨9,11,false⟩,67)]]
private def groups : List PartitionJobs := [(c207,[((.cut 1),0),((.cut 13),1),((.cut 3),1),(.anchor,2),(.half,3)]),(c208,[((.cut 0),4)]),(c209,[((.cut 0),6)]),(c210,[((.cut 1),7),((.cut 13),1),((.cut 3),1),(.anchor,10),(.half,3)]),(c212,[((.cut 0),6)]),(c213,[((.cut 0),11)]),(c214,[((.cut 0),12)]),(c215,[((.cut 0),6)]),(c216,[((.cut 1),0),((.cut 13),13),((.cut 3),14),(.anchor,15),(.half,24)]),(c217,[((.cut 0),25)]),(c218,[((.cut 0),6)]),(c219,[((.cut 0),26)]),(c220,[((.cut 1),27),((.cut 13),1),((.cut 3),1),(.anchor,28),(.half,36)]),(c221,[((.cut 1),1),((.cut 13),1),((.cut 3),37),(.anchor,28),(.half,39)]),(c222,[((.cut 1),1),((.cut 13),1),((.cut 3),40),(.anchor,28),(.half,41)]),(c223,[((.cut 1),3),((.cut 13),1),((.cut 3),15),(.anchor,42),(.half,0)]),(c224,[((.cut 1),15),((.cut 13),43),((.cut 3),44),(.anchor,0),(.half,53)]),(c225,[((.cut 0),54)]),(c226,[((.cut 1),0),((.cut 13),1),((.cut 3),55),(.anchor,28),(.half,56)]),(c227,[((.cut 1),0),((.cut 13),1),((.cut 3),55),(.anchor,28),(.half,39)]),(c228,[((.cut 0),59)]),(c229,[((.cut 0),60)]),(c230,[((.cut 0),61)]),(c231,[((.cut 0),62)]),(c232,[((.cut 0),63)]),(c233,[((.cut 0),64)]),(c234,[((.cut 0),40)]),(c235,[((.cut 0),64)]),(c236,[((.cut 0),65)]),(c237,[((.cut 0),66)]),(c238,[((.cut 0),66)]),(c239,[((.cut 0),68)])]
private theorem checked : groups.all (partitionTest record.model nodes 4)=true := by decide +kernel
theorem rejects : Rejects record.model covers := rejects_partitionTests checked
def t207 : RejectedPartition record.model := ⟨c207,rejects _ (by decide +kernel)⟩
def t208 : RejectedPartition record.model := ⟨c208,rejects _ (by decide +kernel)⟩
def t209 : RejectedPartition record.model := ⟨c209,rejects _ (by decide +kernel)⟩
def t210 : RejectedPartition record.model := ⟨c210,rejects _ (by decide +kernel)⟩
def t212 : RejectedPartition record.model := ⟨c212,rejects _ (by decide +kernel)⟩
def t213 : RejectedPartition record.model := ⟨c213,rejects _ (by decide +kernel)⟩
def t214 : RejectedPartition record.model := ⟨c214,rejects _ (by decide +kernel)⟩
def t215 : RejectedPartition record.model := ⟨c215,rejects _ (by decide +kernel)⟩
def t216 : RejectedPartition record.model := ⟨c216,rejects _ (by decide +kernel)⟩
def t217 : RejectedPartition record.model := ⟨c217,rejects _ (by decide +kernel)⟩
def t218 : RejectedPartition record.model := ⟨c218,rejects _ (by decide +kernel)⟩
def t219 : RejectedPartition record.model := ⟨c219,rejects _ (by decide +kernel)⟩
def t220 : RejectedPartition record.model := ⟨c220,rejects _ (by decide +kernel)⟩
def t221 : RejectedPartition record.model := ⟨c221,rejects _ (by decide +kernel)⟩
def t222 : RejectedPartition record.model := ⟨c222,rejects _ (by decide +kernel)⟩
def t223 : RejectedPartition record.model := ⟨c223,rejects _ (by decide +kernel)⟩
def t224 : RejectedPartition record.model := ⟨c224,rejects _ (by decide +kernel)⟩
def t225 : RejectedPartition record.model := ⟨c225,rejects _ (by decide +kernel)⟩
def t226 : RejectedPartition record.model := ⟨c226,rejects _ (by decide +kernel)⟩
def t227 : RejectedPartition record.model := ⟨c227,rejects _ (by decide +kernel)⟩
def t228 : RejectedPartition record.model := ⟨c228,rejects _ (by decide +kernel)⟩
def t229 : RejectedPartition record.model := ⟨c229,rejects _ (by decide +kernel)⟩
def t230 : RejectedPartition record.model := ⟨c230,rejects _ (by decide +kernel)⟩
def t231 : RejectedPartition record.model := ⟨c231,rejects _ (by decide +kernel)⟩
def t232 : RejectedPartition record.model := ⟨c232,rejects _ (by decide +kernel)⟩
def t233 : RejectedPartition record.model := ⟨c233,rejects _ (by decide +kernel)⟩
def t234 : RejectedPartition record.model := ⟨c234,rejects _ (by decide +kernel)⟩
def t235 : RejectedPartition record.model := ⟨c235,rejects _ (by decide +kernel)⟩
def t236 : RejectedPartition record.model := ⟨c236,rejects _ (by decide +kernel)⟩
def t237 : RejectedPartition record.model := ⟨c237,rejects _ (by decide +kernel)⟩
def t238 : RejectedPartition record.model := ⟨c238,rejects _ (by decide +kernel)⟩
def t239 : RejectedPartition record.model := ⟨c239,rejects _ (by decide +kernel)⟩
end PolygonDissection.ExteriorPortWords.Search.HeavyS2P1L158.ZEGT207To239
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS2P1L158.ZEGT207To239.rejects
