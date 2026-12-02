import PolygonDissection.ExteriorHeavyParts.S1P4L12Data
import PolygonDissection.ExteriorAllBans
import PolygonDissection.ExteriorOddBan
import PolygonDissection.ExteriorPartitionRows
import PolygonDissection.ExteriorGroupedJobs
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS1P4L12.ZEGT1To33
open OddDual
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def c1 : List Block := [⟨258,2,195⟩,⟨2760,1,55244⟩,⟨53269,1,27711⟩]
def c2 : List Block := [⟨258,2,195⟩,⟨34504,1,45772⟩,⟨86037,1,44095⟩]
def c3 : List Block := [⟨258,2,195⟩,⟨35496,1,30716⟩,⟨86037,1,44095⟩]
def c4 : List Block := [⟨320,2,49344⟩,⟨10242,1,7683⟩,⟨49685,1,25023⟩]
def c5 : List Block := [⟨320,2,49344⟩,⟨14346,1,4623⟩,⟨49685,1,25023⟩]
def c6 : List Block := [⟨320,2,49344⟩,⟨33922,1,29507⟩,⟨86557,1,44467⟩]
def c7 : List Block := [⟨320,2,49344⟩,⟨34946,1,30275⟩,⟨86557,1,44467⟩]
def c8 : List Block := [⟨1154,1,4931⟩,⟨32768,2,24576⟩,⟨86877,1,28019⟩]
def c9 : List Block := [⟨1154,1,4931⟩,⟨33608,2,41292⟩,⟨86037,1,44095⟩]
def c10 : List Block := [⟨1216,1,54080⟩,⟨20501,1,3135⟩,⟨33026,2,24771⟩]
def c11 : List Block := [⟨1216,1,54080⟩,⟨20501,1,3135⟩,⟨99082,2,49487⟩]
def c12 : List Block := [⟨2178,1,5699⟩,⟨4424,2,52428⟩,⟨49685,1,25023⟩]
def c13 : List Block := [⟨2178,1,5699⟩,⟨16917,1,447⟩,⟨32768,2,24576⟩]
def c14 : List Block := [⟨2178,1,5699⟩,⟨20821,1,52479⟩,⟨33288,2,24972⟩]
def c15 : List Block := [⟨2178,1,5699⟩,⟨32768,2,24576⟩,⟨86877,1,28019⟩]
def c16 : List Block := [⟨2178,1,5699⟩,⟨33288,2,24972⟩,⟨86325,1,44239⟩]
def c17 : List Block := [⟨2178,1,5699⟩,⟨37160,2,27900⟩,⟨82453,1,41407⟩]
def c18 : List Block := [⟨4098,2,3075⟩,⟨10248,1,7692⟩,⟨16661,1,255⟩]
def c19 : List Block := [⟨4098,2,3075⟩,⟨10248,1,7692⟩,⟨49429,1,24831⟩]
def c21 : List Block := [⟨4098,2,3075⟩,⟨10568,1,57036⟩,⟨49685,1,25023⟩]
def c22 : List Block := [⟨4098,2,3075⟩,⟨16661,1,255⟩,⟨43016,1,32268⟩]
def c23 : List Block := [⟨4098,2,3075⟩,⟨43304,1,32508⟩,⟨82453,1,41407⟩]
def c24 : List Block := [⟨4160,2,52224⟩,⟨10242,1,7683⟩,⟨16661,1,255⟩]
def c25 : List Block := [⟨4160,2,52224⟩,⟨16661,1,255⟩,⟨41986,1,31491⟩]
def c26 : List Block := [⟨4418,2,52419⟩,⟨10248,1,7692⟩,⟨49685,1,25023⟩]
def c27 : List Block := [⟨7466,1,2559⟩,⟨16917,1,447⟩,⟨32768,2,24576⟩]
def c28 : List Block := [⟨10242,1,7683⟩,⟨16661,1,255⟩,⟨32768,2,24576⟩]
def c29 : List Block := [⟨10242,1,7683⟩,⟨33032,2,24780⟩,⟨82453,1,41407⟩]
def c30 : List Block := [⟨10242,1,7683⟩,⟨33032,2,24780⟩,⟨86581,1,44431⟩]
def c31 : List Block := [⟨10242,1,7683⟩,⟨37160,2,27900⟩,⟨82453,1,41407⟩]
def c32 : List Block := [⟨14346,1,4623⟩,⟨16661,1,255⟩,⟨32768,2,24576⟩]
def c33 : List Block := [⟨14346,1,4623⟩,⟨33056,2,24816⟩,⟨82453,1,41407⟩]
def covers := [c1,c2,c3,c4,c5,c6,c7,c8,c9,c10,c11,c12,c13,c14,c15,c16,c17,c18,c19,c21,c22,c23,c24,c25,c26,c27,c28,c29,c30,c31,c32,c33]
private def nodes : Array Node := #[.dual ⟨#[0,0,0,0,0,0,0,0],4⟩,.dual ⟨#[0,-1,1,1,-1,1,-1,-1],64⟩,.dual ⟨#[0,0,0,0,0,0,0,0],1⟩,.dual ⟨#[0,0,-1,0,-1,1,1,0],0⟩,.pivot 10 [(⟨4,10,true⟩,3),(⟨5,10,false⟩,3)],.palette #[4,1,4,5,4,5,6,15,8,15,6,15,16,6,14,15,16],.pivot 4 [(⟨4,13,true⟩,1)],.dual ⟨#[0,1,-1,1,-1,1,-1,-1],64⟩,.pivot 3 [(⟨3,10,false⟩,6),(⟨3,13,false⟩,7)],.palette #[15,3,15,3,15,16,6,16,6,15,16,13,13,13,14,15,16],.pivot 0 [(⟨0,8,false⟩,4),(⟨0,13,true⟩,4)],.dual ⟨#[-1,0,-1,1,-1,1,1,1],0⟩,.pivot 0 [(⟨0,6,true⟩,4),(⟨0,8,false⟩,4)],.palette #[4,1,4,5,4,5,6,6,15,16,6,16,12,16,14,15,16],.palette #[2,1,2,13,12,13,6,6,15,16,6,13,12,13,14,15,16],.dual ⟨#[0,-1,0,0,-1,1,1,0],0⟩,.pivot 2 [(⟨2,5,true⟩,14),(⟨2,11,false⟩,15)],.pivot 2 [(⟨2,5,true⟩,14),(⟨2,10,true⟩,15)],.pivot 3 [(⟨2,3,true⟩,4),(⟨3,10,false⟩,16),(⟨3,11,true⟩,17)],.pivot 8 [(⟨8,15,false⟩,18)],.palette #[12,1,12,3,12,13,6,6,16,16,6,13,12,13,14,16,16],.pivot 1 [(⟨0,1,true⟩,20),(⟨1,3,false⟩,4)],.dual ⟨#[0,0,0,0,0,0,0,0],512⟩,.dual ⟨#[0,-1,-1,1,-1,1,1,-1],0⟩,.dual ⟨#[0,-1,1,1,-1,0,-1,-1],0⟩,.dual ⟨#[-1,0,-1,1,-1,1,1,-1],0⟩,.dual ⟨#[0,0,0,0,0,0,0,0],16⟩,.dual ⟨#[-1,-1,0,1,-1,1,1,1],0⟩,.palette #[15,1,15,6,15,5,6,16,6,15,16,13,12,13,14,15,16],.pivot 6 [(⟨6,9,false⟩,24),(⟨6,12,true⟩,24),(⟨6,15,false⟩,28)],.palette #[15,1,15,6,15,16,6,16,6,15,16,13,12,13,14,15,16],.pivot 6 [(⟨6,9,false⟩,24),(⟨6,12,true⟩,24),(⟨6,15,false⟩,30)],.palette #[9,1,9,6,15,16,6,16,6,9,16,6,12,6,14,15,16],.pivot 4 [(⟨4,5,true⟩,29),(⟨4,8,false⟩,31),(⟨4,13,false⟩,32)],.palette #[15,1,15,6,9,16,6,16,6,9,16,6,12,6,14,15,16],.pivot 4 [(⟨4,5,true⟩,29),(⟨4,8,false⟩,34),(⟨4,13,false⟩,31)],.pivot 2 [(⟨2,7,true⟩,33),(⟨2,14,true⟩,35)],.palette #[4,1,4,5,4,5,6,6,15,16,6,15,12,15,14,15,16],.palette #[2,1,2,15,16,15,6,6,15,16,6,15,12,15,14,15,16],.pivot 4 [(⟨4,13,true⟩,38)],.pivot 4 [(⟨4,7,true⟩,38)],.pivot 3 [(⟨3,7,false⟩,39),(⟨3,13,false⟩,40)],.dual ⟨#[0,0,0,0,-1,1,-1,-1],0⟩,.dual ⟨#[-1,0,0,0,-1,1,1,0],0⟩,.palette #[8,3,8,3,8,6,6,6,8,6,6,13,13,13,14,15,6],.palette #[16,3,16,3,16,15,6,6,15,16,6,13,13,13,14,15,16]]
private def groups : List PartitionJobs := [(c1,[((.cut 1),0),(.anchor,1),(.half,2)]),(c2,[((.cut 0),4)]),(c3,[((.cut 1),5),(.anchor,8),(.half,2)]),(c4,[((.cut 0),2)]),(c5,[((.cut 0),9)]),(c6,[((.cut 0),10)]),(c7,[((.cut 1),2),(.anchor,0),(.half,11)]),(c8,[((.cut 0),12)]),(c9,[((.cut 0),2)]),(c10,[((.cut 1),13),(.anchor,19),(.half,2)]),(c11,[((.cut 0),21)]),(c12,[((.cut 0),2)]),(c13,[((.cut 0),2)]),(c14,[((.cut 1),2),(.anchor,22),(.half,23)]),(c15,[((.cut 1),2),(.anchor,24),(.half,25)]),(c16,[((.cut 1),2),(.anchor,26),(.half,27)]),(c17,[((.cut 0),2)]),(c18,[((.cut 0),0)]),(c19,[((.cut 0),0)]),(c21,[((.cut 0),36)]),(c22,[((.cut 0),0)]),(c23,[((.cut 1),37),(.anchor,41),(.half,2)]),(c24,[((.cut 0),2)]),(c25,[((.cut 0),2)]),(c26,[((.cut 0),0)]),(c27,[((.cut 0),42)]),(c28,[((.cut 0),2)]),(c29,[((.cut 0),2)]),(c30,[((.cut 0),43)]),(c31,[((.cut 0),2)]),(c32,[((.cut 0),44)]),(c33,[((.cut 0),45)])]
private theorem checked : groups.all (partitionTest record.model nodes 4)=true := by decide +kernel
theorem rejects : Rejects record.model covers := rejects_partitionTests checked
def t1 : RejectedPartition record.model := ⟨c1,rejects _ (by decide +kernel)⟩
def t2 : RejectedPartition record.model := ⟨c2,rejects _ (by decide +kernel)⟩
def t3 : RejectedPartition record.model := ⟨c3,rejects _ (by decide +kernel)⟩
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
def t15 : RejectedPartition record.model := ⟨c15,rejects _ (by decide +kernel)⟩
def t16 : RejectedPartition record.model := ⟨c16,rejects _ (by decide +kernel)⟩
def t17 : RejectedPartition record.model := ⟨c17,rejects _ (by decide +kernel)⟩
def t18 : RejectedPartition record.model := ⟨c18,rejects _ (by decide +kernel)⟩
def t19 : RejectedPartition record.model := ⟨c19,rejects _ (by decide +kernel)⟩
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
end PolygonDissection.ExteriorPortWords.Search.HeavyS1P4L12.ZEGT1To33
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS1P4L12.ZEGT1To33.rejects
