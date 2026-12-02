import PolygonDissection.ExteriorHeavyParts.S1P6L12Data
import PolygonDissection.ExteriorAllBans
import PolygonDissection.ExteriorOddBan
import PolygonDissection.ExteriorPartitionRows
import PolygonDissection.ExteriorGroupedJobs
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS1P6L12.ZEGT0To40
open OddDual
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def c0 : List Block := [⟨258,2,195⟩,⟨2760,1,55244⟩,⟨20501,1,27711⟩]
def c1 : List Block := [⟨258,2,195⟩,⟨4117,1,3135⟩,⟨10304,1,56832⟩]
def c2 : List Block := [⟨258,2,195⟩,⟨4117,1,3135⟩,⟨18120,1,45772⟩]
def c3 : List Block := [⟨258,2,195⟩,⟨4117,1,3135⟩,⟨50888,1,4812⟩]
def c4 : List Block := [⟨258,2,195⟩,⟨18120,1,45772⟩,⟨36885,1,44095⟩]
def c5 : List Block := [⟨258,2,195⟩,⟨19112,1,30716⟩,⟨36885,1,44095⟩]
def c6 : List Block := [⟨320,2,49344⟩,⟨4117,1,3135⟩,⟨17538,1,29507⟩]
def c7 : List Block := [⟨320,2,49344⟩,⟨4117,1,3135⟩,⟨50826,1,53967⟩]
def c8 : List Block := [⟨320,2,49344⟩,⟨17538,1,29507⟩,⟨37405,1,44467⟩]
def c9 : List Block := [⟨320,2,49344⟩,⟨18562,1,30275⟩,⟨37405,1,44467⟩]
def c10 : List Block := [⟨1154,1,4931⟩,⟨4117,1,3135⟩,⟨16384,2,24576⟩]
def c11 : List Block := [⟨1154,1,4931⟩,⟨16384,2,24576⟩,⟨37725,1,28019⟩]
def c12 : List Block := [⟨2178,1,5699⟩,⟨4437,1,52479⟩,⟨16904,2,24972⟩]
def c13 : List Block := [⟨2178,1,5699⟩,⟨16384,2,24576⟩,⟨37725,1,28019⟩]
def c14 : List Block := [⟨2178,1,5699⟩,⟨16904,2,24972⟩,⟨37173,1,44239⟩]
def c15 : List Block := [⟨4117,1,3135⟩,⟨10242,1,7683⟩,⟨16648,2,24780⟩]
def c16 : List Block := [⟨4117,1,3135⟩,⟨10242,1,7683⟩,⟨17224,2,41292⟩]
def c17 : List Block := [⟨4117,1,3135⟩,⟨10562,1,57027⟩,⟨16904,2,24972⟩]
def c18 : List Block := [⟨4117,1,3135⟩,⟨16384,2,24576⟩,⟨34242,1,29571⟩]
def c19 : List Block := [⟨4117,1,3135⟩,⟨16384,2,24576⟩,⟨34762,1,29199⟩]
def c20 : List Block := [⟨4117,1,3135⟩,⟨16642,2,24771⟩,⟨43560,1,49084⟩]
def c21 : List Block := [⟨4375,1,3324⟩,⟨16384,2,24576⟩,⟨34504,1,29388⟩]
def c22 : List Block := [⟨4375,1,3324⟩,⟨16384,2,24576⟩,⟨41152,1,26688⟩]
def c23 : List Block := [⟨4375,1,3324⟩,⟨16384,2,24576⟩,⟨42568,1,31372⟩]
def c24 : List Block := [⟨4437,1,52479⟩,⟨16898,2,24963⟩,⟨33928,1,45900⟩]
def c25 : List Block := [⟨10242,1,7683⟩,⟨16648,2,24780⟩,⟨37429,1,44431⟩]
def c26 : List Block := [⟨10242,1,7683⟩,⟨17224,2,41292⟩,⟨36885,1,44095⟩]
def c33 : List Block := [⟨4117,1,3135⟩,⟨49930,2,49487⟩]
def c34 : List Block := [⟨4117,1,3135⟩,⟨49986,2,323⟩]
def c40 : List Block := [⟨17218,2,41283⟩,⟨43016,1,48652⟩]
def covers := [c0,c1,c2,c3,c4,c5,c6,c7,c8,c9,c10,c11,c12,c13,c14,c15,c16,c17,c18,c19,c20,c21,c22,c23,c24,c25,c26,c33,c34,c40]
private def nodes : Array Node := #[.dual ⟨#[0,0,0,0,0,0,0,0],4⟩,.dual ⟨#[0,-1,1,1,-1,1,-1,-1],64⟩,.dual ⟨#[0,0,0,0,0,0,0,0],1⟩,.palette #[4,1,4,5,4,5,6,15,8,15,15,6,12,6,15,15],.dual ⟨#[0,-1,0,0,-1,1,1,0],0⟩,.dual ⟨#[0,0,-1,0,-1,1,1,0],0⟩,.pivot 10 [(⟨4,10,true⟩,5),(⟨5,10,false⟩,5)],.palette #[4,1,4,5,4,5,6,14,8,14,6,14,15,6,14,15],.pivot 4 [(⟨4,13,true⟩,1)],.dual ⟨#[0,1,-1,1,-1,1,-1,-1],64⟩,.pivot 3 [(⟨3,10,false⟩,8),(⟨3,13,false⟩,9)],.palette #[12,3,12,3,12,13,6,15,6,15,15,13,12,13,15,15],.pivot 0 [(⟨0,8,false⟩,6),(⟨0,13,true⟩,6)],.dual ⟨#[-1,0,0,0,-1,1,1,0],0⟩,.dual ⟨#[-1,0,-1,1,-1,1,1,1],0⟩,.pivot 0 [(⟨0,6,true⟩,6),(⟨0,8,false⟩,6)],.dual ⟨#[0,0,0,0,0,0,0,0],512⟩,.dual ⟨#[0,-1,-1,1,-1,1,1,-1],0⟩,.dual ⟨#[-1,0,-1,1,-1,1,1,-1],0⟩,.dual ⟨#[-1,-1,0,1,-1,1,1,1],0⟩,.dual ⟨#[-1,0,1,1,-1,1,-1,-1],128⟩,.pivot 6 [(⟨6,9,false⟩,20),(⟨6,12,true⟩,20),(⟨6,15,false⟩,13)],.pivot 0 [(⟨0,10,true⟩,21),(⟨0,11,false⟩,21)],.palette #[12,3,12,3,12,13,6,6,6,6,6,13,12,13,14,6],.palette #[12,1,12,13,12,13,6,6,14,15,6,13,12,13,14,15],.pivot 8 [(⟨8,9,true⟩,1),(⟨8,12,false⟩,1),(⟨8,15,false⟩,24)],.pivot 10 [(⟨2,10,true⟩,25),(⟨4,10,true⟩,25)],.palette #[2,1,2,15,12,15,6,6,14,15,6,15,12,15,14,15],.pivot 4 [(⟨2,4,false⟩,25),(⟨4,11,false⟩,27)],.pivot 4 [(⟨2,4,false⟩,25),(⟨4,10,true⟩,27)],.pivot 3 [(⟨3,5,false⟩,26),(⟨3,10,false⟩,28),(⟨3,11,true⟩,29)],.palette #[4,4,4,3,4,5,6,6,12,11,11,11,12,6,14,6],.pivot 4 [(⟨4,5,true⟩,31),(⟨4,7,false⟩,9),(⟨4,10,true⟩,9)],.pivot 3 [(⟨2,3,true⟩,32),(⟨3,5,false⟩,1),(⟨3,7,true⟩,1),(⟨3,10,false⟩,1)],.palette #[4,4,4,3,4,5,6,6,12,11,10,11,12,6,14,6],.pivot 4 [(⟨4,5,true⟩,34),(⟨4,7,false⟩,9),(⟨4,10,true⟩,9)],.pivot 3 [(⟨2,3,true⟩,35),(⟨3,5,false⟩,1),(⟨3,7,true⟩,1),(⟨3,10,false⟩,1)],.pivot 8 [(⟨8,9,false⟩,33),(⟨8,9,true⟩,36)],.pivot 2 [(⟨2,6,true⟩,6),(⟨2,15,true⟩,6)],.palette #[12,1,12,3,12,6,6,6,15,15,6,6,12,6,15,15],.pivot 1 [(⟨0,1,true⟩,39),(⟨1,3,false⟩,6)],.palette #[4,1,4,5,4,5,6,13,6,6,13,13,12,13,6,6],.palette #[2,1,2,13,12,13,6,10,6,6,10,13,12,13,6,6],.pivot 2 [(⟨2,5,true⟩,42),(⟨2,11,false⟩,4)],.pivot 2 [(⟨2,5,true⟩,42),(⟨2,10,true⟩,4)],.pivot 3 [(⟨2,3,true⟩,6),(⟨3,10,false⟩,43),(⟨3,11,true⟩,44)],.palette #[12,14,12,13,12,12,14,12,14,14,12,13,12,13,14,15]]
private def groups : List PartitionJobs := [(c0,[((.cut 1),0),(.anchor,1),(.half,2)]),(c1,[((.cut 0),3)]),(c2,[((.cut 0),0)]),(c3,[((.cut 0),4)]),(c4,[((.cut 0),6)]),(c5,[((.cut 1),7),(.anchor,10),(.half,2)]),(c6,[((.cut 0),2)]),(c7,[((.cut 0),11)]),(c8,[((.cut 0),12)]),(c9,[((.cut 1),13),(.anchor,4),(.half,14)]),(c10,[((.cut 0),2)]),(c11,[((.cut 0),15)]),(c12,[((.cut 1),13),(.anchor,16),(.half,17)]),(c13,[((.cut 1),13),(.anchor,1),(.half,18)]),(c14,[((.cut 1),13),(.anchor,5),(.half,19)]),(c15,[((.cut 0),13)]),(c16,[((.cut 0),13)]),(c17,[((.cut 0),22)]),(c18,[((.cut 0),2)]),(c19,[((.cut 0),23)]),(c20,[((.cut 0),30)]),(c21,[((.cut 0),6)]),(c22,[((.cut 0),37)]),(c23,[((.cut 1),4),(.anchor,13),(.half,17)]),(c24,[((.cut 0),38)]),(c25,[((.cut 0),13)]),(c26,[((.cut 0),13)]),(c33,[((.cut 0),40)]),(c34,[((.cut 1),41),(.anchor,45),(.half,13)]),(c40,[((.cut 0),46)])]
private theorem checked : groups.all (partitionTest record.model nodes 4)=true := by decide +kernel
theorem rejects : Rejects record.model covers := rejects_partitionTests checked
def t0 : RejectedPartition record.model := ⟨c0,rejects _ (by decide +kernel)⟩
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
def t20 : RejectedPartition record.model := ⟨c20,rejects _ (by decide +kernel)⟩
def t21 : RejectedPartition record.model := ⟨c21,rejects _ (by decide +kernel)⟩
def t22 : RejectedPartition record.model := ⟨c22,rejects _ (by decide +kernel)⟩
def t23 : RejectedPartition record.model := ⟨c23,rejects _ (by decide +kernel)⟩
def t24 : RejectedPartition record.model := ⟨c24,rejects _ (by decide +kernel)⟩
def t25 : RejectedPartition record.model := ⟨c25,rejects _ (by decide +kernel)⟩
def t26 : RejectedPartition record.model := ⟨c26,rejects _ (by decide +kernel)⟩
def t33 : RejectedPartition record.model := ⟨c33,rejects _ (by decide +kernel)⟩
def t34 : RejectedPartition record.model := ⟨c34,rejects _ (by decide +kernel)⟩
def t40 : RejectedPartition record.model := ⟨c40,rejects _ (by decide +kernel)⟩
end PolygonDissection.ExteriorPortWords.Search.HeavyS1P6L12.ZEGT0To40
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS1P6L12.ZEGT0To40.rejects
