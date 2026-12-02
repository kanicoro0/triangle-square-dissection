import PolygonDissection.ExteriorHeavyParts.S2P1L158Data
import PolygonDissection.ExteriorAllBans
import PolygonDissection.ExteriorOddBan
import PolygonDissection.ExteriorPartitionRows
import PolygonDissection.ExteriorGroupedJobs
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS2P1L158.ZEGT126To174
open OddDual
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def c126 : List Block := [⟨1154,1,2883⟩,⟨24597,1,196671⟩,⟨166216,2,218828⟩]
def c127 : List Block := [⟨1154,1,2883⟩,⟨24597,1,196671⟩,⟨231720,2,222972⟩]
def c128 : List Block := [⟨1154,1,2883⟩,⟨24597,1,196671⟩,⟨231752,2,198348⟩]
def c129 : List Block := [⟨1154,1,2883⟩,⟨35112,2,112380⟩,⟨90133,1,217151⟩]
def c130 : List Block := [⟨1154,1,2883⟩,⟨40968,2,208908⟩,⟨215381,1,210687⟩]
def c133 : List Block := [⟨1154,1,2883⟩,⟨57365,1,208959⟩,⟨198984,2,210636⟩]
def c135 : List Block := [⟨1154,1,2883⟩,⟨125277,1,165619⟩,⟨131072,2,163840⟩]
def c136 : List Block := [⟨1216,1,27456⟩,⟨8194,2,196611⟩,⟨248093,1,222963⟩]
def c137 : List Block := [⟨1216,1,27456⟩,⟨18711,1,100092⟩,⟨237576,2,122892⟩]
def c138 : List Block := [⟨1216,1,27456⟩,⟨24597,1,196671⟩,⟨34818,2,13827⟩]
def c139 : List Block := [⟨1216,1,27456⟩,⟨33026,2,110787⟩,⟨215061,1,185919⟩]
def c140 : List Block := [⟨1216,1,27456⟩,⟨49429,1,110847⟩,⟨198658,2,185859⟩]
def c141 : List Block := [⟨1216,1,27456⟩,⟨51221,1,13887⟩,⟨131072,2,163840⟩]
def c142 : List Block := [⟨1802,1,98895⟩,⟨26677,1,198159⟩,⟨32768,2,12288⟩]
def c143 : List Block := [⟨1802,1,98895⟩,⟨32768,2,12288⟩,⟨149525,1,165439⟩]
def c144 : List Block := [⟨2050,2,1539⟩,⟨5128,1,3852⟩,⟨49429,1,110847⟩]
def c146 : List Block := [⟨2050,2,1539⟩,⟨16661,1,98559⟩,⟨33416,1,14796⟩]
def c147 : List Block := [⟨2050,2,1539⟩,⟨16661,1,98559⟩,⟨172744,1,121292⟩]
def c149 : List Block := [⟨2050,2,1539⟩,⟨16661,1,98559⟩,⟨238280,1,100812⟩]
def c150 : List Block := [⟨2050,2,1539⟩,⟨24597,1,196671⟩,⟨33416,1,14796⟩]
def c155 : List Block := [⟨2050,2,1539⟩,⟨46120,1,212796⟩,⟨82197,1,119039⟩]
def c158 : List Block := [⟨2050,2,1539⟩,⟨49429,1,110847⟩,⟨209992,1,114444⟩]
def c162 : List Block := [⟨2112,2,26112⟩,⟨5122,1,3843⟩,⟨16661,1,98559⟩]
def c163 : List Block := [⟨2112,2,26112⟩,⟨16661,1,98559⟩,⟨42122,1,211791⟩]
def c165 : List Block := [⟨2112,2,26112⟩,⟨16661,1,98559⟩,⟨242698,1,126735⟩]
def c166 : List Block := [⟨2112,2,26112⟩,⟨24597,1,196671⟩,⟨33922,1,15171⟩]
def c167 : List Block := [⟨2112,2,26112⟩,⟨24597,1,196671⟩,⟨165258,1,211855⟩]
def c169 : List Block := [⟨2314,2,100047⟩,⟨5152,1,3888⟩,⟨253973,1,122943⟩]
def c171 : List Block := [⟨2370,2,124611⟩,⟨57365,1,208959⟩,⟨197768,1,187212⟩]
def c172 : List Block := [⟨2698,1,4047⟩,⟨24597,1,196671⟩,⟨32768,2,12288⟩]
def c173 : List Block := [⟨3594,1,1167⟩,⟨24597,1,196671⟩,⟨32768,2,12288⟩]
def c174 : List Block := [⟨5122,1,3843⟩,⟨8256,2,221184⟩,⟨49429,1,110847⟩]
def covers := [c126,c127,c128,c129,c130,c133,c135,c136,c137,c138,c139,c140,c141,c142,c143,c144,c146,c147,c149,c150,c155,c158,c162,c163,c165,c166,c167,c169,c171,c172,c173,c174]
private def nodes : Array Node := #[.dual ⟨#[-1,0,0,1,-1,0,1,0,0],0⟩,.dual ⟨#[0,0,0,0,-1,0,1,-1,0],16384⟩,.dual ⟨#[0,0,0,0,0,0,0,-1,-1],8192⟩,.pivot 12 [(⟨12,13,true⟩,1),(⟨12,16,false⟩,2),(⟨12,17,true⟩,2)],.dual ⟨#[-1,0,-1,1,-1,1,1,-1,-1],0⟩,.pivot 4 [(⟨4,5,true⟩,3),(⟨4,7,false⟩,4),(⟨4,10,false⟩,4)],.pivot 0 [(⟨0,6,true⟩,5),(⟨0,9,true⟩,5)],.dual ⟨#[0,0,0,0,0,0,0,0,0],256⟩,.dual ⟨#[-1,0,-1,1,-1,1,1,0,0],0⟩,.pivot 12 [(⟨12,13,false⟩,1),(⟨12,14,false⟩,2),(⟨12,16,false⟩,2),(⟨12,16,true⟩,2)],.pivot 4 [(⟨4,5,true⟩,9),(⟨4,7,false⟩,4),(⟨4,10,false⟩,4)],.pivot 0 [(⟨0,6,true⟩,10),(⟨0,9,true⟩,10)],.palette #[4,1,4,4,4,5,6,6,17,12,6,17,12,13,14,17,17,17],.dual ⟨#[0,0,0,0,0,0,0,0,0],8240⟩,.dual ⟨#[0,0,0,0,0,0,0,0,0],8204⟩,.dual ⟨#[-1,0,-1,1,-1,1,1,1,-1],0⟩,.dual ⟨#[-1,1,0,0,-1,0,1,-1,-1],8192⟩,.pivot 2 [(⟨2,3,false⟩,15),(⟨2,12,false⟩,16),(⟨2,12,true⟩,16),(⟨2,15,false⟩,16),(⟨2,15,true⟩,16)],.dual ⟨#[0,0,0,0,0,0,0,0,0],8195⟩,.palette #[4,1,4,5,4,5,6,6,17,17,6,15,17,13,14,15,17,17],.dual ⟨#[0,0,0,0,0,0,0,-1,0],1024⟩,.dual ⟨#[0,0,-1,1,-1,0,1,0,-1],0⟩,.pivot 16 [(⟨4,16,false⟩,21),(⟨5,16,true⟩,21)],.dual ⟨#[0,-1,1,1,-1,1,-1,-1,-1],196652⟩,.pivot 3 [(⟨2,3,true⟩,22),(⟨3,16,true⟩,23),(⟨3,17,false⟩,23)],.pivot 11 [(⟨11,14,false⟩,24)],.dual ⟨#[0,0,0,0,0,0,0,0,0],1⟩,.palette #[4,1,4,5,4,5,6,6,15,13,6,17,13,13,14,15,17,17],.dual ⟨#[0,0,0,0,0,0,0,0,0],64⟩,.dual ⟨#[1,-1,1,-1,-1,-1,1,-1,-1],0⟩,.dual ⟨#[1,1,-1,-1,-1,-1,1,-1,-1],0⟩,.pivot 2 [(⟨2,4,false⟩,29),(⟨2,10,false⟩,30),(⟨2,17,false⟩,29)],.palette #[0,1,2,3,2,3,4,4,1,3,4,0,3,3,5,1,0,2],.palette #[0,1,0,2,0,2,3,3,1,4,3,0,4,4,5,1,0,0],.pivot 10 [(⟨2,10,false⟩,30),(⟨3,10,true⟩,30),(⟨4,10,false⟩,29),(⟨5,10,true⟩,32),(⟨10,17,false⟩,33)],.pivot 3 [(⟨3,5,false⟩,31),(⟨3,10,true⟩,30),(⟨3,17,true⟩,34)],.palette #[0,1,2,3,0,3,4,4,1,3,4,2,3,3,5,1,2,0],.pivot 10 [(⟨2,10,false⟩,36),(⟨3,10,true⟩,30),(⟨4,10,false⟩,29),(⟨5,10,true⟩,29),(⟨10,17,false⟩,33)],.pivot 3 [(⟨3,5,false⟩,31),(⟨3,10,true⟩,30),(⟨3,17,true⟩,37)],.pivot 0 [(⟨0,12,true⟩,35),(⟨0,15,true⟩,38)],.dual ⟨#[0,0,0,0,0,0,0,0,0],128⟩,.pivot 7 [(⟨2,7,false⟩,30),(⟨3,7,true⟩,30),(⟨4,7,false⟩,29),(⟨5,7,true⟩,29)],.pivot 0 [(⟨0,12,false⟩,41),(⟨0,15,false⟩,41)],.dual ⟨#[0,0,0,0,0,0,0,0,-1],128⟩,.dual ⟨#[0,0,0,0,0,0,0,0,0],4⟩,.dual ⟨#[0,-1,0,1,0,0,0,0,0],0⟩,.pivot 7 [(⟨3,7,true⟩,45)],.pivot 7 [(⟨2,7,false⟩,45)],.pivot 6 [(⟨2,6,true⟩,46),(⟨3,6,false⟩,47)],.pivot 14 [(⟨6,14,true⟩,40),(⟨7,14,false⟩,28),(⟨14,15,false⟩,28)],.palette #[15,1,15,13,15,9,13,9,15,9,12,11,12,13,14,15,13,13],.dual ⟨#[-1,1,1,-1,-1,-1,1,-1,-1],0⟩,.pivot 6 [(⟨0,6,true⟩,29),(⟨1,6,false⟩,29),(⟨2,6,true⟩,51),(⟨3,6,false⟩,51)],.palette #[8,13,8,13,8,17,6,13,8,17,15,6,17,13,14,15,17,17],.pivot 8 [(⟨8,11,false⟩,52),(⟨8,12,true⟩,53),(⟨8,17,false⟩,52)],.pivot 7 [(⟨4,7,false⟩,54),(⟨5,7,true⟩,54)],.dual ⟨#[0,0,-1,1,0,0,0,0,0],0⟩,.pivot 6 [(⟨4,6,true⟩,56),(⟨5,6,false⟩,56)],.palette #[4,3,4,3,4,5,6,17,17,16,17,6,16,13,14,17,16,17],.palette #[4,17,13,17,4,5,6,17,17,16,17,6,16,13,14,17,16,17],.pivot 2 [(⟨2,17,true⟩,59)],.pivot 2 [(⟨2,16,false⟩,59)],.pivot 1 [(⟨1,16,true⟩,60),(⟨1,17,false⟩,61)],.dual ⟨#[0,0,0,0,0,0,0,0,0],16⟩,.palette #[13,11,13,17,13,5,11,10,11,12,10,11,12,13,14,13,17,17],.palette #[13,3,13,3,13,17,17,11,17,11,17,11,17,13,14,15,17,17],.palette #[13,3,13,3,13,17,17,17,17,11,11,11,17,13,14,15,17,17]]
private def groups : List PartitionJobs := [(c126,[((.cut 0),0)]),(c127,[((.cut 0),0)]),(c128,[((.cut 0),0)]),(c129,[((.cut 0),0)]),(c130,[((.cut 1),0),((.cut 13),0),((.cut 3),6),(.anchor,7),(.half,8)]),(c133,[((.cut 0),0)]),(c135,[((.cut 1),0),((.cut 13),0),((.cut 3),11),(.anchor,7),(.half,8)]),(c136,[((.cut 1),12),((.cut 13),13),((.cut 3),14),(.anchor,7),(.half,17)]),(c137,[((.cut 0),18)]),(c138,[((.cut 1),19),((.cut 13),20),((.cut 3),20),(.anchor,25),(.half,26)]),(c139,[((.cut 1),27),((.cut 13),28),((.cut 3),28),(.anchor,7),(.half,39)]),(c140,[((.cut 1),40),((.cut 13),28),((.cut 3),28),(.anchor,7),(.half,42)]),(c141,[((.cut 0),43)]),(c142,[((.cut 0),28)]),(c143,[((.cut 0),28)]),(c144,[((.cut 0),44)]),(c146,[((.cut 0),45)]),(c147,[((.cut 0),48)]),(c149,[((.cut 0),48)]),(c150,[((.cut 0),44)]),(c155,[((.cut 0),49)]),(c158,[((.cut 0),50)]),(c162,[((.cut 0),0)]),(c163,[((.cut 0),55)]),(c165,[((.cut 0),57)]),(c166,[((.cut 0),26)]),(c167,[((.cut 1),58),((.cut 13),28),((.cut 3),28),(.anchor,62),(.half,63)]),(c169,[((.cut 0),63)]),(c171,[((.cut 1),44),((.cut 13),64),((.cut 3),44),(.anchor,40),(.half,63)]),(c172,[((.cut 0),65)]),(c173,[((.cut 0),66)]),(c174,[((.cut 0),26)])]
private theorem checked : groups.all (partitionTest record.model nodes 4)=true := by decide +kernel
theorem rejects : Rejects record.model covers := rejects_partitionTests checked
def t126 : RejectedPartition record.model := ⟨c126,rejects _ (by decide +kernel)⟩
def t127 : RejectedPartition record.model := ⟨c127,rejects _ (by decide +kernel)⟩
def t128 : RejectedPartition record.model := ⟨c128,rejects _ (by decide +kernel)⟩
def t129 : RejectedPartition record.model := ⟨c129,rejects _ (by decide +kernel)⟩
def t130 : RejectedPartition record.model := ⟨c130,rejects _ (by decide +kernel)⟩
def t133 : RejectedPartition record.model := ⟨c133,rejects _ (by decide +kernel)⟩
def t135 : RejectedPartition record.model := ⟨c135,rejects _ (by decide +kernel)⟩
def t136 : RejectedPartition record.model := ⟨c136,rejects _ (by decide +kernel)⟩
def t137 : RejectedPartition record.model := ⟨c137,rejects _ (by decide +kernel)⟩
def t138 : RejectedPartition record.model := ⟨c138,rejects _ (by decide +kernel)⟩
def t139 : RejectedPartition record.model := ⟨c139,rejects _ (by decide +kernel)⟩
def t140 : RejectedPartition record.model := ⟨c140,rejects _ (by decide +kernel)⟩
def t141 : RejectedPartition record.model := ⟨c141,rejects _ (by decide +kernel)⟩
def t142 : RejectedPartition record.model := ⟨c142,rejects _ (by decide +kernel)⟩
def t143 : RejectedPartition record.model := ⟨c143,rejects _ (by decide +kernel)⟩
def t144 : RejectedPartition record.model := ⟨c144,rejects _ (by decide +kernel)⟩
def t146 : RejectedPartition record.model := ⟨c146,rejects _ (by decide +kernel)⟩
def t147 : RejectedPartition record.model := ⟨c147,rejects _ (by decide +kernel)⟩
def t149 : RejectedPartition record.model := ⟨c149,rejects _ (by decide +kernel)⟩
def t150 : RejectedPartition record.model := ⟨c150,rejects _ (by decide +kernel)⟩
def t155 : RejectedPartition record.model := ⟨c155,rejects _ (by decide +kernel)⟩
def t158 : RejectedPartition record.model := ⟨c158,rejects _ (by decide +kernel)⟩
def t162 : RejectedPartition record.model := ⟨c162,rejects _ (by decide +kernel)⟩
def t163 : RejectedPartition record.model := ⟨c163,rejects _ (by decide +kernel)⟩
def t165 : RejectedPartition record.model := ⟨c165,rejects _ (by decide +kernel)⟩
def t166 : RejectedPartition record.model := ⟨c166,rejects _ (by decide +kernel)⟩
def t167 : RejectedPartition record.model := ⟨c167,rejects _ (by decide +kernel)⟩
def t169 : RejectedPartition record.model := ⟨c169,rejects _ (by decide +kernel)⟩
def t171 : RejectedPartition record.model := ⟨c171,rejects _ (by decide +kernel)⟩
def t172 : RejectedPartition record.model := ⟨c172,rejects _ (by decide +kernel)⟩
def t173 : RejectedPartition record.model := ⟨c173,rejects _ (by decide +kernel)⟩
def t174 : RejectedPartition record.model := ⟨c174,rejects _ (by decide +kernel)⟩
end PolygonDissection.ExteriorPortWords.Search.HeavyS2P1L158.ZEGT126To174
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS2P1L158.ZEGT126To174.rejects
