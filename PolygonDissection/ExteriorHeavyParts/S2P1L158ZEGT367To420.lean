import PolygonDissection.ExteriorHeavyParts.S2P1L158Data
import PolygonDissection.ExteriorAllBans
import PolygonDissection.ExteriorOddBan
import PolygonDissection.ExteriorPartitionRows
import PolygonDissection.ExteriorGroupedJobs
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS2P1L158.ZEGT367To420
open OddDual
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def c367 : List Block := [⟨16661,1,98559⟩,⟨172096,2,118784⟩]
def c370 : List Block := [⟨16661,1,98559⟩,⟨237632,2,98304⟩]
def c371 : List Block := [⟨16661,1,98559⟩,⟨239626,2,124431⟩]
def c373 : List Block := [⟨18453,1,1599⟩,⟨33410,1,14787⟩]
def c374 : List Block := [⟨18453,1,1599⟩,⟨33674,1,112911⟩]
def c375 : List Block := [⟨18453,1,1599⟩,⟨41610,1,211407⟩]
def c376 : List Block := [⟨18453,1,1599⟩,⟨41930,1,186639⟩]
def c377 : List Block := [⟨18453,1,1599⟩,⟨107434,1,190783⟩]
def c378 : List Block := [⟨18453,1,1599⟩,⟨107466,1,166159⟩]
def c379 : List Block := [⟨18453,1,1599⟩,⟨131714,1,166339⟩]
def c381 : List Block := [⟨18453,1,1599⟩,⟨164482,1,178627⟩]
def c382 : List Block := [⟨18453,1,1599⟩,⟨164802,1,219395⟩]
def c383 : List Block := [⟨18453,1,1599⟩,⟨172738,1,121283⟩]
def c384 : List Block := [⟨18453,1,1599⟩,⟨173002,1,22799⟩]
def c385 : List Block := [⟨18453,1,1599⟩,⟨230282,1,223503⟩]
def c386 : List Block := [⟨18453,1,1599⟩,⟨230338,1,198915⟩]
def c387 : List Block := [⟨18453,1,1599⟩,⟨238218,1,125391⟩]
def c388 : List Block := [⟨18453,1,1599⟩,⟨238274,1,100803⟩]
def c389 : List Block := [⟨18453,1,1599⟩,⟨238506,1,26943⟩]
def c390 : List Block := [⟨18453,1,1599⟩,⟨238538,1,2319⟩]
def c392 : List Block := [⟨18711,1,100092⟩,⟨172096,2,118784⟩]
def c394 : List Block := [⟨18711,1,100092⟩,⟨237632,2,98304⟩]
def c396 : List Block := [⟨18773,1,124671⟩,⟨163840,2,176128⟩]
def c400 : List Block := [⟨24597,1,196671⟩,⟨164160,2,217280⟩]
def c403 : List Block := [⟨24597,1,196671⟩,⟨229696,2,196800⟩]
def c407 : List Block := [⟨26647,1,198204⟩,⟨164160,2,217280⟩]
def c408 : List Block := [⟨26647,1,198204⟩,⟨229640,2,221388⟩]
def c409 : List Block := [⟨26647,1,198204⟩,⟨229696,2,196800⟩]
def c413 : List Block := [⟨32768,2,12288⟩,⟨92503,1,177916⟩]
def c415 : List Block := [⟨32768,2,12288⟩,⟨215381,1,210687⟩]
def c416 : List Block := [⟨32768,2,12288⟩,⟨223575,1,14076⟩]
def c420 : List Block := [⟨33410,1,14787⟩,⟨223317,1,112191⟩]
def covers := [c367,c370,c371,c373,c374,c375,c376,c377,c378,c379,c381,c382,c383,c384,c385,c386,c387,c388,c389,c390,c392,c394,c396,c400,c403,c407,c408,c409,c413,c415,c416,c420]
private def nodes : Array Node := #[.dual ⟨#[0,0,0,0,0,0,0,-1,-1],8192⟩,.dual ⟨#[0,0,0,0,0,0,0,0,0],32768⟩,.dual ⟨#[0,0,-1,1,0,0,0,0,0],0⟩,.pivot 6 [(⟨4,6,true⟩,2),(⟨5,6,false⟩,2)],.dual ⟨#[0,0,0,0,0,0,0,0,0],1⟩,.palette #[11,3,11,3,11,13,13,15,15,15,13,11,13,13,14,15,13,13],.palette #[11,3,11,3,11,17,17,13,17,13,17,11,17,13,14,13,17,17],.palette #[11,3,11,3,11,17,13,13,13,13,17,11,17,13,14,13,17,17],.palette #[4,5,4,5,4,5,17,13,13,13,17,11,17,13,14,13,13,17],.palette #[11,3,11,3,11,17,13,13,13,13,17,11,17,13,14,13,13,17],.palette #[11,3,11,3,11,16,13,13,13,13,16,11,16,13,14,13,16,13],.palette #[11,3,11,3,11,13,13,17,17,17,13,11,13,13,14,17,17,17],.palette #[11,3,11,3,11,6,6,13,6,13,6,11,6,13,14,13,13,13],.palette #[4,5,4,5,4,5,6,13,13,13,6,11,6,13,14,13,13,13],.palette #[11,3,11,3,11,12,13,13,13,13,12,11,12,13,14,13,13,13],.dual ⟨#[0,0,0,0,-1,0,1,-1,-1],16384⟩,.palette #[4,5,4,5,4,5,17,16,17,16,16,16,16,13,14,17,16,17],.palette #[4,5,4,5,4,5,17,12,17,12,12,12,12,13,14,17,17,17],.palette #[11,11,11,16,11,16,17,16,17,16,16,11,16,13,14,17,16,17],.dual ⟨#[0,0,-1,0,-1,1,1,0,0],0⟩,.pivot 9 [(⟨4,9,true⟩,19),(⟨5,9,false⟩,19)],.palette #[11,11,11,12,11,12,17,12,17,12,12,11,12,13,14,17,17,17],.dual ⟨#[0,0,0,0,-1,0,1,-1,0],16384⟩,.palette #[13,15,13,12,13,12,13,9,12,9,12,13,12,13,14,15,13,13]]
private def groups : List PartitionJobs := [(c367,[((.cut 0),0)]),(c370,[((.cut 0),1)]),(c371,[((.cut 0),3)]),(c373,[((.cut 0),4)]),(c374,[((.cut 0),5)]),(c375,[((.cut 0),6)]),(c376,[((.cut 0),7)]),(c377,[((.cut 0),8)]),(c378,[((.cut 0),9)]),(c379,[((.cut 0),4)]),(c381,[((.cut 0),4)]),(c382,[((.cut 0),4)]),(c383,[((.cut 0),4)]),(c384,[((.cut 0),10)]),(c385,[((.cut 0),11)]),(c386,[((.cut 0),4)]),(c387,[((.cut 0),12)]),(c388,[((.cut 0),4)]),(c389,[((.cut 0),13)]),(c390,[((.cut 0),14)]),(c392,[((.cut 0),0)]),(c394,[((.cut 0),1)]),(c396,[((.cut 0),15)]),(c400,[((.cut 0),16)]),(c403,[((.cut 0),17)]),(c407,[((.cut 0),18)]),(c408,[((.cut 0),20)]),(c409,[((.cut 0),21)]),(c413,[((.cut 0),22)]),(c415,[((.cut 0),22)]),(c416,[((.cut 0),22)]),(c420,[((.cut 0),23)])]
private theorem checked : groups.all (partitionTest record.model nodes 4)=true := by decide +kernel
theorem rejects : Rejects record.model covers := rejects_partitionTests checked
def t367 : RejectedPartition record.model := ⟨c367,rejects _ (by decide +kernel)⟩
def t370 : RejectedPartition record.model := ⟨c370,rejects _ (by decide +kernel)⟩
def t371 : RejectedPartition record.model := ⟨c371,rejects _ (by decide +kernel)⟩
def t373 : RejectedPartition record.model := ⟨c373,rejects _ (by decide +kernel)⟩
def t374 : RejectedPartition record.model := ⟨c374,rejects _ (by decide +kernel)⟩
def t375 : RejectedPartition record.model := ⟨c375,rejects _ (by decide +kernel)⟩
def t376 : RejectedPartition record.model := ⟨c376,rejects _ (by decide +kernel)⟩
def t377 : RejectedPartition record.model := ⟨c377,rejects _ (by decide +kernel)⟩
def t378 : RejectedPartition record.model := ⟨c378,rejects _ (by decide +kernel)⟩
def t379 : RejectedPartition record.model := ⟨c379,rejects _ (by decide +kernel)⟩
def t381 : RejectedPartition record.model := ⟨c381,rejects _ (by decide +kernel)⟩
def t382 : RejectedPartition record.model := ⟨c382,rejects _ (by decide +kernel)⟩
def t383 : RejectedPartition record.model := ⟨c383,rejects _ (by decide +kernel)⟩
def t384 : RejectedPartition record.model := ⟨c384,rejects _ (by decide +kernel)⟩
def t385 : RejectedPartition record.model := ⟨c385,rejects _ (by decide +kernel)⟩
def t386 : RejectedPartition record.model := ⟨c386,rejects _ (by decide +kernel)⟩
def t387 : RejectedPartition record.model := ⟨c387,rejects _ (by decide +kernel)⟩
def t388 : RejectedPartition record.model := ⟨c388,rejects _ (by decide +kernel)⟩
def t389 : RejectedPartition record.model := ⟨c389,rejects _ (by decide +kernel)⟩
def t390 : RejectedPartition record.model := ⟨c390,rejects _ (by decide +kernel)⟩
def t392 : RejectedPartition record.model := ⟨c392,rejects _ (by decide +kernel)⟩
def t394 : RejectedPartition record.model := ⟨c394,rejects _ (by decide +kernel)⟩
def t396 : RejectedPartition record.model := ⟨c396,rejects _ (by decide +kernel)⟩
def t400 : RejectedPartition record.model := ⟨c400,rejects _ (by decide +kernel)⟩
def t403 : RejectedPartition record.model := ⟨c403,rejects _ (by decide +kernel)⟩
def t407 : RejectedPartition record.model := ⟨c407,rejects _ (by decide +kernel)⟩
def t408 : RejectedPartition record.model := ⟨c408,rejects _ (by decide +kernel)⟩
def t409 : RejectedPartition record.model := ⟨c409,rejects _ (by decide +kernel)⟩
def t413 : RejectedPartition record.model := ⟨c413,rejects _ (by decide +kernel)⟩
def t415 : RejectedPartition record.model := ⟨c415,rejects _ (by decide +kernel)⟩
def t416 : RejectedPartition record.model := ⟨c416,rejects _ (by decide +kernel)⟩
def t420 : RejectedPartition record.model := ⟨c420,rejects _ (by decide +kernel)⟩
end PolygonDissection.ExteriorPortWords.Search.HeavyS2P1L158.ZEGT367To420
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS2P1L158.ZEGT367To420.rejects
