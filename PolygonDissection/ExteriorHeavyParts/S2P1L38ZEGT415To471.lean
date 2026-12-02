import PolygonDissection.ExteriorHeavyParts.S2P1L38Data
import PolygonDissection.ExteriorAllBans
import PolygonDissection.ExteriorOddBan
import PolygonDissection.ExteriorPartitionRows
import PolygonDissection.ExteriorGroupedJobs
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS2P1L38.ZEGT415To471
open OddDual
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def c415 : List Block := [⟨648,1,2508⟩,⟨125013,1,177727⟩]
def c416 : List Block := [⟨648,1,2508⟩,⟨256023,1,26172⟩]
def c417 : List Block := [⟨648,1,2508⟩,⟨256085,1,13887⟩]
def c419 : List Block := [⟨704,1,27072⟩,⟨124951,1,190012⟩]
def c420 : List Block := [⟨704,1,27072⟩,⟨256023,1,26172⟩]
def c421 : List Block := [⟨906,1,14607⟩,⟨18453,1,1599⟩]
def c422 : List Block := [⟨906,1,14607⟩,⟨125013,1,177727⟩]
def c423 : List Block := [⟨906,1,14607⟩,⟨256085,1,13887⟩]
def c424 : List Block := [⟨936,1,2364⟩,⟨18453,1,1599⟩]
def c425 : List Block := [⟨936,1,2364⟩,⟨124951,1,190012⟩]
def c426 : List Block := [⟨936,1,2364⟩,⟨125013,1,177727⟩]
def c427 : List Block := [⟨936,1,2364⟩,⟨256023,1,26172⟩]
def c428 : List Block := [⟨936,1,2364⟩,⟨256085,1,13887⟩]
def c429 : List Block := [⟨968,1,26892⟩,⟨18453,1,1599⟩]
def c430 : List Block := [⟨968,1,26892⟩,⟨124951,1,190012⟩]
def c431 : List Block := [⟨968,1,26892⟩,⟨256023,1,26172⟩]
def c445 : List Block := [⟨8200,2,196620⟩,⟨51509,1,22223⟩]
def c456 : List Block := [⟨8842,1,211407⟩,⟨18453,1,1599⟩]
def c457 : List Block := [⟨8872,1,199164⟩,⟨18453,1,1599⟩]
def c458 : List Block := [⟨8904,1,223692⟩,⟨18453,1,1599⟩]
def c459 : List Block := [⟨9130,1,211263⟩,⟨18453,1,1599⟩]
def c460 : List Block := [⟨9192,1,223548⟩,⟨18453,1,1599⟩]
def c461 : List Block := [⟨16661,1,255⟩,⟨37896,1,24332⟩]
def c462 : List Block := [⟨16661,1,255⟩,⟨39976,1,22844⟩]
def c463 : List Block := [⟨16661,1,255⟩,⟨46120,1,220988⟩]
def c464 : List Block := [⟨16661,1,255⟩,⟨70658,1,114435⟩]
def c465 : List Block := [⟨16661,1,255⟩,⟨70664,1,102156⟩]
def c467 : List Block := [⟨16661,1,255⟩,⟨72714,1,112911⟩]
def c468 : List Block := [⟨16661,1,255⟩,⟨72744,1,100668⟩]
def c469 : List Block := [⟨16661,1,255⟩,⟨72776,1,125196⟩]
def c470 : List Block := [⟨16661,1,255⟩,⟨78914,1,188163⟩]
def c471 : List Block := [⟨16661,1,255⟩,⟨80970,1,186639⟩]
def covers := [c415,c416,c417,c419,c420,c421,c422,c423,c424,c425,c426,c427,c428,c429,c430,c431,c445,c456,c457,c458,c459,c460,c461,c462,c463,c464,c465,c467,c468,c469,c470,c471]
private def nodes : Array Node := #[.dual ⟨#[0,-1,0,1,-1,0,1,0,0],0⟩,.dual ⟨#[0,0,0,0,0,0,0,0,0],8192⟩,.dual ⟨#[0,0,-1,0,0,1,0,0,0],0⟩,.pivot 9 [(⟨4,9,true⟩,2),(⟨5,9,false⟩,2)],.pivot 1 [(⟨1,3,false⟩,3)],.palette #[13,3,13,3,13,17,13,9,9,9,17,13,17,13,14,13,13,17],.palette #[13,3,13,3,13,12,13,9,9,9,12,13,12,13,14,13,13,13],.palette #[11,13,11,5,11,5,13,9,9,9,13,11,13,13,14,13,13,13],.palette #[13,13,13,5,13,5,17,9,9,9,17,13,17,13,14,13,13,17],.palette #[13,17,13,5,13,5,13,9,9,9,17,13,17,13,14,13,13,17],.palette #[13,13,13,5,13,5,6,9,9,9,6,13,6,13,14,13,13,13],.palette #[13,12,13,5,13,5,13,9,9,9,12,13,12,13,14,13,13,13],.dual ⟨#[0,0,0,0,0,0,0,0,0],4⟩,.palette #[13,13,13,6,13,17,6,9,9,9,17,13,17,13,14,13,13,17],.palette #[13,13,13,6,13,12,6,9,9,9,12,13,12,13,14,13,13,13],.palette #[5,17,5,3,5,5,17,17,15,17,17,15,17,13,14,15,17,17],.palette #[15,17,15,3,15,15,17,12,11,12,12,11,12,13,14,15,17,17],.dual ⟨#[0,0,0,0,0,0,0,0,0],4096⟩,.dual ⟨#[0,0,0,0,0,0,0,0,0],16⟩,.palette #[11,17,11,5,11,5,17,13,17,13,17,11,17,13,14,17,17,17],.dual ⟨#[0,0,0,0,0,0,0,0,0],512⟩,.palette #[11,17,11,5,11,5,13,13,13,13,17,11,17,13,14,17,17,17],.palette #[8,13,8,5,8,5,13,13,8,13,15,15,15,13,14,15,13,13],.palette #[8,17,8,5,8,5,17,17,8,17,13,17,13,13,14,13,17,17],.dual ⟨#[-1,0,0,1,0,0,0,0,0],0⟩,.dual ⟨#[0,0,-1,1,0,0,0,0,0],0⟩,.pivot 6 [(⟨4,6,true⟩,25),(⟨5,6,false⟩,25)],.pivot 1 [(⟨1,3,false⟩,26)],.palette #[8,13,8,5,8,5,13,13,8,13,16,16,16,13,14,13,16,13]]
private def groups : List PartitionJobs := [(c415,[((.cut 0),0)]),(c416,[((.cut 0),0)]),(c417,[((.cut 0),0)]),(c419,[((.cut 0),1)]),(c420,[((.cut 0),1)]),(c421,[((.cut 0),4)]),(c422,[((.cut 0),5)]),(c423,[((.cut 0),6)]),(c424,[((.cut 0),7)]),(c425,[((.cut 0),8)]),(c426,[((.cut 0),9)]),(c427,[((.cut 0),10)]),(c428,[((.cut 0),11)]),(c429,[((.cut 0),12)]),(c430,[((.cut 0),13)]),(c431,[((.cut 0),14)]),(c445,[((.cut 1),15),((.cut 13),16),((.cut 3),17),(.anchor,18),(.half,12)]),(c456,[((.cut 0),4)]),(c457,[((.cut 0),19)]),(c458,[((.cut 0),12)]),(c459,[((.cut 0),20)]),(c460,[((.cut 0),21)]),(c461,[((.cut 0),12)]),(c462,[((.cut 0),22)]),(c463,[((.cut 0),23)]),(c464,[((.cut 0),24)]),(c465,[((.cut 0),12)]),(c467,[((.cut 0),27)]),(c468,[((.cut 0),28)]),(c469,[((.cut 0),12)]),(c470,[((.cut 0),24)]),(c471,[((.cut 0),27)])]
private theorem checked : groups.all (partitionTest record.model nodes 4)=true := by decide +kernel
theorem rejects : Rejects record.model covers := rejects_partitionTests checked
def t415 : RejectedPartition record.model := ⟨c415,rejects _ (by decide +kernel)⟩
def t416 : RejectedPartition record.model := ⟨c416,rejects _ (by decide +kernel)⟩
def t417 : RejectedPartition record.model := ⟨c417,rejects _ (by decide +kernel)⟩
def t419 : RejectedPartition record.model := ⟨c419,rejects _ (by decide +kernel)⟩
def t420 : RejectedPartition record.model := ⟨c420,rejects _ (by decide +kernel)⟩
def t421 : RejectedPartition record.model := ⟨c421,rejects _ (by decide +kernel)⟩
def t422 : RejectedPartition record.model := ⟨c422,rejects _ (by decide +kernel)⟩
def t423 : RejectedPartition record.model := ⟨c423,rejects _ (by decide +kernel)⟩
def t424 : RejectedPartition record.model := ⟨c424,rejects _ (by decide +kernel)⟩
def t425 : RejectedPartition record.model := ⟨c425,rejects _ (by decide +kernel)⟩
def t426 : RejectedPartition record.model := ⟨c426,rejects _ (by decide +kernel)⟩
def t427 : RejectedPartition record.model := ⟨c427,rejects _ (by decide +kernel)⟩
def t428 : RejectedPartition record.model := ⟨c428,rejects _ (by decide +kernel)⟩
def t429 : RejectedPartition record.model := ⟨c429,rejects _ (by decide +kernel)⟩
def t430 : RejectedPartition record.model := ⟨c430,rejects _ (by decide +kernel)⟩
def t431 : RejectedPartition record.model := ⟨c431,rejects _ (by decide +kernel)⟩
def t445 : RejectedPartition record.model := ⟨c445,rejects _ (by decide +kernel)⟩
def t456 : RejectedPartition record.model := ⟨c456,rejects _ (by decide +kernel)⟩
def t457 : RejectedPartition record.model := ⟨c457,rejects _ (by decide +kernel)⟩
def t458 : RejectedPartition record.model := ⟨c458,rejects _ (by decide +kernel)⟩
def t459 : RejectedPartition record.model := ⟨c459,rejects _ (by decide +kernel)⟩
def t460 : RejectedPartition record.model := ⟨c460,rejects _ (by decide +kernel)⟩
def t461 : RejectedPartition record.model := ⟨c461,rejects _ (by decide +kernel)⟩
def t462 : RejectedPartition record.model := ⟨c462,rejects _ (by decide +kernel)⟩
def t463 : RejectedPartition record.model := ⟨c463,rejects _ (by decide +kernel)⟩
def t464 : RejectedPartition record.model := ⟨c464,rejects _ (by decide +kernel)⟩
def t465 : RejectedPartition record.model := ⟨c465,rejects _ (by decide +kernel)⟩
def t467 : RejectedPartition record.model := ⟨c467,rejects _ (by decide +kernel)⟩
def t468 : RejectedPartition record.model := ⟨c468,rejects _ (by decide +kernel)⟩
def t469 : RejectedPartition record.model := ⟨c469,rejects _ (by decide +kernel)⟩
def t470 : RejectedPartition record.model := ⟨c470,rejects _ (by decide +kernel)⟩
def t471 : RejectedPartition record.model := ⟨c471,rejects _ (by decide +kernel)⟩
end PolygonDissection.ExteriorPortWords.Search.HeavyS2P1L38.ZEGT415To471
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS2P1L38.ZEGT415To471.rejects
