import PolygonDissection.ExteriorHeavyParts.S2P1L38Data
import PolygonDissection.ExteriorAllBans
import PolygonDissection.ExteriorOddBan
import PolygonDissection.ExteriorPartitionRows
import PolygonDissection.ExteriorGroupedJobs
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS2P1L38.ZEGT472To524
open OddDual
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def c472 : List Block := [⟨16661,1,255⟩,⟨103432,1,122636⟩]
def c473 : List Block := [⟨16661,1,255⟩,⟨105512,1,121148⟩]
def c474 : List Block := [⟨16661,1,255⟩,⟨111626,1,192271⟩]
def c475 : List Block := [⟨16661,1,255⟩,⟨111682,1,167683⟩]
def c476 : List Block := [⟨16661,1,255⟩,⟨111688,1,179980⟩]
def c477 : List Block := [⟨16661,1,255⟩,⟨113706,1,190783⟩]
def c478 : List Block := [⟨16661,1,255⟩,⟨113738,1,166159⟩]
def c479 : List Block := [⟨16661,1,255⟩,⟨113768,1,178492⟩]
def c480 : List Block := [⟨16661,1,255⟩,⟨203842,1,219395⟩]
def c481 : List Block := [⟨16661,1,255⟩,⟨209986,1,24323⟩]
def c482 : List Block := [⟨16661,1,255⟩,⟨212042,1,22799⟩]
def c483 : List Block := [⟨16661,1,255⟩,⟨234498,1,225027⟩]
def c485 : List Block := [⟨16661,1,255⟩,⟨236554,1,223503⟩]
def c486 : List Block := [⟨16661,1,255⟩,⟨236610,1,198915⟩]
def c487 : List Block := [⟨16661,1,255⟩,⟨236616,1,211212⟩]
def c488 : List Block := [⟨16661,1,255⟩,⟨242698,1,28431⟩]
def c489 : List Block := [⟨16661,1,255⟩,⟨242754,1,3843⟩]
def c490 : List Block := [⟨16661,1,255⟩,⟨242760,1,16140⟩]
def c491 : List Block := [⟨16661,1,255⟩,⟨244778,1,26943⟩]
def c492 : List Block := [⟨16661,1,255⟩,⟨244810,1,2319⟩]
def c493 : List Block := [⟨16661,1,255⟩,⟨244840,1,14652⟩]
def c494 : List Block := [⟨18711,1,14076⟩,⟨65536,2,98304⟩]
def c495 : List Block := [⟨18711,1,14076⟩,⟨106560,2,176128⟩]
def c496 : List Block := [⟨18711,1,14076⟩,⟨237632,2,12288⟩]
def c505 : List Block := [⟨18773,1,26367⟩,⟨65536,2,98304⟩]
def c506 : List Block := [⟨18773,1,26367⟩,⟨106498,2,188419⟩]
def c513 : List Block := [⟨24597,1,196671⟩,⟨229696,2,209088⟩]
def c518 : List Block := [⟨24855,1,209148⟩,⟨98304,2,118784⟩]
def c520 : List Block := [⟨24855,1,209148⟩,⟨231488,2,210432⟩]
def c522 : List Block := [⟨24861,1,196851⟩,⟨34848,2,22064⟩]
def c523 : List Block := [⟨24861,1,196851⟩,⟨231426,2,222723⟩]
def c524 : List Block := [⟨24861,1,196851⟩,⟨231488,2,210432⟩]
def covers := [c472,c473,c474,c475,c476,c477,c478,c479,c480,c481,c482,c483,c485,c486,c487,c488,c489,c490,c491,c492,c493,c494,c495,c496,c505,c506,c513,c518,c520,c522,c523,c524]
private def nodes : Array Node := #[.dual ⟨#[0,0,0,0,0,0,0,0,0],4⟩,.palette #[8,13,8,5,8,5,13,13,8,13,16,16,16,13,14,16,16,13],.dual ⟨#[0,0,-1,1,0,0,0,0,0],0⟩,.pivot 6 [(⟨4,6,true⟩,2),(⟨5,6,false⟩,2)],.pivot 1 [(⟨1,3,false⟩,3)],.dual ⟨#[-1,0,0,1,0,0,0,0,0],0⟩,.dual ⟨#[0,0,0,0,0,0,0,0,0],64⟩,.palette #[8,17,8,5,8,5,13,17,8,17,13,13,13,13,14,13,13,17],.dual ⟨#[0,0,-1,1,-1,0,1,0,0],0⟩,.pivot 6 [(⟨4,6,true⟩,8),(⟨5,6,false⟩,8)],.pivot 1 [(⟨1,3,false⟩,9)],.palette #[8,9,8,5,8,5,13,9,8,9,13,13,13,13,14,13,13,13],.dual ⟨#[0,0,0,0,-1,0,1,0,-1],16384⟩,.dual ⟨#[0,0,0,0,0,0,-1,0,-1],0⟩,.pivot 8 [(⟨8,11,false⟩,12),(⟨8,11,true⟩,12),(⟨8,14,false⟩,13),(⟨8,14,true⟩,13),(⟨8,17,false⟩,12),(⟨8,17,true⟩,12)],.dual ⟨#[0,0,0,0,0,0,0,-1,-1],8192⟩,.dual ⟨#[0,0,0,0,-1,0,0,0,-1],0⟩,.pivot 8 [(⟨8,11,false⟩,15),(⟨8,11,true⟩,15),(⟨8,12,false⟩,13),(⟨8,12,true⟩,13),(⟨8,17,false⟩,16),(⟨8,17,true⟩,16)],.palette #[4,5,4,5,4,5,17,5,17,5,5,5,5,13,14,17,17,17],.palette #[4,17,4,4,4,5,17,17,13,17,17,15,17,13,14,15,17,17],.dual ⟨#[0,0,0,-1,-1,0,1,-1,-1],0⟩,.dual ⟨#[0,0,0,0,0,0,0,0,0],132608⟩,.dual ⟨#[0,0,0,0,0,0,0,0,0],16⟩,.palette #[8,12,8,8,8,12,17,12,8,12,12,17,12,13,14,17,17,17]]
private def groups : List PartitionJobs := [(c472,[((.cut 0),0)]),(c473,[((.cut 0),1)]),(c474,[((.cut 0),4)]),(c475,[((.cut 0),5)]),(c476,[((.cut 0),0)]),(c477,[((.cut 0),6)]),(c478,[((.cut 0),4)]),(c479,[((.cut 0),7)]),(c480,[((.cut 0),5)]),(c481,[((.cut 0),5)]),(c482,[((.cut 0),4)]),(c483,[((.cut 0),5)]),(c485,[((.cut 0),4)]),(c486,[((.cut 0),5)]),(c487,[((.cut 0),0)]),(c488,[((.cut 0),4)]),(c489,[((.cut 0),5)]),(c490,[((.cut 0),0)]),(c491,[((.cut 0),6)]),(c492,[((.cut 0),10)]),(c493,[((.cut 0),11)]),(c494,[((.cut 0),14)]),(c495,[((.cut 0),15)]),(c496,[((.cut 0),15)]),(c505,[((.cut 0),17)]),(c506,[((.cut 0),15)]),(c513,[((.cut 0),18)]),(c518,[((.cut 0),15)]),(c520,[((.cut 0),15)]),(c522,[((.cut 1),19),((.cut 13),20),((.cut 3),21),(.anchor,0),(.half,22)]),(c523,[((.cut 0),9)]),(c524,[((.cut 0),23)])]
private theorem checked : groups.all (partitionTest record.model nodes 4)=true := by decide +kernel
theorem rejects : Rejects record.model covers := rejects_partitionTests checked
def t472 : RejectedPartition record.model := ⟨c472,rejects _ (by decide +kernel)⟩
def t473 : RejectedPartition record.model := ⟨c473,rejects _ (by decide +kernel)⟩
def t474 : RejectedPartition record.model := ⟨c474,rejects _ (by decide +kernel)⟩
def t475 : RejectedPartition record.model := ⟨c475,rejects _ (by decide +kernel)⟩
def t476 : RejectedPartition record.model := ⟨c476,rejects _ (by decide +kernel)⟩
def t477 : RejectedPartition record.model := ⟨c477,rejects _ (by decide +kernel)⟩
def t478 : RejectedPartition record.model := ⟨c478,rejects _ (by decide +kernel)⟩
def t479 : RejectedPartition record.model := ⟨c479,rejects _ (by decide +kernel)⟩
def t480 : RejectedPartition record.model := ⟨c480,rejects _ (by decide +kernel)⟩
def t481 : RejectedPartition record.model := ⟨c481,rejects _ (by decide +kernel)⟩
def t482 : RejectedPartition record.model := ⟨c482,rejects _ (by decide +kernel)⟩
def t483 : RejectedPartition record.model := ⟨c483,rejects _ (by decide +kernel)⟩
def t485 : RejectedPartition record.model := ⟨c485,rejects _ (by decide +kernel)⟩
def t486 : RejectedPartition record.model := ⟨c486,rejects _ (by decide +kernel)⟩
def t487 : RejectedPartition record.model := ⟨c487,rejects _ (by decide +kernel)⟩
def t488 : RejectedPartition record.model := ⟨c488,rejects _ (by decide +kernel)⟩
def t489 : RejectedPartition record.model := ⟨c489,rejects _ (by decide +kernel)⟩
def t490 : RejectedPartition record.model := ⟨c490,rejects _ (by decide +kernel)⟩
def t491 : RejectedPartition record.model := ⟨c491,rejects _ (by decide +kernel)⟩
def t492 : RejectedPartition record.model := ⟨c492,rejects _ (by decide +kernel)⟩
def t493 : RejectedPartition record.model := ⟨c493,rejects _ (by decide +kernel)⟩
def t494 : RejectedPartition record.model := ⟨c494,rejects _ (by decide +kernel)⟩
def t495 : RejectedPartition record.model := ⟨c495,rejects _ (by decide +kernel)⟩
def t496 : RejectedPartition record.model := ⟨c496,rejects _ (by decide +kernel)⟩
def t505 : RejectedPartition record.model := ⟨c505,rejects _ (by decide +kernel)⟩
def t506 : RejectedPartition record.model := ⟨c506,rejects _ (by decide +kernel)⟩
def t513 : RejectedPartition record.model := ⟨c513,rejects _ (by decide +kernel)⟩
def t518 : RejectedPartition record.model := ⟨c518,rejects _ (by decide +kernel)⟩
def t520 : RejectedPartition record.model := ⟨c520,rejects _ (by decide +kernel)⟩
def t522 : RejectedPartition record.model := ⟨c522,rejects _ (by decide +kernel)⟩
def t523 : RejectedPartition record.model := ⟨c523,rejects _ (by decide +kernel)⟩
def t524 : RejectedPartition record.model := ⟨c524,rejects _ (by decide +kernel)⟩
end PolygonDissection.ExteriorPortWords.Search.HeavyS2P1L38.ZEGT472To524
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS2P1L38.ZEGT472To524.rejects
