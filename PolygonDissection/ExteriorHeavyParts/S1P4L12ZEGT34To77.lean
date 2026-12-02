import PolygonDissection.ExteriorHeavyParts.S1P4L12Data
import PolygonDissection.ExteriorAllBans
import PolygonDissection.ExteriorOddBan
import PolygonDissection.ExteriorPartitionRows
import PolygonDissection.ExteriorGroupedJobs
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS1P4L12.ZEGT34To77
open OddDual
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def c34 : List Block := [⟨16661,1,255⟩,⟨32768,2,24576⟩,⟨74434,1,27075⟩]
def c35 : List Block := [⟨16661,1,255⟩,⟨32768,2,24576⟩,⟨78914,1,30467⟩]
def c36 : List Block := [⟨16661,1,255⟩,⟨34498,1,45763⟩,⟨69640,2,44044⟩]
def c37 : List Block := [⟨16661,1,255⟩,⟨35466,1,30671⟩,⟨69664,2,44080⟩]
def c38 : List Block := [⟨16661,1,255⟩,⟨36866,2,27651⟩,⟨74760,1,47884⟩]
def c39 : List Block := [⟨20759,1,3324⟩,⟨32768,2,24576⟩,⟨67272,1,29388⟩]
def c40 : List Block := [⟨20759,1,3324⟩,⟨32768,2,24576⟩,⟨73920,1,26688⟩]
def c41 : List Block := [⟨20759,1,3324⟩,⟨32768,2,24576⟩,⟨75336,1,31372⟩]
def c42 : List Block := [⟨20821,1,52479⟩,⟨33282,2,24963⟩,⟨66696,1,45900⟩]
def c46 : List Block := [⟨1154,1,4931⟩,⟨20501,1,3135⟩]
def c52 : List Block := [⟨10242,1,7683⟩,⟨50005,1,41343⟩]
def c53 : List Block := [⟨10242,1,7683⟩,⟨115485,1,49523⟩]
def c54 : List Block := [⟨10242,1,7683⟩,⟨115541,1,383⟩]
def c55 : List Block := [⟨10304,1,56832⟩,⟨115479,1,49532⟩]
def c56 : List Block := [⟨14346,1,4623⟩,⟨50005,1,41343⟩]
def c57 : List Block := [⟨14346,1,4623⟩,⟨115509,1,49487⟩]
def c58 : List Block := [⟨14346,1,4623⟩,⟨115541,1,383⟩]
def c59 : List Block := [⟨14402,1,53763⟩,⟨115485,1,49523⟩]
def c62 : List Block := [⟨20501,1,3135⟩,⟨33922,1,29507⟩]
def c63 : List Block := [⟨20501,1,3135⟩,⟨34242,1,45955⟩]
def c64 : List Block := [⟨20501,1,3135⟩,⟨34762,1,45583⟩]
def c65 : List Block := [⟨20501,1,3135⟩,⟨99722,1,54159⟩]
def c66 : List Block := [⟨20501,1,3135⟩,⟨99778,1,4995⟩]
def c67 : List Block := [⟨20501,1,3135⟩,⟨100266,1,53823⟩]
def c68 : List Block := [⟨20501,1,3135⟩,⟨100298,1,4623⟩]
def c76 : List Block := [⟨43010,1,32259⟩,⟨82773,1,24959⟩]
def c77 : List Block := [⟨47114,1,29199⟩,⟨82773,1,24959⟩]
def covers := [c34,c35,c36,c37,c38,c39,c40,c41,c42,c46,c52,c53,c54,c55,c56,c57,c58,c59,c62,c63,c64,c65,c66,c67,c68,c76,c77]
private def nodes : Array Node := #[.dual ⟨#[-1,1,0,1,-1,1,-1,-1],203⟩,.dual ⟨#[0,0,0,0,0,0,0,0],1⟩,.palette #[8,15,8,3,8,5,15,15,8,15,15,13,12,13,14,15,16],.palette #[4,3,4,3,4,5,6,15,8,15,6,15,16,6,14,15,16],.dual ⟨#[0,0,0,0,0,0,0,0],16⟩,.dual ⟨#[0,0,0,0,0,0,0,0],4⟩,.dual ⟨#[0,0,-1,0,-1,1,1,0],0⟩,.pivot 10 [(⟨4,10,true⟩,6),(⟨5,10,false⟩,6)],.palette #[4,4,4,3,4,5,6,6,12,11,11,11,12,6,14,15,6],.dual ⟨#[0,1,-1,1,-1,1,-1,-1],64⟩,.pivot 4 [(⟨4,5,true⟩,8),(⟨4,7,false⟩,9),(⟨4,10,true⟩,9)],.dual ⟨#[0,-1,1,1,-1,1,-1,-1],64⟩,.pivot 3 [(⟨2,3,true⟩,10),(⟨3,5,false⟩,11),(⟨3,7,true⟩,11),(⟨3,10,false⟩,11)],.palette #[4,4,4,3,4,5,6,6,12,11,10,11,12,6,14,15,6],.pivot 4 [(⟨4,5,true⟩,13),(⟨4,7,false⟩,9),(⟨4,10,true⟩,9)],.pivot 3 [(⟨2,3,true⟩,14),(⟨3,5,false⟩,11),(⟨3,7,true⟩,11),(⟨3,10,false⟩,11)],.pivot 8 [(⟨8,9,false⟩,12),(⟨8,9,true⟩,15)],.dual ⟨#[0,-1,-1,1,-1,1,1,-1],0⟩,.pivot 2 [(⟨2,6,true⟩,7),(⟨2,15,true⟩,7)],.palette #[16,16,16,12,16,12,6,12,16,16,12,13,12,13,14,16,16],.palette #[6,3,6,3,6,16,6,16,6,6,16,13,13,13,14,6,16],.palette #[16,3,16,3,16,16,6,6,16,16,6,13,13,13,14,16,16],.palette #[6,3,6,3,6,10,6,10,6,6,10,13,13,13,14,6,6],.palette #[16,6,16,16,16,10,6,10,16,16,10,13,13,13,14,16,16],.palette #[12,3,12,3,12,16,6,6,6,6,6,16,12,16,14,6,16],.palette #[12,3,12,3,12,6,6,16,16,6,16,6,12,6,14,16,16],.palette #[4,5,4,5,4,5,6,16,16,16,16,6,12,6,14,16,16],.palette #[12,3,12,3,12,13,6,6,6,6,6,13,12,13,14,6,6],.palette #[6,15,6,12,6,12,6,12,6,6,12,13,12,13,14,15,6],.palette #[6,15,6,15,6,10,6,10,6,6,10,13,13,13,14,15,6]]
private def groups : List PartitionJobs := [(c34,[((.cut 0),0)]),(c35,[((.cut 0),1)]),(c36,[((.cut 0),2)]),(c37,[((.cut 1),3),(.anchor,0),(.half,4)]),(c38,[((.cut 0),5)]),(c39,[((.cut 0),7)]),(c40,[((.cut 0),16)]),(c41,[((.cut 1),5),(.anchor,1),(.half,17)]),(c42,[((.cut 0),18)]),(c46,[((.cut 0),1)]),(c52,[((.cut 0),1)]),(c53,[((.cut 0),1)]),(c54,[((.cut 0),1)]),(c55,[((.cut 0),19)]),(c56,[((.cut 0),20)]),(c57,[((.cut 0),21)]),(c58,[((.cut 0),22)]),(c59,[((.cut 0),23)]),(c62,[((.cut 0),1)]),(c63,[((.cut 0),1)]),(c64,[((.cut 0),24)]),(c65,[((.cut 0),25)]),(c66,[((.cut 0),1)]),(c67,[((.cut 0),26)]),(c68,[((.cut 0),27)]),(c76,[((.cut 0),28)]),(c77,[((.cut 0),29)])]
private theorem checked : groups.all (partitionTest record.model nodes 4)=true := by decide +kernel
theorem rejects : Rejects record.model covers := rejects_partitionTests checked
def t34 : RejectedPartition record.model := ⟨c34,rejects _ (by decide +kernel)⟩
def t35 : RejectedPartition record.model := ⟨c35,rejects _ (by decide +kernel)⟩
def t36 : RejectedPartition record.model := ⟨c36,rejects _ (by decide +kernel)⟩
def t37 : RejectedPartition record.model := ⟨c37,rejects _ (by decide +kernel)⟩
def t38 : RejectedPartition record.model := ⟨c38,rejects _ (by decide +kernel)⟩
def t39 : RejectedPartition record.model := ⟨c39,rejects _ (by decide +kernel)⟩
def t40 : RejectedPartition record.model := ⟨c40,rejects _ (by decide +kernel)⟩
def t41 : RejectedPartition record.model := ⟨c41,rejects _ (by decide +kernel)⟩
def t42 : RejectedPartition record.model := ⟨c42,rejects _ (by decide +kernel)⟩
def t46 : RejectedPartition record.model := ⟨c46,rejects _ (by decide +kernel)⟩
def t52 : RejectedPartition record.model := ⟨c52,rejects _ (by decide +kernel)⟩
def t53 : RejectedPartition record.model := ⟨c53,rejects _ (by decide +kernel)⟩
def t54 : RejectedPartition record.model := ⟨c54,rejects _ (by decide +kernel)⟩
def t55 : RejectedPartition record.model := ⟨c55,rejects _ (by decide +kernel)⟩
def t56 : RejectedPartition record.model := ⟨c56,rejects _ (by decide +kernel)⟩
def t57 : RejectedPartition record.model := ⟨c57,rejects _ (by decide +kernel)⟩
def t58 : RejectedPartition record.model := ⟨c58,rejects _ (by decide +kernel)⟩
def t59 : RejectedPartition record.model := ⟨c59,rejects _ (by decide +kernel)⟩
def t62 : RejectedPartition record.model := ⟨c62,rejects _ (by decide +kernel)⟩
def t63 : RejectedPartition record.model := ⟨c63,rejects _ (by decide +kernel)⟩
def t64 : RejectedPartition record.model := ⟨c64,rejects _ (by decide +kernel)⟩
def t65 : RejectedPartition record.model := ⟨c65,rejects _ (by decide +kernel)⟩
def t66 : RejectedPartition record.model := ⟨c66,rejects _ (by decide +kernel)⟩
def t67 : RejectedPartition record.model := ⟨c67,rejects _ (by decide +kernel)⟩
def t68 : RejectedPartition record.model := ⟨c68,rejects _ (by decide +kernel)⟩
def t76 : RejectedPartition record.model := ⟨c76,rejects _ (by decide +kernel)⟩
def t77 : RejectedPartition record.model := ⟨c77,rejects _ (by decide +kernel)⟩
end PolygonDissection.ExteriorPortWords.Search.HeavyS1P4L12.ZEGT34To77
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS1P4L12.ZEGT34To77.rejects
