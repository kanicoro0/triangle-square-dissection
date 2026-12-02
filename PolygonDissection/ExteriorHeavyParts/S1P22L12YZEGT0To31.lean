import PolygonDissection.ExteriorHeavyParts.S1P22L12Data
import PolygonDissection.ExteriorAllBans
import PolygonDissection.ExteriorOddBan
import PolygonDissection.ExteriorPartitionRows
import PolygonDissection.ExteriorGroupedJobs
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS1P22L12.YZEGT0To31
open OddDual
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def c0 : List Block := [⟨272,2,408⟩,⟨704,1,5088⟩,⟨18473,1,3197⟩]
def c1 : List Block := [⟨272,2,408⟩,⟨704,1,5088⟩,⟨24617,1,49277⟩]
def c2 : List Block := [⟨272,2,408⟩,⟨704,1,5088⟩,⟨51241,1,27773⟩]
def c3 : List Block := [⟨272,2,408⟩,⟨8898,1,54243⟩,⟨51241,1,27773⟩]
def c4 : List Block := [⟨272,2,408⟩,⟨8900,1,54246⟩,⟨51241,1,27773⟩]
def c5 : List Block := [⟨272,2,408⟩,⟨18473,1,3197⟩,⟨33472,1,29664⟩]
def c6 : List Block := [⟨272,2,408⟩,⟨18473,1,3197⟩,⟨41606,1,45957⟩]
def c7 : List Block := [⟨272,2,408⟩,⟨18473,1,3197⟩,⟨107142,1,4997⟩]
def c8 : List Block := [⟨272,2,408⟩,⟨24617,1,49277⟩,⟨33410,1,29571⟩]
def c9 : List Block := [⟨272,2,408⟩,⟨24617,1,49277⟩,⟨33412,1,29574⟩]
def c10 : List Block := [⟨272,2,408⟩,⟨24617,1,49277⟩,⟨35522,1,32739⟩]
def c11 : List Block := [⟨272,2,408⟩,⟨24617,1,49277⟩,⟨35524,1,32742⟩]
def c12 : List Block := [⟨272,2,408⟩,⟨24617,1,49277⟩,⟨100998,1,57221⟩]
def c13 : List Block := [⟨272,2,408⟩,⟨33410,1,29571⟩,⟨84009,1,44157⟩]
def c14 : List Block := [⟨272,2,408⟩,⟨33412,1,29574⟩,⟨84009,1,44157⟩]
def c15 : List Block := [⟨272,2,408⟩,⟨41606,1,45957⟩,⟨84009,1,44157⟩]
def c16 : List Block := [⟨642,1,4995⟩,⟨8208,2,49176⟩,⟨117037,1,52731⟩]
def c17 : List Block := [⟨642,1,4995⟩,⟨8256,2,49248⟩,⟨117037,1,52731⟩]
def c18 : List Block := [⟨656,1,5016⟩,⟨8194,2,49155⟩,⟨49449,1,25085⟩]
def c19 : List Block := [⟨656,1,5016⟩,⟨8194,2,49155⟩,⟨117037,1,52731⟩]
def c20 : List Block := [⟨656,1,5016⟩,⟨8196,2,49158⟩,⟨49449,1,25085⟩]
def c21 : List Block := [⟨656,1,5016⟩,⟨8514,2,49635⟩,⟨51241,1,27773⟩]
def c22 : List Block := [⟨656,1,5016⟩,⟨8516,2,49638⟩,⟨51241,1,27773⟩]
def c23 : List Block := [⟨656,1,5016⟩,⟨10306,2,52323⟩,⟨49449,1,25085⟩]
def c24 : List Block := [⟨656,1,5016⟩,⟨10308,2,52326⟩,⟨49449,1,25085⟩]
def c25 : List Block := [⟨656,1,5016⟩,⟨24617,1,49277⟩,⟨33026,2,24963⟩]
def c26 : List Block := [⟨656,1,5016⟩,⟨24617,1,49277⟩,⟨33028,2,24966⟩]
def c27 : List Block := [⟨656,1,5016⟩,⟨24617,1,49277⟩,⟨35138,2,28131⟩]
def c28 : List Block := [⟨656,1,5016⟩,⟨24617,1,49277⟩,⟨35140,2,28134⟩]
def c29 : List Block := [⟨656,1,5016⟩,⟨24617,1,49277⟩,⟨100614,2,52613⟩]
def c30 : List Block := [⟨656,1,5016⟩,⟨24937,1,49565⟩,⟨34818,2,27651⟩]
def c31 : List Block := [⟨656,1,5016⟩,⟨24937,1,49565⟩,⟨34820,2,27654⟩]
def covers := [c0,c1,c2,c3,c4,c5,c6,c7,c8,c9,c10,c11,c12,c13,c14,c15,c16,c17,c18,c19,c20,c21,c22,c23,c24,c25,c26,c27,c28,c29,c30,c31]
private def nodes : Array Node := #[.dual ⟨#[0,0,0,0,0,0,0,0],32⟩,.dual ⟨#[1,0,-1,0,-1,1,-1,-1],0⟩,.palette #[15,13,16,15,4,15,13,9,8,9,16,15,16,13,14,15,16],.pivot 1 [(⟨1,9,false⟩,1),(⟨1,12,true⟩,1),(⟨1,15,true⟩,2)],.pivot 10 [(⟨2,10,false⟩,3),(⟨10,13,true⟩,3)],.pivot 6 [(⟨6,14,false⟩,4)],.palette #[15,16,13,5,4,5,13,13,8,13,16,15,16,13,14,15,16],.dual ⟨#[1,0,-1,1,-1,1,-1,-1],1⟩,.palette #[15,16,13,15,4,15,13,9,8,9,16,15,16,13,14,15,16],.pivot 1 [(⟨1,9,true⟩,7),(⟨1,12,false⟩,7),(⟨1,15,false⟩,8)],.pivot 10 [(⟨0,10,true⟩,9),(⟨10,13,true⟩,9)],.pivot 5 [(⟨2,5,true⟩,6),(⟨5,14,true⟩,10)],.dual ⟨#[0,0,-1,0,0,1,0,0],0⟩,.pivot 10 [(⟨5,10,true⟩,12),(⟨6,10,false⟩,12)],.palette #[11,13,13,11,4,11,12,9,8,9,12,11,12,13,14,13,13],.dual ⟨#[1,0,-1,0,-1,0,1,-1],1⟩,.dual ⟨#[1,0,0,0,-1,0,-1,1],0⟩,.pivot 2 [(⟨2,5,true⟩,15),(⟨2,6,false⟩,15),(⟨2,15,false⟩,16)],.dual ⟨#[1,0,-1,0,1,0,-1,-1],1⟩,.pivot 2 [(⟨2,5,true⟩,18),(⟨2,6,false⟩,18),(⟨2,15,false⟩,16)],.palette #[13,15,16,13,4,13,16,9,8,9,12,12,12,13,14,15,16],.pivot 1 [(⟨1,9,false⟩,17),(⟨1,12,true⟩,19),(⟨1,13,false⟩,20)],.palette #[13,15,16,13,4,13,16,9,8,9,12,11,12,13,14,15,16],.pivot 1 [(⟨1,9,false⟩,17),(⟨1,12,true⟩,19),(⟨1,13,false⟩,22)],.pivot 10 [(⟨10,11,false⟩,21),(⟨10,11,true⟩,23)],.dual ⟨#[1,0,-1,0,-1,0,1,-1],4⟩,.dual ⟨#[1,0,-1,0,1,0,-1,-1],4⟩,.pivot 1 [(⟨1,9,true⟩,25),(⟨1,12,false⟩,26),(⟨1,13,true⟩,25)],.pivot 10 [(⟨10,11,false⟩,27),(⟨10,11,true⟩,27)],.palette #[13,16,15,13,4,13,6,9,8,9,12,12,12,13,14,15,16],.pivot 1 [(⟨1,9,true⟩,16),(⟨1,12,false⟩,16),(⟨1,13,true⟩,29)],.palette #[0,1,2,0,3,0,4,5,6,5,7,8,7,0,9,2,1],.pivot 1 [(⟨1,9,true⟩,16),(⟨1,12,false⟩,16),(⟨1,13,true⟩,31)],.pivot 10 [(⟨10,11,false⟩,30),(⟨10,11,true⟩,32)],.pivot 0 [(⟨0,5,false⟩,28),(⟨0,15,true⟩,33)],.dual ⟨#[0,0,0,0,-1,1,0,0],2⟩,.palette #[13,15,16,13,4,13,15,9,8,9,16,15,16,13,14,15,16],.dual ⟨#[0,0,0,0,0,1,-1,0],2⟩,.pivot 9 [(⟨9,11,false⟩,35),(⟨9,12,true⟩,36),(⟨9,13,false⟩,37)],.dual ⟨#[0,0,0,0,-1,1,0,0],12290⟩,.dual ⟨#[0,0,0,0,0,1,-1,0],8706⟩,.pivot 1 [(⟨1,9,false⟩,1),(⟨1,11,false⟩,36),(⟨1,12,true⟩,1)],.pivot 10 [(⟨1,10,true⟩,38),(⟨9,10,true⟩,39),(⟨10,12,false⟩,40),(⟨10,13,true⟩,41)],.pivot 6 [(⟨6,14,true⟩,42)],.palette #[13,16,15,5,4,5,15,15,8,15,16,15,16,13,14,15,16],.palette #[13,16,15,13,4,13,15,9,8,9,16,15,16,13,14,15,16],.pivot 9 [(⟨9,11,false⟩,35),(⟨9,12,true⟩,45),(⟨9,13,false⟩,37)],.pivot 1 [(⟨1,9,true⟩,7),(⟨1,11,true⟩,45),(⟨1,12,false⟩,7)],.pivot 10 [(⟨1,10,false⟩,46),(⟨9,10,true⟩,39),(⟨10,12,false⟩,40),(⟨10,13,true⟩,47)],.pivot 5 [(⟨2,5,true⟩,44),(⟨5,14,false⟩,48)],.palette #[13,16,16,13,4,13,6,11,8,11,12,11,12,13,14,16,16],.dual ⟨#[1,0,0,0,-1,0,-1,-1],0⟩,.palette #[16,15,13,16,4,16,13,9,8,9,13,16,13,13,14,15,16],.pivot 1 [(⟨1,9,false⟩,51),(⟨1,12,true⟩,51),(⟨1,14,true⟩,52)],.palette #[16,13,15,16,4,16,13,9,8,9,13,16,13,13,14,15,16],.pivot 1 [(⟨1,9,true⟩,51),(⟨1,12,false⟩,51),(⟨1,14,false⟩,54)],.palette #[16,13,13,16,4,16,12,9,8,9,12,16,12,13,14,13,16],.dual ⟨#[0,-1,0,0,0,1,0,0],0⟩,.pivot 10 [(⟨3,10,true⟩,57),(⟨4,10,false⟩,57)],.dual ⟨#[0,-1,0,1,0,0,0,0],0⟩]
private def groups : List PartitionJobs := [(c0,[((.cut 0),0)]),(c1,[((.cut 0),0)]),(c2,[((.cut 0),0)]),(c3,[((.cut 0),5)]),(c4,[((.cut 0),11)]),(c5,[((.cut 0),0)]),(c6,[((.cut 0),13)]),(c7,[((.cut 0),14)]),(c8,[((.cut 0),24)]),(c9,[((.cut 0),34)]),(c10,[((.cut 0),43)]),(c11,[((.cut 0),49)]),(c12,[((.cut 0),50)]),(c13,[((.cut 0),53)]),(c14,[((.cut 0),55)]),(c15,[((.cut 0),56)]),(c16,[((.cut 0),13)]),(c17,[((.cut 0),58)]),(c18,[((.cut 0),59)]),(c19,[((.cut 0),59)]),(c20,[((.cut 0),59)]),(c21,[((.cut 0),59)]),(c22,[((.cut 0),59)]),(c23,[((.cut 0),59)]),(c24,[((.cut 0),59)]),(c25,[((.cut 0),59)]),(c26,[((.cut 0),59)]),(c27,[((.cut 0),59)]),(c28,[((.cut 0),59)]),(c29,[((.cut 0),59)]),(c30,[((.cut 0),59)]),(c31,[((.cut 0),59)])]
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
def t27 : RejectedPartition record.model := ⟨c27,rejects _ (by decide +kernel)⟩
def t28 : RejectedPartition record.model := ⟨c28,rejects _ (by decide +kernel)⟩
def t29 : RejectedPartition record.model := ⟨c29,rejects _ (by decide +kernel)⟩
def t30 : RejectedPartition record.model := ⟨c30,rejects _ (by decide +kernel)⟩
def t31 : RejectedPartition record.model := ⟨c31,rejects _ (by decide +kernel)⟩
end PolygonDissection.ExteriorPortWords.Search.HeavyS1P22L12.YZEGT0To31
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS1P22L12.YZEGT0To31.rejects
