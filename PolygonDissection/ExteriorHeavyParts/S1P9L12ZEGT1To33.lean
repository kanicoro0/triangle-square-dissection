import PolygonDissection.ExteriorHeavyParts.S1P9L12Data
import PolygonDissection.ExteriorAllBans
import PolygonDissection.ExteriorOddBan
import PolygonDissection.ExteriorPartitionRows
import PolygonDissection.ExteriorGroupedJobs
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS1P9L12.ZEGT1To33
open OddDual
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def c1 : List Block := [⟨320,2,49344⟩,⟨10242,1,7683⟩,⟨16917,1,25023⟩]
def c2 : List Block := [⟨320,2,49344⟩,⟨14346,1,4623⟩,⟨16917,1,25023⟩]
def c3 : List Block := [⟨320,2,49344⟩,⟨17538,1,29507⟩,⟨37405,1,44467⟩]
def c4 : List Block := [⟨320,2,49344⟩,⟨18562,1,30275⟩,⟨37405,1,44467⟩]
def c5 : List Block := [⟨533,1,447⟩,⟨2178,1,5699⟩,⟨16384,2,24576⟩]
def c6 : List Block := [⟨533,1,447⟩,⟨4098,2,3075⟩,⟨10248,1,7692⟩]
def c8 : List Block := [⟨533,1,447⟩,⟨4098,2,3075⟩,⟨26632,1,32268⟩]
def c9 : List Block := [⟨533,1,447⟩,⟨4160,2,52224⟩,⟨10242,1,7683⟩]
def c10 : List Block := [⟨533,1,447⟩,⟨4160,2,52224⟩,⟨18562,1,30275⟩]
def c11 : List Block := [⟨533,1,447⟩,⟨7466,1,2559⟩,⟨16384,2,24576⟩]
def c12 : List Block := [⟨533,1,447⟩,⟨10242,1,7683⟩,⟨16384,2,24576⟩]
def c13 : List Block := [⟨533,1,447⟩,⟨14346,1,4623⟩,⟨16384,2,24576⟩]
def c14 : List Block := [⟨533,1,447⟩,⟨16384,2,24576⟩,⟨36162,1,26051⟩]
def c15 : List Block := [⟨533,1,447⟩,⟨16384,2,24576⟩,⟨39106,1,31299⟩]
def c16 : List Block := [⟨533,1,447⟩,⟨17858,1,45955⟩,⟨36872,2,44044⟩]
def c17 : List Block := [⟨533,1,447⟩,⟨18562,1,30275⟩,⟨36872,2,44044⟩]
def c18 : List Block := [⟨533,1,447⟩,⟨20482,2,27651⟩,⟨42280,1,48124⟩]
def c19 : List Block := [⟨1154,1,4931⟩,⟨16384,2,24576⟩,⟨37725,1,28019⟩]
def c20 : List Block := [⟨2178,1,5699⟩,⟨4424,2,52428⟩,⟨16917,1,25023⟩]
def c21 : List Block := [⟨2178,1,5699⟩,⟨16384,2,24576⟩,⟨37725,1,28019⟩]
def c22 : List Block := [⟨2178,1,5699⟩,⟨16917,1,25023⟩,⟨37160,2,44284⟩]
def c23 : List Block := [⟨4098,2,3075⟩,⟨10248,1,7692⟩,⟨16917,1,25023⟩]
def c24 : List Block := [⟨4098,2,3075⟩,⟨10248,1,7692⟩,⟨17237,1,41343⟩]
def c25 : List Block := [⟨4098,2,3075⟩,⟨10248,1,7692⟩,⟨49973,1,49487⟩]
def c26 : List Block := [⟨4098,2,3075⟩,⟨10248,1,7692⟩,⟨50005,1,383⟩]
def c27 : List Block := [⟨4098,2,3075⟩,⟨10304,1,56832⟩,⟨49949,1,49523⟩]
def c28 : List Block := [⟨4098,2,3075⟩,⟨10568,1,57036⟩,⟨16917,1,25023⟩]
def c29 : List Block := [⟨4098,2,3075⟩,⟨16917,1,25023⟩,⟨43304,1,48892⟩]
def c30 : List Block := [⟨4098,2,3075⟩,⟨17237,1,41343⟩,⟨43016,1,48652⟩]
def c31 : List Block := [⟨4160,2,52224⟩,⟨10242,1,7683⟩,⟨49949,1,49523⟩]
def c32 : List Block := [⟨4418,2,52419⟩,⟨10248,1,7692⟩,⟨16917,1,25023⟩]
def c33 : List Block := [⟨4631,1,3516⟩,⟨8616,1,2236⟩,⟨16384,2,24576⟩]
def covers := [c1,c2,c3,c4,c5,c6,c8,c9,c10,c11,c12,c13,c14,c15,c16,c17,c18,c19,c20,c21,c22,c23,c24,c25,c26,c27,c28,c29,c30,c31,c32,c33]
private def nodes : Array Node := #[.dual ⟨#[0,0,0,0,0,0,0,0],1⟩,.palette #[14,3,14,3,14,15,6,15,6,14,15,13,13,13,14,15],.dual ⟨#[-1,0,-1,1,-1,1,1,1],0⟩,.pivot 10 [(⟨4,10,true⟩,2),(⟨5,10,false⟩,2)],.pivot 0 [(⟨0,8,false⟩,3),(⟨0,13,true⟩,3)],.dual ⟨#[0,0,0,0,0,0,0,0],4⟩,.dual ⟨#[0,0,0,0,-1,1,-1,-1],0⟩,.palette #[9,3,9,3,9,6,6,6,6,9,6,13,13,13,14,6],.palette #[9,14,9,3,9,5,14,14,14,9,14,13,12,13,14,15],.palette #[4,1,4,5,4,5,6,6,15,9,15,6,14,15,14,15],.dual ⟨#[0,-1,1,1,-1,1,-1,-1],428⟩,.dual ⟨#[-1,0,-1,1,-1,1,1,-1],0⟩,.pivot 10 [(⟨4,10,true⟩,11),(⟨5,10,false⟩,11)],.pivot 0 [(⟨0,6,true⟩,12),(⟨0,8,false⟩,12)],.dual ⟨#[0,-1,1,1,-1,0,-1,-1],0⟩,.palette #[15,1,15,15,15,10,6,10,15,15,10,13,12,13,15,15],.palette #[14,1,14,6,14,5,6,15,6,14,15,13,12,13,14,15],.pivot 6 [(⟨6,9,false⟩,14),(⟨6,12,true⟩,14),(⟨6,15,false⟩,16)],.palette #[14,1,14,6,14,15,6,15,6,14,15,13,12,13,14,15],.pivot 6 [(⟨6,9,false⟩,14),(⟨6,12,true⟩,14),(⟨6,15,false⟩,18)],.palette #[9,1,9,6,14,15,6,15,6,9,15,6,12,6,14,15],.pivot 4 [(⟨4,5,true⟩,17),(⟨4,8,false⟩,19),(⟨4,13,false⟩,20)],.palette #[14,1,14,6,9,15,6,15,6,9,15,6,12,6,14,15],.pivot 4 [(⟨4,5,true⟩,17),(⟨4,8,false⟩,22),(⟨4,13,false⟩,19)],.pivot 2 [(⟨2,7,true⟩,21),(⟨2,14,true⟩,23)],.palette #[4,1,4,5,4,5,6,6,15,14,6,15,12,15,14,15],.palette #[2,1,2,15,14,15,6,6,15,14,6,15,12,15,14,15],.pivot 4 [(⟨4,13,false⟩,26)],.pivot 4 [(⟨4,7,true⟩,26)],.pivot 3 [(⟨3,7,false⟩,27),(⟨3,13,true⟩,28)],.palette #[6,1,6,15,6,10,6,10,6,6,10,13,12,13,6,15],.dual ⟨#[0,-1,1,1,-1,1,-1,-1],256⟩]
private def groups : List PartitionJobs := [(c1,[((.cut 0),0)]),(c2,[((.cut 0),1)]),(c3,[((.cut 0),4)]),(c4,[((.cut 1),0),(.anchor,5),(.half,2)]),(c5,[((.cut 0),0)]),(c6,[((.cut 0),5)]),(c8,[((.cut 0),5)]),(c9,[((.cut 0),0)]),(c10,[((.cut 0),0)]),(c11,[((.cut 0),6)]),(c12,[((.cut 0),0)]),(c13,[((.cut 0),7)]),(c14,[((.cut 0),6)]),(c15,[((.cut 0),0)]),(c16,[((.cut 0),8)]),(c17,[((.cut 0),0)]),(c18,[((.cut 1),9),(.anchor,10),(.half,0)]),(c19,[((.cut 0),13)]),(c20,[((.cut 0),0)]),(c21,[((.cut 1),0),(.anchor,14),(.half,11)]),(c22,[((.cut 0),0)]),(c23,[((.cut 0),5)]),(c24,[((.cut 0),5)]),(c25,[((.cut 0),5)]),(c26,[((.cut 0),5)]),(c27,[((.cut 0),15)]),(c28,[((.cut 0),24)]),(c29,[((.cut 1),25),(.anchor,29),(.half,0)]),(c30,[((.cut 0),30)]),(c31,[((.cut 0),0)]),(c32,[((.cut 0),5)]),(c33,[((.cut 0),31)])]
private theorem checked : groups.all (partitionTest record.model nodes 4)=true := by decide +kernel
theorem rejects : Rejects record.model covers := rejects_partitionTests checked
def t1 : RejectedPartition record.model := ⟨c1,rejects _ (by decide +kernel)⟩
def t2 : RejectedPartition record.model := ⟨c2,rejects _ (by decide +kernel)⟩
def t3 : RejectedPartition record.model := ⟨c3,rejects _ (by decide +kernel)⟩
def t4 : RejectedPartition record.model := ⟨c4,rejects _ (by decide +kernel)⟩
def t5 : RejectedPartition record.model := ⟨c5,rejects _ (by decide +kernel)⟩
def t6 : RejectedPartition record.model := ⟨c6,rejects _ (by decide +kernel)⟩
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
end PolygonDissection.ExteriorPortWords.Search.HeavyS1P9L12.ZEGT1To33
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS1P9L12.ZEGT1To33.rejects
