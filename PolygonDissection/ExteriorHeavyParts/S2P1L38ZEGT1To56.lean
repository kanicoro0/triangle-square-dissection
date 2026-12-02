import PolygonDissection.ExteriorHeavyParts.S2P1L38Data
import PolygonDissection.ExteriorAllBans
import PolygonDissection.ExteriorOddBan
import PolygonDissection.ExteriorPartitionRows
import PolygonDissection.ExteriorGroupedJobs
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS2P1L38.ZEGT1To56
open OddDual
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def c1 : List Block := [⟨258,2,12483⟩,⟨8200,2,196620⟩,⟨18453,1,1599⟩,⟨230080,1,211392⟩]
def c2 : List Block := [⟨264,2,204⟩,⟨704,1,27072⟩,⟨24597,1,196671⟩,⟨231426,2,222723⟩]
def c3 : List Block := [⟨264,2,204⟩,⟨704,1,27072⟩,⟨24597,1,196671⟩,⟨234498,1,225027⟩]
def c5 : List Block := [⟨264,2,204⟩,⟨704,1,27072⟩,⟨83989,1,99903⟩,⟨172034,2,122883⟩]
def c8 : List Block := [⟨264,2,204⟩,⟨5152,1,3888⟩,⟨24597,1,196671⟩,⟨199362,1,221123⟩]
def c9 : List Block := [⟨264,2,204⟩,⟨8194,2,208899⟩,⟨66240,1,125376⟩,⟨182293,1,185919⟩]
def c14 : List Block := [⟨264,2,204⟩,⟨57365,1,217151⟩,⟨66240,1,125376⟩,⟨133122,2,177667⟩]
def c15 : List Block := [⟨264,2,204⟩,⟨57365,1,217151⟩,⟨66240,1,125376⟩,⟨136194,1,179971⟩]
def c18 : List Block := [⟨320,2,24768⟩,⟨648,1,2508⟩,⟨83989,1,99903⟩,⟨172034,2,122883⟩]
def c22 : List Block := [⟨642,1,14787⟩,⟨8200,2,196620⟩,⟨16661,1,255⟩,⟨234560,1,212736⟩]
def c24 : List Block := [⟨648,1,2508⟩,⟨8256,2,221184⟩,⟨84247,1,112380⟩,⟨163840,2,184320⟩]
def c29 : List Block := [⟨1160,1,2892⟩,⟨8194,2,208899⟩,⟨18741,1,1743⟩,⟨98304,2,118784⟩]
def c30 : List Block := [⟨1160,1,2892⟩,⟨8256,2,221184⟩,⟨18741,1,1743⟩,⟨70146,1,114051⟩]
def c33 : List Block := [⟨1160,1,2892⟩,⟨18741,1,1743⟩,⟨70146,1,114051⟩,⟨163840,2,184320⟩]
def c39 : List Block := [⟨258,2,12483⟩,⟨1216,1,27456⟩,⟨24597,1,196671⟩]
def c40 : List Block := [⟨258,2,12483⟩,⟨3656,1,25740⟩,⟨24597,1,196671⟩]
def c41 : List Block := [⟨258,2,12483⟩,⟨9416,1,224076⟩,⟨83989,1,99903⟩]
def c42 : List Block := [⟨258,2,12483⟩,⟨18453,1,1599⟩,⟨230080,1,211392⟩]
def c43 : List Block := [⟨258,2,12483⟩,⟨24597,1,196671⟩,⟨198208,1,221824⟩]
def c44 : List Block := [⟨258,2,12483⟩,⟨24597,1,196671⟩,⟨199880,1,224588⟩]
def c45 : List Block := [⟨258,2,12483⟩,⟨24597,1,196671⟩,⟨230080,1,211392⟩]
def c46 : List Block := [⟨258,2,12483⟩,⟨24597,1,196671⟩,⟨231488,2,210432⟩]
def c47 : List Block := [⟨258,2,12483⟩,⟨24597,1,196671⟩,⟨232136,1,212940⟩]
def c48 : List Block := [⟨258,2,12483⟩,⟨24597,1,196671⟩,⟨234560,1,212736⟩]
def c49 : List Block := [⟨258,2,12483⟩,⟨24597,1,196671⟩,⟨236616,1,211212⟩]
def c50 : List Block := [⟨258,2,12483⟩,⟨66752,1,125760⟩,⟨149525,1,165439⟩]
def c51 : List Block := [⟨258,2,12483⟩,⟨83989,1,99903⟩,⟨172096,2,110592⟩]
def c52 : List Block := [⟨258,2,12483⟩,⟨83989,1,99903⟩,⟨172744,1,113100⟩]
def c53 : List Block := [⟨258,2,12483⟩,⟨83989,1,99903⟩,⟨177224,1,114444⟩]
def c54 : List Block := [⟨264,2,204⟩,⟨642,1,14787⟩,⟨24597,1,196671⟩]
def c55 : List Block := [⟨264,2,204⟩,⟨642,1,14787⟩,⟨83989,1,99903⟩]
def c56 : List Block := [⟨264,2,204⟩,⟨672,1,2544⟩,⟨24597,1,196671⟩]
def covers := [c1,c2,c3,c5,c8,c9,c14,c15,c18,c22,c24,c29,c30,c33,c39,c40,c41,c42,c43,c44,c45,c46,c47,c48,c49,c50,c51,c52,c53,c54,c55,c56]
private def nodes : Array Node := #[.dual ⟨#[0,0,-1,0,-1,1,1,0,0],0⟩,.pivot 9 [(⟨4,9,true⟩,0),(⟨5,9,false⟩,0)],.dual ⟨#[0,0,0,0,0,0,0,0,0],8192⟩,.dual ⟨#[1,0,0,0,-1,0,-1,-1,1],0⟩,.pivot 13 [(⟨8,13,false⟩,3),(⟨11,13,true⟩,3)],.dual ⟨#[0,0,0,0,0,0,0,0,0],16⟩,.palette #[17,13,17,3,17,12,16,9,8,9,12,17,12,13,14,17,16,17],.palette #[13,17,13,3,13,5,16,9,8,9,12,11,12,13,14,13,16,17],.palette #[0,1,2,1,0,3,4,1,5,1,4,1,4,2,6,2,4,1],.dual ⟨#[0,0,0,0,0,0,0,0,0],2⟩,.pivot 0 [(⟨0,3,true⟩,8),(⟨0,17,true⟩,9)],.dual ⟨#[0,-1,0,1,-1,0,1,0,0],0⟩,.dual ⟨#[-1,0,0,1,0,0,0,0,0],0⟩,.dual ⟨#[0,0,0,0,0,0,0,-1,-1],8192⟩,.dual ⟨#[-1,-1,0,1,0,1,0,0,0],0⟩,.dual ⟨#[0,0,0,0,0,0,0,0,0],65539⟩,.dual ⟨#[0,1,-1,1,-1,1,-1,-1,-1],64⟩,.pivot 16 [(⟨4,16,false⟩,16),(⟨5,16,true⟩,16)],.dual ⟨#[0,-1,1,1,-1,1,-1,-1,-1],196652⟩,.pivot 3 [(⟨2,3,true⟩,17),(⟨3,16,true⟩,18),(⟨3,17,false⟩,18)],.pivot 8 [(⟨8,14,false⟩,19)],.dual ⟨#[0,0,0,0,0,0,0,0,0],4⟩,.dual ⟨#[0,0,0,0,0,0,0,0,0],4096⟩,.dual ⟨#[0,-1,1,1,-1,1,-1,-1,-1],64⟩,.dual ⟨#[0,0,0,0,0,0,0,0,0],512⟩,.dual ⟨#[0,0,0,0,-1,-1,1,-1,-1],0⟩,.palette #[11,1,11,12,11,12,17,9,8,9,12,11,12,13,14,17,17,17],.dual ⟨#[0,0,-1,0,0,1,0,0,0],0⟩,.pivot 9 [(⟨4,9,true⟩,27),(⟨5,9,false⟩,27)],.palette #[2,1,2,13,11,13,17,17,1,17,13,11,13,13,14,17,17,17],.dual ⟨#[0,-1,0,0,0,1,0,0,0],0⟩,.pivot 2 [(⟨2,5,true⟩,29),(⟨2,10,false⟩,30)],.pivot 2 [(⟨2,5,true⟩,29),(⟨2,9,true⟩,30)],.pivot 3 [(⟨2,3,true⟩,28),(⟨3,9,false⟩,31),(⟨3,10,true⟩,32)],.palette #[2,1,2,13,11,13,16,16,1,16,13,11,13,13,14,16,16,16],.pivot 2 [(⟨2,5,true⟩,34),(⟨2,10,false⟩,30)],.pivot 2 [(⟨2,5,true⟩,34),(⟨2,9,true⟩,30)],.pivot 3 [(⟨2,3,true⟩,28),(⟨3,9,false⟩,35),(⟨3,10,true⟩,36)],.pivot 14 [(⟨14,15,false⟩,33),(⟨14,15,true⟩,37)],.dual ⟨#[0,-1,0,0,-1,1,1,0,-1],0⟩,.pivot 8 [(⟨8,10,true⟩,39),(⟨8,11,false⟩,39),(⟨8,14,false⟩,18)],.pivot 9 [(⟨9,15,false⟩,40),(⟨9,15,true⟩,40)],.pivot 2 [(⟨2,16,false⟩,41),(⟨2,17,true⟩,41)],.dual ⟨#[0,0,0,0,0,0,0,0,0],132608⟩,.pivot 9 [(⟨8,9,true⟩,18),(⟨9,11,false⟩,18)],.dual ⟨#[0,0,0,0,0,0,0,0,0],131264⟩,.dual ⟨#[0,-1,0,0,-1,1,1,-1,-1],0⟩,.palette #[4,1,4,5,4,5,16,16,1,13,16,17,13,13,14,13,16,17],.palette #[4,1,4,3,4,5,16,16,1,15,16,17,13,13,14,15,16,17],.pivot 4 [(⟨4,5,true⟩,48),(⟨4,10,false⟩,16),(⟨4,17,false⟩,16)],.pivot 3 [(⟨2,3,true⟩,49),(⟨3,10,true⟩,23),(⟨3,17,true⟩,23)],.palette #[17,1,17,13,17,13,6,6,1,13,16,17,13,13,14,13,16,17],.pivot 8 [(⟨8,14,false⟩,50),(⟨8,16,false⟩,51)],.dual ⟨#[0,0,0,0,-1,0,1,0,-1],16384⟩,.dual ⟨#[0,0,0,0,-1,0,1,-1,0],131075⟩,.dual ⟨#[0,0,-1,1,-1,0,1,0,0],0⟩]
private def groups : List PartitionJobs := [(c1,[((.cut 0),1)]),(c2,[((.cut 0),2)]),(c3,[((.cut 0),4)]),(c5,[((.cut 0),2)]),(c8,[((.cut 0),5)]),(c9,[((.cut 0),6)]),(c14,[((.cut 0),7)]),(c15,[((.cut 0),10)]),(c18,[((.cut 0),11)]),(c22,[((.cut 0),12)]),(c24,[((.cut 0),11)]),(c29,[((.cut 0),13)]),(c30,[((.cut 0),14)]),(c33,[((.cut 0),14)]),(c39,[((.cut 1),15),((.cut 13),13),((.cut 3),13),(.anchor,20),(.half,12)]),(c40,[((.cut 0),21)]),(c41,[((.cut 1),21),((.cut 13),22),((.cut 3),13),(.anchor,23),(.half,12)]),(c42,[((.cut 1),24),((.cut 13),25),((.cut 3),26),(.anchor,38),(.half,12)]),(c43,[((.cut 0),15)]),(c44,[((.cut 0),42)]),(c45,[((.cut 0),43)]),(c46,[((.cut 0),43)]),(c47,[((.cut 0),44)]),(c48,[((.cut 0),45)]),(c49,[((.cut 0),46)]),(c50,[((.cut 1),47),((.cut 13),13),((.cut 3),13),(.anchor,52),(.half,12)]),(c51,[((.cut 0),53)]),(c52,[((.cut 0),1)]),(c53,[((.cut 0),54)]),(c54,[((.cut 0),12)]),(c55,[((.cut 0),12)]),(c56,[((.cut 0),55)])]
private theorem checked : groups.all (partitionTest record.model nodes 4)=true := by decide +kernel
theorem rejects : Rejects record.model covers := rejects_partitionTests checked
def t1 : RejectedPartition record.model := ⟨c1,rejects _ (by decide +kernel)⟩
def t2 : RejectedPartition record.model := ⟨c2,rejects _ (by decide +kernel)⟩
def t3 : RejectedPartition record.model := ⟨c3,rejects _ (by decide +kernel)⟩
def t5 : RejectedPartition record.model := ⟨c5,rejects _ (by decide +kernel)⟩
def t8 : RejectedPartition record.model := ⟨c8,rejects _ (by decide +kernel)⟩
def t9 : RejectedPartition record.model := ⟨c9,rejects _ (by decide +kernel)⟩
def t14 : RejectedPartition record.model := ⟨c14,rejects _ (by decide +kernel)⟩
def t15 : RejectedPartition record.model := ⟨c15,rejects _ (by decide +kernel)⟩
def t18 : RejectedPartition record.model := ⟨c18,rejects _ (by decide +kernel)⟩
def t22 : RejectedPartition record.model := ⟨c22,rejects _ (by decide +kernel)⟩
def t24 : RejectedPartition record.model := ⟨c24,rejects _ (by decide +kernel)⟩
def t29 : RejectedPartition record.model := ⟨c29,rejects _ (by decide +kernel)⟩
def t30 : RejectedPartition record.model := ⟨c30,rejects _ (by decide +kernel)⟩
def t33 : RejectedPartition record.model := ⟨c33,rejects _ (by decide +kernel)⟩
def t39 : RejectedPartition record.model := ⟨c39,rejects _ (by decide +kernel)⟩
def t40 : RejectedPartition record.model := ⟨c40,rejects _ (by decide +kernel)⟩
def t41 : RejectedPartition record.model := ⟨c41,rejects _ (by decide +kernel)⟩
def t42 : RejectedPartition record.model := ⟨c42,rejects _ (by decide +kernel)⟩
def t43 : RejectedPartition record.model := ⟨c43,rejects _ (by decide +kernel)⟩
def t44 : RejectedPartition record.model := ⟨c44,rejects _ (by decide +kernel)⟩
def t45 : RejectedPartition record.model := ⟨c45,rejects _ (by decide +kernel)⟩
def t46 : RejectedPartition record.model := ⟨c46,rejects _ (by decide +kernel)⟩
def t47 : RejectedPartition record.model := ⟨c47,rejects _ (by decide +kernel)⟩
def t48 : RejectedPartition record.model := ⟨c48,rejects _ (by decide +kernel)⟩
def t49 : RejectedPartition record.model := ⟨c49,rejects _ (by decide +kernel)⟩
def t50 : RejectedPartition record.model := ⟨c50,rejects _ (by decide +kernel)⟩
def t51 : RejectedPartition record.model := ⟨c51,rejects _ (by decide +kernel)⟩
def t52 : RejectedPartition record.model := ⟨c52,rejects _ (by decide +kernel)⟩
def t53 : RejectedPartition record.model := ⟨c53,rejects _ (by decide +kernel)⟩
def t54 : RejectedPartition record.model := ⟨c54,rejects _ (by decide +kernel)⟩
def t55 : RejectedPartition record.model := ⟨c55,rejects _ (by decide +kernel)⟩
def t56 : RejectedPartition record.model := ⟨c56,rejects _ (by decide +kernel)⟩
end PolygonDissection.ExteriorPortWords.Search.HeavyS2P1L38.ZEGT1To56
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS2P1L38.ZEGT1To56.rejects
