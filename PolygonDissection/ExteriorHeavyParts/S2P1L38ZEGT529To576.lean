import PolygonDissection.ExteriorHeavyParts.S2P1L38Data
import PolygonDissection.ExteriorAllBans
import PolygonDissection.ExteriorOddBan
import PolygonDissection.ExteriorPartitionRows
import PolygonDissection.ExteriorGroupedJobs
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS2P1L38.ZEGT529To576
open OddDual
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def c529 : List Block := [⟨26911,1,210672⟩,⟨98304,2,118784⟩]
def c533 : List Block := [⟨32768,2,20480⟩,⟨84253,1,100083⟩]
def c534 : List Block := [⟨32768,2,20480⟩,⟨92503,1,186108⟩]
def c535 : List Block := [⟨32768,2,20480⟩,⟨223575,1,22268⟩]
def c551 : List Block := [⟨65536,2,98304⟩,⟨158039,1,120572⟩]
def c552 : List Block := [⟨65536,2,98304⟩,⟨190751,1,124656⟩]
def c557 : List Block := [⟨66178,1,113091⟩,⟨190549,1,112191⟩]
def c558 : List Block := [⟨66184,1,100812⟩,⟨190487,1,124476⟩]
def c559 : List Block := [⟨66184,1,100812⟩,⟨190549,1,112191⟩]
def c560 : List Block := [⟨66240,1,125376⟩,⟨190487,1,124476⟩]
def c561 : List Block := [⟨66442,1,112911⟩,⟨190549,1,112191⟩]
def c562 : List Block := [⟨66472,1,100668⟩,⟨190487,1,124476⟩]
def c563 : List Block := [⟨66472,1,100668⟩,⟨190549,1,112191⟩]
def c564 : List Block := [⟨66504,1,125196⟩,⟨190487,1,124476⟩]
def c568 : List Block := [⟨82197,1,98559⟩,⟨172096,2,110592⟩]
def c569 : List Block := [⟨82197,1,98559⟩,⟨174090,2,124431⟩]
def c575 : List Block := [⟨84253,1,100083⟩,⟨172096,2,110592⟩]
def c576 : List Block := [⟨84309,1,124671⟩,⟨163840,2,184320⟩]
def covers := [c529,c533,c534,c535,c551,c552,c557,c558,c559,c560,c561,c562,c563,c564,c568,c569,c575,c576]
private def nodes : Array Node := #[.dual ⟨#[0,0,0,0,0,0,0,-1,-1],8192⟩,.dual ⟨#[0,0,0,0,-1,0,1,-1,0],8192⟩,.dual ⟨#[0,0,0,0,-1,0,0,-1,0],0⟩,.dual ⟨#[0,0,0,0,0,0,-1,-1,0],0⟩,.pivot 8 [(⟨8,11,false⟩,1),(⟨8,11,true⟩,1),(⟨8,13,false⟩,2),(⟨8,13,true⟩,2),(⟨8,17,false⟩,3),(⟨8,17,true⟩,3)],.dual ⟨#[0,0,0,0,-1,0,1,0,-1],8195⟩,.dual ⟨#[0,0,0,0,-1,0,1,0,-1],4111⟩,.palette #[13,16,13,12,13,12,13,9,12,9,12,13,12,13,14,13,16,13],.palette #[13,13,13,16,13,6,6,9,6,9,6,13,6,13,14,13,16,13],.palette #[13,12,13,16,13,12,13,9,12,9,12,13,12,13,14,13,16,13],.palette #[13,13,13,12,13,12,16,9,12,9,12,13,12,13,14,13,16,13],.palette #[13,16,13,16,13,12,13,9,9,9,12,13,12,13,14,13,16,13],.palette #[13,13,13,16,13,16,6,9,9,9,6,13,6,13,14,13,16,13],.palette #[13,12,13,16,13,16,13,9,9,9,12,13,12,13,14,13,16,13],.palette #[13,13,13,16,13,12,16,9,9,9,12,13,12,13,14,13,16,13],.palette #[8,12,8,12,8,12,13,12,8,12,12,12,12,13,14,13,16,13],.dual ⟨#[0,0,-1,1,-1,0,1,0,0],0⟩,.pivot 6 [(⟨4,6,true⟩,16),(⟨5,6,false⟩,16)],.dual ⟨#[0,0,0,0,-1,0,1,0,-1],16384⟩]
private def groups : List PartitionJobs := [(c529,[((.cut 0),0)]),(c533,[((.cut 0),4)]),(c534,[((.cut 0),1)]),(c535,[((.cut 0),1)]),(c551,[((.cut 0),5)]),(c552,[((.cut 0),6)]),(c557,[((.cut 0),7)]),(c558,[((.cut 0),8)]),(c559,[((.cut 0),9)]),(c560,[((.cut 0),10)]),(c561,[((.cut 0),11)]),(c562,[((.cut 0),12)]),(c563,[((.cut 0),13)]),(c564,[((.cut 0),14)]),(c568,[((.cut 0),15)]),(c569,[((.cut 0),17)]),(c575,[((.cut 0),18)]),(c576,[((.cut 0),0)])]
private theorem checked : groups.all (partitionTest record.model nodes 4)=true := by decide +kernel
theorem rejects : Rejects record.model covers := rejects_partitionTests checked
def t529 : RejectedPartition record.model := ⟨c529,rejects _ (by decide +kernel)⟩
def t533 : RejectedPartition record.model := ⟨c533,rejects _ (by decide +kernel)⟩
def t534 : RejectedPartition record.model := ⟨c534,rejects _ (by decide +kernel)⟩
def t535 : RejectedPartition record.model := ⟨c535,rejects _ (by decide +kernel)⟩
def t551 : RejectedPartition record.model := ⟨c551,rejects _ (by decide +kernel)⟩
def t552 : RejectedPartition record.model := ⟨c552,rejects _ (by decide +kernel)⟩
def t557 : RejectedPartition record.model := ⟨c557,rejects _ (by decide +kernel)⟩
def t558 : RejectedPartition record.model := ⟨c558,rejects _ (by decide +kernel)⟩
def t559 : RejectedPartition record.model := ⟨c559,rejects _ (by decide +kernel)⟩
def t560 : RejectedPartition record.model := ⟨c560,rejects _ (by decide +kernel)⟩
def t561 : RejectedPartition record.model := ⟨c561,rejects _ (by decide +kernel)⟩
def t562 : RejectedPartition record.model := ⟨c562,rejects _ (by decide +kernel)⟩
def t563 : RejectedPartition record.model := ⟨c563,rejects _ (by decide +kernel)⟩
def t564 : RejectedPartition record.model := ⟨c564,rejects _ (by decide +kernel)⟩
def t568 : RejectedPartition record.model := ⟨c568,rejects _ (by decide +kernel)⟩
def t569 : RejectedPartition record.model := ⟨c569,rejects _ (by decide +kernel)⟩
def t575 : RejectedPartition record.model := ⟨c575,rejects _ (by decide +kernel)⟩
def t576 : RejectedPartition record.model := ⟨c576,rejects _ (by decide +kernel)⟩
end PolygonDissection.ExteriorPortWords.Search.HeavyS2P1L38.ZEGT529To576
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS2P1L38.ZEGT529To576.rejects
