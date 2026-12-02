import PolygonDissection.ExteriorHeavyParts.S1P14L12Data
import PolygonDissection.ExteriorAllBans
import PolygonDissection.ExteriorOddBan
import PolygonDissection.ExteriorPartitionRows
import PolygonDissection.ExteriorGroupedJobs
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS1P14L12.ZEGT46To72
open OddDual
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def c46 : List Block := [⟨2178,1,5699⟩,⟨21533,1,3891⟩]
def c47 : List Block := [⟨2240,1,54848⟩,⟨21527,1,3900⟩]
def c49 : List Block := [⟨8586,1,2191⟩,⟨17429,1,831⟩]
def c50 : List Block := [⟨8642,1,51331⟩,⟨17429,1,831⟩]
def c51 : List Block := [⟨16661,1,255⟩,⟨43010,1,32259⟩]
def c52 : List Block := [⟨16661,1,255⟩,⟨44098,1,48387⟩]
def c53 : List Block := [⟨16661,1,255⟩,⟨47114,1,29199⟩]
def c54 : List Block := [⟨16661,1,255⟩,⟨48202,1,45327⟩]
def c55 : List Block := [⟨16661,1,255⟩,⟨109578,1,56591⟩]
def c56 : List Block := [⟨16661,1,255⟩,⟨109634,1,7427⟩]
def c57 : List Block := [⟨16661,1,255⟩,⟨113706,1,53567⟩]
def c58 : List Block := [⟨16661,1,255⟩,⟨113738,1,4367⟩]
def c60 : List Block := [⟨17429,1,831⟩,⟨41354,1,26767⟩]
def c61 : List Block := [⟨17429,1,831⟩,⟨45514,1,42127⟩]
def c62 : List Block := [⟨17429,1,831⟩,⟨106626,1,51267⟩]
def c64 : List Block := [⟨17429,1,831⟩,⟨111018,1,50367⟩]
def c65 : List Block := [⟨17429,1,831⟩,⟨111050,1,1167⟩]
def c66 : List Block := [⟨17687,1,1020⟩,⟨41480,1,31116⟩]
def c67 : List Block := [⟨17687,1,1020⟩,⟨45640,1,46476⟩]
def c68 : List Block := [⟨17687,1,1020⟩,⟨111144,1,54716⟩]
def c69 : List Block := [⟨17687,1,1020⟩,⟨111176,1,5516⟩]
def c71 : List Block := [⟨20759,1,3324⟩,⟨33800,2,25356⟩]
def c72 : List Block := [⟨21791,1,4080⟩,⟨32768,2,24576⟩]
def covers := [c46,c47,c49,c50,c51,c52,c53,c54,c55,c56,c57,c58,c60,c61,c62,c64,c65,c66,c67,c68,c69,c71,c72]
private def nodes : Array Node := #[.palette #[12,11,12,12,12,6,6,7,6,6,12,11,12,6,14,6,6],.palette #[12,12,12,16,12,16,6,6,16,16,12,11,12,16,14,16,16],.palette #[10,3,10,3,10,6,6,13,13,6,10,6,6,13,14,6,6],.dual ⟨#[0,0,0,0,0,0,0,0],1⟩,.palette #[8,3,8,3,8,6,6,6,8,6,6,15,15,15,14,15,6],.palette #[8,3,8,3,8,16,6,16,8,16,6,6,6,6,14,6,16],.palette #[8,3,8,3,8,6,6,6,8,6,16,16,6,16,14,16,16],.palette #[4,5,4,5,4,5,6,6,8,6,16,16,16,16,14,16,16],.palette #[8,3,8,3,8,9,6,9,8,9,6,6,6,6,14,6,6],.palette #[10,3,10,3,10,6,6,15,15,6,10,6,6,15,14,15,6],.palette #[10,3,10,3,10,16,6,6,6,16,10,16,6,6,14,6,16],.palette #[4,5,4,5,4,5,6,16,16,6,10,6,16,16,14,16,16],.palette #[10,3,10,3,10,11,6,6,6,11,10,11,6,6,14,6,6],.palette #[10,10,10,9,10,6,6,6,10,9,10,6,6,15,14,15,6],.palette #[10,10,10,9,10,16,6,16,10,9,10,16,6,6,14,6,16],.palette #[10,10,10,9,10,9,6,6,10,9,10,6,16,16,14,16,16],.palette #[10,10,10,9,10,11,6,11,10,9,10,11,6,6,14,6,6],.dual ⟨#[0,0,0,0,1,0,-1,-1],512⟩,.dual ⟨#[0,0,0,0,1,0,-1,-1],256⟩,.pivot 8 [(⟨8,9,true⟩,17),(⟨8,13,true⟩,17),(⟨8,14,false⟩,18)],.pivot 12 [(⟨12,15,false⟩,19),(⟨12,15,true⟩,19)]]
private def groups : List PartitionJobs := [(c46,[((.cut 0),0)]),(c47,[((.cut 0),1)]),(c49,[((.cut 0),2)]),(c50,[((.cut 0),3)]),(c51,[((.cut 0),3)]),(c52,[((.cut 0),3)]),(c53,[((.cut 0),4)]),(c54,[((.cut 0),5)]),(c55,[((.cut 0),6)]),(c56,[((.cut 0),3)]),(c57,[((.cut 0),7)]),(c58,[((.cut 0),8)]),(c60,[((.cut 0),9)]),(c61,[((.cut 0),10)]),(c62,[((.cut 0),3)]),(c64,[((.cut 0),11)]),(c65,[((.cut 0),12)]),(c66,[((.cut 0),13)]),(c67,[((.cut 0),14)]),(c68,[((.cut 0),15)]),(c69,[((.cut 0),16)]),(c71,[((.cut 0),20)]),(c72,[((.cut 0),17)])]
private theorem checked : groups.all (partitionTest record.model nodes 4)=true := by decide +kernel
theorem rejects : Rejects record.model covers := rejects_partitionTests checked
def t46 : RejectedPartition record.model := ⟨c46,rejects _ (by decide +kernel)⟩
def t47 : RejectedPartition record.model := ⟨c47,rejects _ (by decide +kernel)⟩
def t49 : RejectedPartition record.model := ⟨c49,rejects _ (by decide +kernel)⟩
def t50 : RejectedPartition record.model := ⟨c50,rejects _ (by decide +kernel)⟩
def t51 : RejectedPartition record.model := ⟨c51,rejects _ (by decide +kernel)⟩
def t52 : RejectedPartition record.model := ⟨c52,rejects _ (by decide +kernel)⟩
def t53 : RejectedPartition record.model := ⟨c53,rejects _ (by decide +kernel)⟩
def t54 : RejectedPartition record.model := ⟨c54,rejects _ (by decide +kernel)⟩
def t55 : RejectedPartition record.model := ⟨c55,rejects _ (by decide +kernel)⟩
def t56 : RejectedPartition record.model := ⟨c56,rejects _ (by decide +kernel)⟩
def t57 : RejectedPartition record.model := ⟨c57,rejects _ (by decide +kernel)⟩
def t58 : RejectedPartition record.model := ⟨c58,rejects _ (by decide +kernel)⟩
def t60 : RejectedPartition record.model := ⟨c60,rejects _ (by decide +kernel)⟩
def t61 : RejectedPartition record.model := ⟨c61,rejects _ (by decide +kernel)⟩
def t62 : RejectedPartition record.model := ⟨c62,rejects _ (by decide +kernel)⟩
def t64 : RejectedPartition record.model := ⟨c64,rejects _ (by decide +kernel)⟩
def t65 : RejectedPartition record.model := ⟨c65,rejects _ (by decide +kernel)⟩
def t66 : RejectedPartition record.model := ⟨c66,rejects _ (by decide +kernel)⟩
def t67 : RejectedPartition record.model := ⟨c67,rejects _ (by decide +kernel)⟩
def t68 : RejectedPartition record.model := ⟨c68,rejects _ (by decide +kernel)⟩
def t69 : RejectedPartition record.model := ⟨c69,rejects _ (by decide +kernel)⟩
def t71 : RejectedPartition record.model := ⟨c71,rejects _ (by decide +kernel)⟩
def t72 : RejectedPartition record.model := ⟨c72,rejects _ (by decide +kernel)⟩
end PolygonDissection.ExteriorPortWords.Search.HeavyS1P14L12.ZEGT46To72
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS1P14L12.ZEGT46To72.rejects
