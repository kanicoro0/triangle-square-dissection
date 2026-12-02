import PolygonDissection.ExteriorHeavyParts.S1P14L2Data
import PolygonDissection.ExteriorAllBans
import PolygonDissection.ExteriorOddBan
import PolygonDissection.ExteriorPartitionRows
import PolygonDissection.ExteriorGroupedJobs
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS1P14L2.ZEGT36To81
open OddDual
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def c36 : List Block := [⟨9410,1,43843⟩,⟨20765,1,3315⟩,⟨32768,2,40960⟩]
def c37 : List Block := [⟨258,2,24771⟩,⟨21533,1,3891⟩]
def c39 : List Block := [⟨264,2,204⟩,⟨21557,1,3855⟩]
def c43 : List Block := [⟨264,2,204⟩,⟨54325,1,44815⟩]
def c45 : List Block := [⟨642,1,29123⟩,⟨20501,1,3135⟩]
def c46 : List Block := [⟨648,1,4556⟩,⟨20501,1,3135⟩]
def c48 : List Block := [⟨906,1,28943⟩,⟨20501,1,3135⟩]
def c49 : List Block := [⟨936,1,4412⟩,⟨20501,1,3135⟩]
def c50 : List Block := [⟨968,1,53516⟩,⟨20501,1,3135⟩]
def c51 : List Block := [⟨1026,2,25347⟩,⟨20765,1,3315⟩]
def c53 : List Block := [⟨1032,2,780⟩,⟨20789,1,3279⟩]
def c56 : List Block := [⟨1032,2,780⟩,⟨53557,1,44239⟩]
def c59 : List Block := [⟨1730,1,45763⟩,⟨20501,1,3135⟩]
def c60 : List Block := [⟨1994,1,45583⟩,⟨20501,1,3135⟩]
def c62 : List Block := [⟨8586,1,26767⟩,⟨17429,1,831⟩]
def c63 : List Block := [⟨8616,1,2236⟩,⟨17429,1,831⟩]
def c64 : List Block := [⟨8648,1,51340⟩,⟨17429,1,831⟩]
def c65 : List Block := [⟨12746,1,42127⟩,⟨17429,1,831⟩]
def c66 : List Block := [⟨16661,1,255⟩,⟨43016,1,48652⟩]
def c67 : List Block := [⟨16661,1,255⟩,⟨44042,1,56591⟩]
def c68 : List Block := [⟨16661,1,255⟩,⟨44098,1,7427⟩]
def c69 : List Block := [⟨16661,1,255⟩,⟨44104,1,32012⟩]
def c70 : List Block := [⟨16661,1,255⟩,⟨47144,1,45628⟩]
def c71 : List Block := [⟨16661,1,255⟩,⟨48170,1,53567⟩]
def c72 : List Block := [⟨16661,1,255⟩,⟨48202,1,4367⟩]
def c73 : List Block := [⟨16661,1,255⟩,⟨48232,1,28988⟩]
def c74 : List Block := [⟨17429,1,831⟩,⟨41090,1,51267⟩]
def c76 : List Block := [⟨17429,1,831⟩,⟨41384,1,43196⟩]
def c77 : List Block := [⟨17429,1,831⟩,⟨45482,1,50367⟩]
def c78 : List Block := [⟨17429,1,831⟩,⟨45514,1,1167⟩]
def c79 : List Block := [⟨17429,1,831⟩,⟨45544,1,25788⟩]
def c81 : List Block := [⟨17693,1,1011⟩,⟨36896,2,44080⟩]
def covers := [c36,c37,c39,c43,c45,c46,c48,c49,c50,c51,c53,c56,c59,c60,c62,c63,c64,c65,c66,c67,c68,c69,c70,c71,c72,c73,c74,c76,c77,c78,c79,c81]
private def nodes : Array Node := #[.dual ⟨#[0,0,0,0,1,0,-1,-1],512⟩,.palette #[4,1,4,4,4,5,6,6,1,6,12,6,12,6,14,6],.dual ⟨#[0,-1,0,1,0,0,0,0],0⟩,.dual ⟨#[-1,0,0,1,0,0,0,0],0⟩,.palette #[5,6,5,3,5,5,6,6,8,6,12,6,12,6,14,6],.dual ⟨#[0,0,-1,1,0,0,0,0],0⟩,.palette #[5,6,5,3,5,5,6,6,8,6,15,6,15,6,14,15],.dual ⟨#[0,0,-1,0,0,1,0,0],0⟩,.pivot 10 [(⟨4,10,true⟩,7),(⟨5,10,false⟩,7)],.pivot 1 [(⟨1,3,false⟩,8)],.palette #[12,6,12,5,12,5,6,9,9,9,6,6,12,6,14,6],.dual ⟨#[0,0,0,0,1,0,-1,-1],256⟩,.pivot 8 [(⟨8,9,true⟩,0),(⟨8,13,true⟩,0),(⟨8,14,false⟩,11)],.pivot 12 [(⟨12,15,false⟩,12),(⟨12,15,true⟩,12)],.palette #[5,6,5,3,5,5,6,6,12,6,10,6,12,6,14,6],.palette #[5,6,5,3,5,5,6,6,15,6,10,6,15,6,14,15],.dual ⟨#[-1,1,-1,0,1,0,0,0],0⟩,.pivot 8 [(⟨4,8,true⟩,16),(⟨5,8,false⟩,16)],.pivot 1 [(⟨1,3,false⟩,17)],.palette #[10,6,10,5,10,5,6,13,13,6,10,6,6,13,14,6],.pivot 6 [(⟨4,6,true⟩,5),(⟨5,6,false⟩,5)],.pivot 1 [(⟨1,3,false⟩,20)],.palette #[8,6,8,5,8,5,6,6,8,6,6,15,15,15,14,15],.palette #[4,15,4,15,4,15,6,6,8,6,15,15,15,15,14,15],.palette #[8,9,8,5,8,5,6,9,8,9,6,6,6,6,14,6],.palette #[10,6,10,5,10,5,6,15,15,6,10,6,6,15,14,15],.dual ⟨#[0,0,0,0,0,0,0,0],256⟩,.palette #[10,11,10,5,10,5,6,6,6,11,10,11,6,6,14,6],.palette #[4,6,4,4,4,5,6,6,10,6,10,6,15,6,14,15]]
private def groups : List PartitionJobs := [(c36,[((.cut 0),0)]),(c37,[((.cut 1),1),(.anchor,2),(.half,3)]),(c39,[((.cut 1),4),(.anchor,5),(.half,2)]),(c43,[((.cut 1),6),(.anchor,5),(.half,2)]),(c45,[((.cut 0),3)]),(c46,[((.cut 0),2)]),(c48,[((.cut 0),9)]),(c49,[((.cut 0),10)]),(c50,[((.cut 0),2)]),(c51,[((.cut 0),13)]),(c53,[((.cut 1),14),(.anchor,5),(.half,2)]),(c56,[((.cut 1),15),(.anchor,5),(.half,2)]),(c59,[((.cut 0),3)]),(c60,[((.cut 0),9)]),(c62,[((.cut 0),18)]),(c63,[((.cut 0),19)]),(c64,[((.cut 0),2)]),(c65,[((.cut 0),18)]),(c66,[((.cut 0),2)]),(c67,[((.cut 0),21)]),(c68,[((.cut 0),3)]),(c69,[((.cut 0),2)]),(c70,[((.cut 0),22)]),(c71,[((.cut 0),23)]),(c72,[((.cut 0),21)]),(c73,[((.cut 0),24)]),(c74,[((.cut 0),3)]),(c76,[((.cut 0),25)]),(c77,[((.cut 0),26)]),(c78,[((.cut 0),18)]),(c79,[((.cut 0),27)]),(c81,[((.cut 1),28),(.anchor,2),(.half,5)])]
private theorem checked : groups.all (partitionTest record.model nodes 4)=true := by decide +kernel
theorem rejects : Rejects record.model covers := rejects_partitionTests checked
def t36 : RejectedPartition record.model := ⟨c36,rejects _ (by decide +kernel)⟩
def t37 : RejectedPartition record.model := ⟨c37,rejects _ (by decide +kernel)⟩
def t39 : RejectedPartition record.model := ⟨c39,rejects _ (by decide +kernel)⟩
def t43 : RejectedPartition record.model := ⟨c43,rejects _ (by decide +kernel)⟩
def t45 : RejectedPartition record.model := ⟨c45,rejects _ (by decide +kernel)⟩
def t46 : RejectedPartition record.model := ⟨c46,rejects _ (by decide +kernel)⟩
def t48 : RejectedPartition record.model := ⟨c48,rejects _ (by decide +kernel)⟩
def t49 : RejectedPartition record.model := ⟨c49,rejects _ (by decide +kernel)⟩
def t50 : RejectedPartition record.model := ⟨c50,rejects _ (by decide +kernel)⟩
def t51 : RejectedPartition record.model := ⟨c51,rejects _ (by decide +kernel)⟩
def t53 : RejectedPartition record.model := ⟨c53,rejects _ (by decide +kernel)⟩
def t56 : RejectedPartition record.model := ⟨c56,rejects _ (by decide +kernel)⟩
def t59 : RejectedPartition record.model := ⟨c59,rejects _ (by decide +kernel)⟩
def t60 : RejectedPartition record.model := ⟨c60,rejects _ (by decide +kernel)⟩
def t62 : RejectedPartition record.model := ⟨c62,rejects _ (by decide +kernel)⟩
def t63 : RejectedPartition record.model := ⟨c63,rejects _ (by decide +kernel)⟩
def t64 : RejectedPartition record.model := ⟨c64,rejects _ (by decide +kernel)⟩
def t65 : RejectedPartition record.model := ⟨c65,rejects _ (by decide +kernel)⟩
def t66 : RejectedPartition record.model := ⟨c66,rejects _ (by decide +kernel)⟩
def t67 : RejectedPartition record.model := ⟨c67,rejects _ (by decide +kernel)⟩
def t68 : RejectedPartition record.model := ⟨c68,rejects _ (by decide +kernel)⟩
def t69 : RejectedPartition record.model := ⟨c69,rejects _ (by decide +kernel)⟩
def t70 : RejectedPartition record.model := ⟨c70,rejects _ (by decide +kernel)⟩
def t71 : RejectedPartition record.model := ⟨c71,rejects _ (by decide +kernel)⟩
def t72 : RejectedPartition record.model := ⟨c72,rejects _ (by decide +kernel)⟩
def t73 : RejectedPartition record.model := ⟨c73,rejects _ (by decide +kernel)⟩
def t74 : RejectedPartition record.model := ⟨c74,rejects _ (by decide +kernel)⟩
def t76 : RejectedPartition record.model := ⟨c76,rejects _ (by decide +kernel)⟩
def t77 : RejectedPartition record.model := ⟨c77,rejects _ (by decide +kernel)⟩
def t78 : RejectedPartition record.model := ⟨c78,rejects _ (by decide +kernel)⟩
def t79 : RejectedPartition record.model := ⟨c79,rejects _ (by decide +kernel)⟩
def t81 : RejectedPartition record.model := ⟨c81,rejects _ (by decide +kernel)⟩
end PolygonDissection.ExteriorPortWords.Search.HeavyS1P14L2.ZEGT36To81
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS1P14L2.ZEGT36To81.rejects
