import PolygonDissection.ExteriorHeavyParts.S2P2L6Data
import PolygonDissection.ExteriorAllBans
import PolygonDissection.ExteriorOddBan
import PolygonDissection.ExteriorPartitionRows
import PolygonDissection.ExteriorGroupedJobs
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS2P2L6.ZEGT4To36
open OddDual
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def c4 : List Block := [⟨258,2,12483⟩,⟨672,1,2544⟩,⟨18453,1,99903⟩]
def c5 : List Block := [⟨258,2,12483⟩,⟨2069,1,1599⟩,⟨25288,1,178636⟩]
def c6 : List Block := [⟨258,2,12483⟩,⟨2069,1,1599⟩,⟨29768,1,179980⟩]
def c7 : List Block := [⟨258,2,12483⟩,⟨2069,1,1599⟩,⟨58056,1,14796⟩]
def c8 : List Block := [⟨258,2,12483⟩,⟨2069,1,1599⟩,⟨62536,1,16140⟩]
def c9 : List Block := [⟨258,2,12483⟩,⟨5152,1,3888⟩,⟨18453,1,99903⟩]
def c10 : List Block := [⟨258,2,12483⟩,⟨9384,1,220028⟩,⟨18453,1,99903⟩]
def c11 : List Block := [⟨258,2,12483⟩,⟨9440,1,224112⟩,⟨18453,1,99903⟩]
def c12 : List Block := [⟨288,2,240⟩,⟨642,1,14787⟩,⟨2069,1,1599⟩]
def c13 : List Block := [⟨288,2,240⟩,⟨642,1,14787⟩,⟨18453,1,99903⟩]
def c14 : List Block := [⟨288,2,240⟩,⟨704,1,27072⟩,⟨2069,1,1599⟩]
def c16 : List Block := [⟨288,2,240⟩,⟨2069,1,1599⟩,⟨17026,1,113091⟩]
def c17 : List Block := [⟨288,2,240⟩,⟨2069,1,1599⟩,⟨17088,1,125376⟩]
def c18 : List Block := [⟨288,2,240⟩,⟨2069,1,1599⟩,⟨25226,1,190927⟩]
def c19 : List Block := [⟨288,2,240⟩,⟨2069,1,1599⟩,⟨25282,1,186819⟩]
def c20 : List Block := [⟨288,2,240⟩,⟨2069,1,1599⟩,⟨57994,1,27087⟩]
def c21 : List Block := [⟨288,2,240⟩,⟨2069,1,1599⟩,⟨58050,1,22979⟩]
def c22 : List Block := [⟨288,2,240⟩,⟨10263,1,210492⟩,⟨17032,1,121292⟩]
def c23 : List Block := [⟨288,2,240⟩,⟨10263,1,210492⟩,⟨21512,1,122636⟩]
def c24 : List Block := [⟨288,2,240⟩,⟨10325,1,222783⟩,⟨17026,1,113091⟩]
def c25 : List Block := [⟨288,2,240⟩,⟨18453,1,99903⟩,⟨41610,1,125391⟩]
def c26 : List Block := [⟨288,2,240⟩,⟨18453,1,99903⟩,⟨41666,1,121283⟩]
def c27 : List Block := [⟨320,2,24768⟩,⟨672,1,2544⟩,⟨2069,1,1599⟩]
def c28 : List Block := [⟨320,2,24768⟩,⟨672,1,2544⟩,⟨18453,1,99903⟩]
def c29 : List Block := [⟨320,2,24768⟩,⟨2069,1,1599⟩,⟨17056,1,100848⟩]
def c30 : List Block := [⟨320,2,24768⟩,⟨2069,1,1599⟩,⟨25226,1,190927⟩]
def c31 : List Block := [⟨320,2,24768⟩,⟨2069,1,1599⟩,⟨57994,1,27087⟩]
def c32 : List Block := [⟨320,2,24768⟩,⟨5152,1,3888⟩,⟨18453,1,99903⟩]
def c33 : List Block := [⟨320,2,24768⟩,⟨9378,1,211827⟩,⟨18453,1,99903⟩]
def c34 : List Block := [⟨320,2,24768⟩,⟨10293,1,198159⟩,⟨17538,1,113475⟩]
def c35 : List Block := [⟨642,1,14787⟩,⟨2069,1,1599⟩,⟨8224,2,196656⟩]
def c36 : List Block := [⟨642,1,14787⟩,⟨2069,1,1599⟩,⟨16384,2,98304⟩]
def covers := [c4,c5,c6,c7,c8,c9,c10,c11,c12,c13,c14,c16,c17,c18,c19,c20,c21,c22,c23,c24,c25,c26,c27,c28,c29,c30,c31,c32,c33,c34,c35,c36]
private def nodes : Array Node := #[.dual ⟨#[0,0,-1,0,-1,1,1,0,0],0⟩,.dual ⟨#[0,0,0,0,0,0,0,0,0],4⟩,.dual ⟨#[0,-1,0,0,0,1,0,0,0],0⟩,.palette #[4,1,4,13,4,13,15,13,1,15,13,14,15,13,14,15],.dual ⟨#[0,0,0,0,0,0,0,0,0],4096⟩,.dual ⟨#[0,-1,1,1,-1,1,-1,-1,-1],66092⟩,.dual ⟨#[0,0,0,0,0,0,0,0,0],1⟩,.dual ⟨#[0,0,0,0,0,0,0,0,0],16⟩,.dual ⟨#[0,1,-1,1,-1,1,-1,-1,-1],64⟩,.palette #[4,13,4,13,4,5,6,6,8,6,13,11,13,13,13,13],.palette #[4,13,4,13,4,5,6,9,8,9,12,11,12,13,13,13],.palette #[11,13,11,13,11,5,6,9,8,9,13,11,13,13,13,13],.pivot 9 [(⟨2,9,true⟩,2),(⟨3,9,false⟩,2)],.palette #[4,13,11,13,4,5,6,6,8,6,13,11,13,13,13,13],.dual ⟨#[-1,0,0,0,0,1,0,0,0],0⟩,.pivot 0 [(⟨0,3,true⟩,13),(⟨0,10,false⟩,14)],.pivot 0 [(⟨0,3,true⟩,13),(⟨0,9,true⟩,14)],.pivot 1 [(⟨0,1,true⟩,12),(⟨1,9,false⟩,15),(⟨1,10,true⟩,16)],.pivot 13 [(⟨8,13,false⟩,17),(⟨11,13,true⟩,17)],.dual ⟨#[-1,1,-1,0,0,1,0,0,0],0⟩,.palette #[4,13,4,13,4,5,14,14,8,14,13,11,13,13,14,13],.palette #[4,13,4,13,4,5,14,9,8,9,12,11,12,13,14,13],.palette #[11,13,11,13,11,5,14,9,8,9,13,11,13,13,14,13],.palette #[4,13,11,13,4,5,14,14,8,14,13,11,13,13,14,13],.pivot 0 [(⟨0,3,true⟩,23),(⟨0,10,false⟩,14)],.pivot 0 [(⟨0,3,true⟩,23),(⟨0,9,true⟩,14)],.pivot 1 [(⟨0,1,true⟩,12),(⟨1,9,false⟩,24),(⟨1,10,true⟩,25)],.pivot 12 [(⟨12,17,false⟩,26),(⟨12,17,true⟩,26)],.palette #[4,13,4,13,4,5,15,13,8,13,15,11,15,13,13,15],.palette #[4,13,4,13,4,5,6,13,8,13,6,11,6,13,13,13],.pivot 2 [(⟨2,16,false⟩,4)],.dual ⟨#[0,0,0,0,0,0,0,-1,-1],8192⟩,.dual ⟨#[0,0,0,0,0,0,0,0,0],65539⟩,.pivot 0 [(⟨0,16,false⟩,32)],.palette #[14,13,14,13,14,5,6,13,8,13,6,11,6,13,14,13],.pivot 9 [(⟨4,9,true⟩,19),(⟨5,9,false⟩,19)],.pivot 1 [(⟨1,3,false⟩,35)],.pivot 9 [(⟨4,9,true⟩,0),(⟨5,9,false⟩,0)],.pivot 1 [(⟨1,3,false⟩,37)],.palette #[4,13,4,15,4,13,6,13,6,15,13,14,15,13,14,15],.dual ⟨#[0,0,0,0,0,0,0,0,0],64⟩,.palette #[14,13,4,15,4,13,6,13,6,15,13,14,15,13,14,15],.dual ⟨#[1,1,-1,1,-1,-1,-1,1,-1],0⟩,.pivot 2 [(⟨2,3,true⟩,41),(⟨2,10,false⟩,42),(⟨2,15,false⟩,42)],.pivot 5 [(⟨5,16,false⟩,43)],.dual ⟨#[-1,1,1,1,-1,-1,-1,1,-1],0⟩,.pivot 2 [(⟨2,3,true⟩,41),(⟨2,10,false⟩,45),(⟨2,15,false⟩,45)],.pivot 5 [(⟨5,9,false⟩,46)],.pivot 0 [(⟨0,9,true⟩,44),(⟨0,16,true⟩,47)],.dual ⟨#[1,1,-1,-1,-1,-1,1,-1,-1],0⟩,.palette #[0,1,2,3,0,1,4,1,4,3,1,2,3,1,0,3],.dual ⟨#[-1,1,1,-1,-1,-1,1,-1,-1],0⟩,.pivot 9 [(⟨0,9,true⟩,49),(⟨1,9,false⟩,50),(⟨4,9,true⟩,51),(⟨5,9,false⟩,51),(⟨9,16,false⟩,51)],.dual ⟨#[1,1,-1,-1,1,-1,-1,-1,-1],0⟩,.dual ⟨#[-1,1,1,-1,1,-1,-1,-1,-1],0⟩,.pivot 9 [(⟨0,9,true⟩,53),(⟨1,9,false⟩,50),(⟨4,9,true⟩,54),(⟨5,9,false⟩,54),(⟨9,16,false⟩,54)],.palette #[0,1,0,2,0,1,3,1,3,2,4,0,2,4,0,2],.pivot 9 [(⟨0,9,true⟩,49),(⟨1,9,false⟩,50),(⟨4,9,true⟩,51),(⟨5,9,false⟩,51),(⟨9,16,false⟩,56)],.pivot 8 [(⟨8,11,false⟩,52),(⟨8,12,true⟩,55),(⟨8,17,false⟩,57)],.palette #[0,1,0,2,3,1,4,1,4,2,1,3,2,1,0,2],.pivot 9 [(⟨0,9,true⟩,49),(⟨1,9,false⟩,49),(⟨4,9,true⟩,59),(⟨5,9,false⟩,51),(⟨9,16,false⟩,51)],.pivot 9 [(⟨0,9,true⟩,53),(⟨1,9,false⟩,53),(⟨4,9,true⟩,59),(⟨5,9,false⟩,54),(⟨9,16,false⟩,54)],.pivot 9 [(⟨0,9,true⟩,49),(⟨1,9,false⟩,49),(⟨4,9,true⟩,59),(⟨5,9,false⟩,51),(⟨9,16,false⟩,56)],.pivot 8 [(⟨8,11,false⟩,60),(⟨8,12,true⟩,61),(⟨8,17,false⟩,62)],.pivot 2 [(⟨2,10,false⟩,58),(⟨2,15,false⟩,63)],.dual ⟨#[0,0,0,0,0,0,0,0,0],131084⟩,.dual ⟨#[-1,-1,0,1,-1,1,1,1,-1],0⟩,.dual ⟨#[-1,-1,0,-1,1,1,1,-1,-1],0⟩,.pivot 8 [(⟨8,11,false⟩,66),(⟨8,12,true⟩,67),(⟨8,15,true⟩,67)]]
private def groups : List PartitionJobs := [(c4,[((.cut 0),0)]),(c5,[((.cut 0),1)]),(c6,[((.cut 0),2)]),(c7,[((.cut 0),1)]),(c8,[((.cut 0),2)]),(c9,[((.cut 0),0)]),(c10,[((.cut 1),3),((.cut 13),4),((.cut 3),4),(.anchor,5),(.half,6)]),(c11,[((.cut 1),7),((.cut 13),4),((.cut 3),0),(.anchor,8),(.half,6)]),(c12,[((.cut 0),6)]),(c13,[((.cut 0),6)]),(c14,[((.cut 1),9),((.cut 13),10),((.cut 3),11),(.anchor,18),(.half,19)]),(c16,[((.cut 0),6)]),(c17,[((.cut 1),20),((.cut 13),21),((.cut 3),22),(.anchor,27),(.half,19)]),(c18,[((.cut 0),28)]),(c19,[((.cut 0),6)]),(c20,[((.cut 0),29)]),(c21,[((.cut 0),6)]),(c22,[((.cut 0),30)]),(c23,[((.cut 1),1),((.cut 13),31),((.cut 3),2),(.anchor,6),(.half,7)]),(c24,[((.cut 0),33)]),(c25,[((.cut 0),34)]),(c26,[((.cut 0),12)]),(c27,[((.cut 0),0)]),(c28,[((.cut 0),0)]),(c29,[((.cut 0),7)]),(c30,[((.cut 0),36)]),(c31,[((.cut 0),38)]),(c32,[((.cut 0),0)]),(c33,[((.cut 1),39),((.cut 13),40),((.cut 3),31),(.anchor,48),(.half,64)]),(c34,[((.cut 1),6),((.cut 13),65),((.cut 3),14),(.anchor,7),(.half,68)]),(c35,[((.cut 0),6)]),(c36,[((.cut 0),6)])]
private theorem checked : groups.all (partitionTest record.model nodes 4)=true := by decide +kernel
theorem rejects : Rejects record.model covers := rejects_partitionTests checked
def t4 : RejectedPartition record.model := ⟨c4,rejects _ (by decide +kernel)⟩
def t5 : RejectedPartition record.model := ⟨c5,rejects _ (by decide +kernel)⟩
def t6 : RejectedPartition record.model := ⟨c6,rejects _ (by decide +kernel)⟩
def t7 : RejectedPartition record.model := ⟨c7,rejects _ (by decide +kernel)⟩
def t8 : RejectedPartition record.model := ⟨c8,rejects _ (by decide +kernel)⟩
def t9 : RejectedPartition record.model := ⟨c9,rejects _ (by decide +kernel)⟩
def t10 : RejectedPartition record.model := ⟨c10,rejects _ (by decide +kernel)⟩
def t11 : RejectedPartition record.model := ⟨c11,rejects _ (by decide +kernel)⟩
def t12 : RejectedPartition record.model := ⟨c12,rejects _ (by decide +kernel)⟩
def t13 : RejectedPartition record.model := ⟨c13,rejects _ (by decide +kernel)⟩
def t14 : RejectedPartition record.model := ⟨c14,rejects _ (by decide +kernel)⟩
def t16 : RejectedPartition record.model := ⟨c16,rejects _ (by decide +kernel)⟩
def t17 : RejectedPartition record.model := ⟨c17,rejects _ (by decide +kernel)⟩
def t18 : RejectedPartition record.model := ⟨c18,rejects _ (by decide +kernel)⟩
def t19 : RejectedPartition record.model := ⟨c19,rejects _ (by decide +kernel)⟩
def t20 : RejectedPartition record.model := ⟨c20,rejects _ (by decide +kernel)⟩
def t21 : RejectedPartition record.model := ⟨c21,rejects _ (by decide +kernel)⟩
def t22 : RejectedPartition record.model := ⟨c22,rejects _ (by decide +kernel)⟩
def t23 : RejectedPartition record.model := ⟨c23,rejects _ (by decide +kernel)⟩
def t24 : RejectedPartition record.model := ⟨c24,rejects _ (by decide +kernel)⟩
def t25 : RejectedPartition record.model := ⟨c25,rejects _ (by decide +kernel)⟩
def t26 : RejectedPartition record.model := ⟨c26,rejects _ (by decide +kernel)⟩
def t27 : RejectedPartition record.model := ⟨c27,rejects _ (by decide +kernel)⟩
def t28 : RejectedPartition record.model := ⟨c28,rejects _ (by decide +kernel)⟩
def t29 : RejectedPartition record.model := ⟨c29,rejects _ (by decide +kernel)⟩
def t30 : RejectedPartition record.model := ⟨c30,rejects _ (by decide +kernel)⟩
def t31 : RejectedPartition record.model := ⟨c31,rejects _ (by decide +kernel)⟩
def t32 : RejectedPartition record.model := ⟨c32,rejects _ (by decide +kernel)⟩
def t33 : RejectedPartition record.model := ⟨c33,rejects _ (by decide +kernel)⟩
def t34 : RejectedPartition record.model := ⟨c34,rejects _ (by decide +kernel)⟩
def t35 : RejectedPartition record.model := ⟨c35,rejects _ (by decide +kernel)⟩
def t36 : RejectedPartition record.model := ⟨c36,rejects _ (by decide +kernel)⟩
end PolygonDissection.ExteriorPortWords.Search.HeavyS2P2L6.ZEGT4To36
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS2P2L6.ZEGT4To36.rejects
