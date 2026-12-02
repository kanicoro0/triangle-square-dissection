import PolygonDissection.ExteriorHeavyParts.S1P22L12Data
import PolygonDissection.ExteriorAllBans
import PolygonDissection.ExteriorOddBan
import PolygonDissection.ExteriorPartitionRows
import PolygonDissection.ExteriorGroupedJobs
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS1P22L12.YZEGT32To63
open OddDual
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def c32 : List Block := [⟨656,1,5016⟩,⟨26729,1,52253⟩,⟨33026,2,24963⟩]
def c33 : List Block := [⟨656,1,5016⟩,⟨26729,1,52253⟩,⟨33028,2,24966⟩]
def c34 : List Block := [⟨656,1,5016⟩,⟨33026,2,24963⟩,⟨84009,1,44157⟩]
def c35 : List Block := [⟨656,1,5016⟩,⟨33028,2,24966⟩,⟨84009,1,44157⟩]
def c36 : List Block := [⟨656,1,5016⟩,⟨41222,2,41349⟩,⟨84009,1,44157⟩]
def c37 : List Block := [⟨1154,1,5763⟩,⟨8208,2,49176⟩,⟨16681,1,509⟩]
def c38 : List Block := [⟨1154,1,5763⟩,⟨8208,2,49176⟩,⟨117037,1,52731⟩]
def c39 : List Block := [⟨1154,1,5763⟩,⟨8256,2,49248⟩,⟨117037,1,52731⟩]
def c40 : List Block := [⟨1154,1,5763⟩,⟨33028,2,24966⟩,⟨84009,1,44157⟩]
def c41 : List Block := [⟨1168,1,5784⟩,⟨8194,2,49155⟩,⟨117037,1,52731⟩]
def c42 : List Block := [⟨1168,1,5784⟩,⟨24617,1,49277⟩,⟨35138,2,28131⟩]
def c43 : List Block := [⟨1168,1,5784⟩,⟨24617,1,49277⟩,⟨35140,2,28134⟩]
def c44 : List Block := [⟨1168,1,5784⟩,⟨24617,1,49277⟩,⟨100614,2,52613⟩]
def c45 : List Block := [⟨1812,1,1182⟩,⟨8256,2,49248⟩,⟨18473,1,3197⟩]
def c46 : List Block := [⟨2384,2,3576⟩,⟨24617,1,49277⟩,⟨33410,1,29571⟩]
def c47 : List Block := [⟨2384,2,3576⟩,⟨24617,1,49277⟩,⟨33922,1,30339⟩]
def c48 : List Block := [⟨2768,1,8184⟩,⟨8194,2,49155⟩,⟨49449,1,25085⟩]
def c49 : List Block := [⟨2768,1,8184⟩,⟨24617,1,49277⟩,⟨33026,2,24963⟩]
def c50 : List Block := [⟨8194,2,49155⟩,⟨33412,1,29574⟩,⟨82217,1,41469⟩]
def c51 : List Block := [⟨8194,2,49155⟩,⟨33412,1,29574⟩,⟨84281,1,44517⟩]
def c52 : List Block := [⟨8194,2,49155⟩,⟨33412,1,29574⟩,⟨84329,1,44445⟩]
def c53 : List Block := [⟨8194,2,49155⟩,⟨33924,1,30342⟩,⟨84281,1,44517⟩]
def c54 : List Block := [⟨8194,2,49155⟩,⟨33924,1,30342⟩,⟨84329,1,44445⟩]
def c55 : List Block := [⟨8194,2,49155⟩,⟨35476,1,32670⟩,⟨82217,1,41469⟩]
def c56 : List Block := [⟨8194,2,49155⟩,⟨35524,1,32742⟩,⟨82217,1,41469⟩]
def c57 : List Block := [⟨8208,2,49176⟩,⟨16681,1,509⟩,⟨99842,1,50435⟩]
def c58 : List Block := [⟨8208,2,49176⟩,⟨16681,1,509⟩,⟨100998,1,57221⟩]
def c59 : List Block := [⟨8208,2,49176⟩,⟨16681,1,509⟩,⟨101570,1,56035⟩]
def c60 : List Block := [⟨8208,2,49176⟩,⟨16681,1,509⟩,⟨105478,1,53765⟩]
def c61 : List Block := [⟨8466,2,49563⟩,⟨33984,1,30432⟩,⟨84009,1,44157⟩]
def c62 : List Block := [⟨8468,2,49566⟩,⟨33984,1,30432⟩,⟨84009,1,44157⟩]
def c63 : List Block := [⟨8528,2,49656⟩,⟨18473,1,3197⟩,⟨33922,1,30339⟩]
def covers := [c32,c33,c34,c35,c36,c37,c38,c39,c40,c41,c42,c43,c44,c45,c46,c47,c48,c49,c50,c51,c52,c53,c54,c55,c56,c57,c58,c59,c60,c61,c62,c63]
private def nodes : Array Node := #[.dual ⟨#[0,-1,0,1,0,0,0,0],0⟩,.dual ⟨#[0,0,0,0,0,0,0,-1],2048⟩,.dual ⟨#[0,0,0,0,0,1,-1,0],2048⟩,.pivot 9 [(⟨1,9,true⟩,2)],.dual ⟨#[0,0,0,0,0,0,0,0],1⟩,.dual ⟨#[0,0,0,0,0,0,0,0],512⟩,.dual ⟨#[1,-1,0,0,-1,0,1,-1],2⟩,.dual ⟨#[1,0,-1,0,-1,0,1,-1],2⟩,.dual ⟨#[1,0,0,-1,0,-1,0,-1],0⟩,.dual ⟨#[1,0,-1,-1,0,1,0,-1],1⟩,.pivot 5 [(⟨5,6,true⟩,8),(⟨5,11,false⟩,9),(⟨5,15,false⟩,9)],.dual ⟨#[1,-1,1,-1,-1,-1,1,-1],0⟩,.dual ⟨#[1,1,-1,-1,-1,-1,1,-1],0⟩,.pivot 3 [(⟨3,5,false⟩,11),(⟨3,11,false⟩,12),(⟨3,15,false⟩,11)],.dual ⟨#[1,-1,0,-1,0,1,0,-1],1⟩,.pivot 3 [(⟨3,5,false⟩,12),(⟨3,6,true⟩,12),(⟨3,15,false⟩,14)],.pivot 3 [(⟨3,5,false⟩,11),(⟨3,6,true⟩,11),(⟨3,11,false⟩,14)],.pivot 4 [(⟨3,4,true⟩,10),(⟨4,6,false⟩,13),(⟨4,11,true⟩,15),(⟨4,15,true⟩,16)],.dual ⟨#[0,-1,-1,1,-1,1,1,0],0⟩,.dual ⟨#[0,0,0,1,-1,0,0,0],2⟩,.palette #[13,15,16,13,6,13,6,15,8,15,16,11,16,13,14,15,16],.palette #[13,15,16,13,4,13,6,15,11,16,15,11,16,13,14,15,16],.dual ⟨#[1,-1,1,-1,-1,1,-1,1],0⟩,.palette #[0,1,2,0,3,0,3,4,5,6,4,5,6,0,7,1,2],.pivot 1 [(⟨1,9,true⟩,22),(⟨1,12,true⟩,22),(⟨1,13,false⟩,23)],.pivot 4 [(⟨3,4,true⟩,21),(⟨4,6,false⟩,24)],.dual ⟨#[0,0,0,0,-1,1,-1,0],0⟩,.pivot 10 [(⟨9,10,true⟩,26),(⟨10,12,false⟩,26)],.palette #[13,15,16,13,6,13,6,11,8,11,12,11,12,13,14,15,16],.dual ⟨#[-1,0,0,1,0,0,0,-1],0⟩,.pivot 7 [(⟨2,7,false⟩,29),(⟨7,13,false⟩,29)],.pivot 4 [(⟨3,4,true⟩,30),(⟨4,6,false⟩,30)],.palette #[16,13,15,16,16,16,6,10,11,12,10,11,12,13,14,15,16],.dual ⟨#[-1,0,-1,1,-1,1,1,-1],0⟩,.palette #[0,1,2,0,0,0,3,4,0,3,4,0,3,1,5,2,0],.pivot 2 [(⟨2,7,false⟩,33),(⟨2,10,false⟩,33),(⟨2,13,false⟩,34)],.palette #[16,13,15,16,4,16,16,10,11,12,10,11,12,13,14,15,16],.dual ⟨#[0,0,0,0,0,0,0,0],32⟩,.dual ⟨#[-1,-1,0,1,-1,1,1,-1],0⟩,.palette #[0,1,2,0,3,0,0,4,0,3,4,0,3,1,5,2,0],.pivot 2 [(⟨2,7,false⟩,38),(⟨2,10,false⟩,38),(⟨2,13,false⟩,39)],.dual ⟨#[0,0,0,0,0,1,-1,0],2⟩,.pivot 7 [(⟨0,7,true⟩,27),(⟨2,7,false⟩,27)],.dual ⟨#[0,0,0,0,0,0,0,-1],1024⟩,.dual ⟨#[1,0,-1,1,-1,1,-1,-1],1⟩,.dual ⟨#[0,0,-1,1,0,0,0,0],0⟩,.pivot 7 [(⟨5,7,true⟩,45),(⟨6,7,false⟩,45)],.dual ⟨#[0,0,0,0,0,-1,0,0],0⟩,.pivot 5 [(⟨5,10,true⟩,11),(⟨5,13,true⟩,11)],.palette #[0,1,2,3,2,3,4,4,2,1,4,0,1,2,5,4,3],.pivot 5 [(⟨5,10,true⟩,11),(⟨5,13,true⟩,49)],.palette #[11,15,16,11,4,11,6,15,13,16,15,11,16,13,14,15,16],.dual ⟨#[1,0,0,1,-1,-1,-1,1],0⟩,.pivot 1 [(⟨1,9,true⟩,11),(⟨1,12,true⟩,52),(⟨1,13,false⟩,11)],.pivot 4 [(⟨3,4,true⟩,51),(⟨4,6,false⟩,53)]]
private def groups : List PartitionJobs := [(c32,[((.cut 0),0)]),(c33,[((.cut 0),0)]),(c34,[((.cut 0),0)]),(c35,[((.cut 0),0)]),(c36,[((.cut 0),0)]),(c37,[((.cut 5),1),(.anchor,3),(.half,0)]),(c38,[((.cut 5),4),(.anchor,5),(.half,6)]),(c39,[((.cut 5),4),(.anchor,5),(.half,7)]),(c40,[((.cut 0),17)]),(c41,[((.cut 5),0),(.anchor,5),(.half,18)]),(c42,[((.cut 0),0)]),(c43,[((.cut 0),0)]),(c44,[((.cut 0),0)]),(c45,[((.cut 0),19)]),(c46,[((.cut 0),20)]),(c47,[((.cut 0),25)]),(c48,[((.cut 0),27)]),(c49,[((.cut 0),28)]),(c50,[((.cut 0),31)]),(c51,[((.cut 0),30)]),(c52,[((.cut 0),30)]),(c53,[((.cut 5),32),(.anchor,0),(.half,35)]),(c54,[((.cut 5),36),(.anchor,37),(.half,40)]),(c55,[((.cut 0),27)]),(c56,[((.cut 0),27)]),(c57,[((.cut 0),41)]),(c58,[((.cut 0),42)]),(c59,[((.cut 5),43),(.anchor,44),(.half,0)]),(c60,[((.cut 0),46)]),(c61,[((.cut 5),47),(.anchor,5),(.half,48)]),(c62,[((.cut 5),47),(.anchor,5),(.half,50)]),(c63,[((.cut 0),54)])]
private theorem checked : groups.all (partitionTest record.model nodes 4)=true := by decide +kernel
theorem rejects : Rejects record.model covers := rejects_partitionTests checked
def t32 : RejectedPartition record.model := ⟨c32,rejects _ (by decide +kernel)⟩
def t33 : RejectedPartition record.model := ⟨c33,rejects _ (by decide +kernel)⟩
def t34 : RejectedPartition record.model := ⟨c34,rejects _ (by decide +kernel)⟩
def t35 : RejectedPartition record.model := ⟨c35,rejects _ (by decide +kernel)⟩
def t36 : RejectedPartition record.model := ⟨c36,rejects _ (by decide +kernel)⟩
def t37 : RejectedPartition record.model := ⟨c37,rejects _ (by decide +kernel)⟩
def t38 : RejectedPartition record.model := ⟨c38,rejects _ (by decide +kernel)⟩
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
def t57 : RejectedPartition record.model := ⟨c57,rejects _ (by decide +kernel)⟩
def t58 : RejectedPartition record.model := ⟨c58,rejects _ (by decide +kernel)⟩
def t59 : RejectedPartition record.model := ⟨c59,rejects _ (by decide +kernel)⟩
def t60 : RejectedPartition record.model := ⟨c60,rejects _ (by decide +kernel)⟩
def t61 : RejectedPartition record.model := ⟨c61,rejects _ (by decide +kernel)⟩
def t62 : RejectedPartition record.model := ⟨c62,rejects _ (by decide +kernel)⟩
def t63 : RejectedPartition record.model := ⟨c63,rejects _ (by decide +kernel)⟩
end PolygonDissection.ExteriorPortWords.Search.HeavyS1P22L12.YZEGT32To63
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS1P22L12.YZEGT32To63.rejects
