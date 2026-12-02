import PolygonDissection.ExteriorHeavyParts.S2P1L158Data
import PolygonDissection.ExteriorAllBans
import PolygonDissection.ExteriorOddBan
import PolygonDissection.ExteriorPartitionRows
import PolygonDissection.ExteriorGroupedJobs
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS2P1L158.ZEGT421To467
open OddDual
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def c421 : List Block := [⟨33674,1,112911⟩,⟨223317,1,112191⟩]
def c423 : List Block := [⟨37890,1,16131⟩,⟨90453,1,176383⟩]
def c424 : List Block := [⟨37890,1,16131⟩,⟨221525,1,12543⟩]
def c425 : List Block := [⟨39946,1,14607⟩,⟨90453,1,176383⟩]
def c426 : List Block := [⟨39946,1,14607⟩,⟨221525,1,12543⟩]
def c441 : List Block := [⟨51221,1,13887⟩,⟨196928,2,209088⟩]
def c442 : List Block := [⟨51221,1,13887⟩,⟨204864,2,110592⟩]
def c447 : List Block := [⟨57365,1,208959⟩,⟨196608,2,184320⟩]
def c448 : List Block := [⟨57365,1,208959⟩,⟨196928,2,209088⟩]
def c451 : List Block := [⟨57685,1,184575⟩,⟨136194,1,167683⟩]
def c452 : List Block := [⟨57685,1,184575⟩,⟨138250,1,166159⟩]
def c453 : List Block := [⟨57685,1,184575⟩,⟨201730,1,188163⟩]
def c454 : List Block := [⟨57685,1,184575⟩,⟨203786,1,186639⟩]
def c455 : List Block := [⟨59415,1,210492⟩,⟨196608,2,184320⟩]
def c456 : List Block := [⟨59415,1,210492⟩,⟨196928,2,209088⟩]
def c457 : List Block := [⟨59735,1,186108⟩,⟨131072,2,163840⟩]
def c459 : List Block := [⟨106762,2,188623⟩,⟨149525,1,165439⟩]
def c461 : List Block := [⟨123159,1,188668⟩,⟨136200,1,167692⟩]
def c462 : List Block := [⟨123159,1,188668⟩,⟨136256,1,192256⟩]
def c463 : List Block := [⟨123159,1,188668⟩,⟨138280,1,166204⟩]
def c464 : List Block := [⟨123159,1,188668⟩,⟨138312,1,190732⟩]
def c465 : List Block := [⟨123221,1,164095⟩,⟨136194,1,167683⟩]
def c466 : List Block := [⟨123221,1,164095⟩,⟨138250,1,166159⟩]
def c467 : List Block := [⟨125215,1,190192⟩,⟨131072,2,163840⟩]
def covers := [c421,c423,c424,c425,c426,c441,c442,c447,c448,c451,c452,c453,c454,c455,c456,c457,c459,c461,c462,c463,c464,c465,c466,c467]
private def nodes : Array Node := #[.dual ⟨#[0,0,-1,0,-1,1,1,0,0],0⟩,.pivot 9 [(⟨4,9,true⟩,0),(⟨5,9,false⟩,0)],.palette #[13,15,13,17,13,17,13,17,13,17,12,17,12,13,14,15,13,17],.palette #[13,15,13,11,13,11,13,11,13,11,12,11,12,13,14,15,13,13],.palette #[13,15,13,15,13,17,13,17,13,17,12,12,12,13,14,15,13,17],.palette #[13,15,13,15,13,9,13,9,13,9,12,12,12,13,14,15,13,13],.dual ⟨#[0,0,0,0,0,0,0,-1,-1],8192⟩,.palette #[13,17,13,16,13,16,13,16,13,16,12,16,12,13,14,13,16,17],.palette #[13,17,13,17,13,16,13,16,13,16,12,12,12,13,14,13,16,17],.palette #[13,17,13,11,13,11,13,11,13,11,12,11,12,13,14,13,17,17],.palette #[13,17,13,17,13,9,13,9,13,9,12,12,12,13,14,13,17,17],.dual ⟨#[0,0,0,0,-1,0,1,0,-1],8195⟩,.palette #[13,13,13,17,13,6,6,6,13,6,12,6,12,13,14,13,13,17],.palette #[13,13,13,11,13,11,17,11,13,11,12,11,12,13,14,13,13,17],.palette #[13,13,13,17,13,17,6,6,13,6,12,12,12,13,14,13,13,17],.palette #[13,13,13,17,13,9,17,9,13,9,12,12,12,13,14,13,13,17],.palette #[8,17,8,11,8,11,8,11,8,11,12,11,12,8,14,8,8,17],.palette #[8,17,8,17,8,9,8,9,8,9,12,12,12,8,14,8,8,17],.dual ⟨#[0,0,0,0,-1,0,1,0,-1],4111⟩]
private def groups : List PartitionJobs := [(c421,[((.cut 0),1)]),(c423,[((.cut 0),2)]),(c424,[((.cut 0),3)]),(c425,[((.cut 0),4)]),(c426,[((.cut 0),5)]),(c441,[((.cut 0),6)]),(c442,[((.cut 0),6)]),(c447,[((.cut 0),6)]),(c448,[((.cut 0),6)]),(c451,[((.cut 0),7)]),(c452,[((.cut 0),8)]),(c453,[((.cut 0),9)]),(c454,[((.cut 0),10)]),(c455,[((.cut 0),6)]),(c456,[((.cut 0),6)]),(c457,[((.cut 0),11)]),(c459,[((.cut 0),1)]),(c461,[((.cut 0),12)]),(c462,[((.cut 0),13)]),(c463,[((.cut 0),14)]),(c464,[((.cut 0),15)]),(c465,[((.cut 0),16)]),(c466,[((.cut 0),17)]),(c467,[((.cut 0),18)])]
private theorem checked : groups.all (partitionTest record.model nodes 4)=true := by decide +kernel
theorem rejects : Rejects record.model covers := rejects_partitionTests checked
def t421 : RejectedPartition record.model := ⟨c421,rejects _ (by decide +kernel)⟩
def t423 : RejectedPartition record.model := ⟨c423,rejects _ (by decide +kernel)⟩
def t424 : RejectedPartition record.model := ⟨c424,rejects _ (by decide +kernel)⟩
def t425 : RejectedPartition record.model := ⟨c425,rejects _ (by decide +kernel)⟩
def t426 : RejectedPartition record.model := ⟨c426,rejects _ (by decide +kernel)⟩
def t441 : RejectedPartition record.model := ⟨c441,rejects _ (by decide +kernel)⟩
def t442 : RejectedPartition record.model := ⟨c442,rejects _ (by decide +kernel)⟩
def t447 : RejectedPartition record.model := ⟨c447,rejects _ (by decide +kernel)⟩
def t448 : RejectedPartition record.model := ⟨c448,rejects _ (by decide +kernel)⟩
def t451 : RejectedPartition record.model := ⟨c451,rejects _ (by decide +kernel)⟩
def t452 : RejectedPartition record.model := ⟨c452,rejects _ (by decide +kernel)⟩
def t453 : RejectedPartition record.model := ⟨c453,rejects _ (by decide +kernel)⟩
def t454 : RejectedPartition record.model := ⟨c454,rejects _ (by decide +kernel)⟩
def t455 : RejectedPartition record.model := ⟨c455,rejects _ (by decide +kernel)⟩
def t456 : RejectedPartition record.model := ⟨c456,rejects _ (by decide +kernel)⟩
def t457 : RejectedPartition record.model := ⟨c457,rejects _ (by decide +kernel)⟩
def t459 : RejectedPartition record.model := ⟨c459,rejects _ (by decide +kernel)⟩
def t461 : RejectedPartition record.model := ⟨c461,rejects _ (by decide +kernel)⟩
def t462 : RejectedPartition record.model := ⟨c462,rejects _ (by decide +kernel)⟩
def t463 : RejectedPartition record.model := ⟨c463,rejects _ (by decide +kernel)⟩
def t464 : RejectedPartition record.model := ⟨c464,rejects _ (by decide +kernel)⟩
def t465 : RejectedPartition record.model := ⟨c465,rejects _ (by decide +kernel)⟩
def t466 : RejectedPartition record.model := ⟨c466,rejects _ (by decide +kernel)⟩
def t467 : RejectedPartition record.model := ⟨c467,rejects _ (by decide +kernel)⟩
end PolygonDissection.ExteriorPortWords.Search.HeavyS2P1L158.ZEGT421To467
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS2P1L158.ZEGT421To467.rejects
