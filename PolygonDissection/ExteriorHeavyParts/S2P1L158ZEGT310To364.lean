import PolygonDissection.ExteriorHeavyParts.S2P1L158Data
import PolygonDissection.ExteriorAllBans
import PolygonDissection.ExteriorOddBan
import PolygonDissection.ExteriorPartitionRows
import PolygonDissection.ExteriorGroupedJobs
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS2P1L158.ZEGT310To364
open OddDual
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def c310 : List Block := [⟨642,1,2499⟩,⟨256085,1,99903⟩]
def c312 : List Block := [⟨704,1,27072⟩,⟨256023,1,124476⟩]
def c313 : List Block := [⟨906,1,100623⟩,⟨18453,1,1599⟩]
def c316 : List Block := [⟨906,1,100623⟩,⟨256085,1,99903⟩]
def c317 : List Block := [⟨962,1,125187⟩,⟨18453,1,1599⟩]
def c318 : List Block := [⟨962,1,125187⟩,⟨256029,1,124467⟩]
def c330 : List Block := [⟨5122,1,3843⟩,⟨57685,1,184575⟩]
def c331 : List Block := [⟨5122,1,3843⟩,⟨123165,1,188659⟩]
def c332 : List Block := [⟨5122,1,3843⟩,⟨123221,1,164095⟩]
def c333 : List Block := [⟨5122,1,3843⟩,⟨188757,1,20735⟩]
def c334 : List Block := [⟨5122,1,3843⟩,⟨246037,1,221439⟩]
def c335 : List Block := [⟨5122,1,3843⟩,⟨254237,1,24819⟩]
def c336 : List Block := [⟨5122,1,3843⟩,⟨254293,1,255⟩]
def c337 : List Block := [⟨5184,1,28416⟩,⟨123159,1,188668⟩]
def c338 : List Block := [⟨5184,1,28416⟩,⟨246037,1,221439⟩]
def c339 : List Block := [⟨5184,1,28416⟩,⟨254231,1,24828⟩]
def c340 : List Block := [⟨7178,1,2319⟩,⟨57685,1,184575⟩]
def c341 : List Block := [⟨7178,1,2319⟩,⟨123189,1,188623⟩]
def c342 : List Block := [⟨7178,1,2319⟩,⟨123221,1,164095⟩]
def c343 : List Block := [⟨7178,1,2319⟩,⟨188757,1,20735⟩]
def c344 : List Block := [⟨7178,1,2319⟩,⟨246037,1,221439⟩]
def c345 : List Block := [⟨7178,1,2319⟩,⟨254261,1,24783⟩]
def c346 : List Block := [⟨7178,1,2319⟩,⟨254293,1,255⟩]
def c347 : List Block := [⟨7234,1,26883⟩,⟨123165,1,188659⟩]
def c348 : List Block := [⟨7234,1,26883⟩,⟨246037,1,221439⟩]
def c349 : List Block := [⟨7234,1,26883⟩,⟨254237,1,24819⟩]
def c358 : List Block := [⟨8842,1,199119⟩,⟨18453,1,1599⟩]
def c359 : List Block := [⟨8898,1,223683⟩,⟨18453,1,1599⟩]
def c361 : List Block := [⟨13322,1,200463⟩,⟨246037,1,221439⟩]
def c362 : List Block := [⟨13378,1,225027⟩,⟨246037,1,221439⟩]
def c363 : List Block := [⟨15402,1,198975⟩,⟨246037,1,221439⟩]
def c364 : List Block := [⟨15434,1,223503⟩,⟨246037,1,221439⟩]
def covers := [c310,c312,c313,c316,c317,c318,c330,c331,c332,c333,c334,c335,c336,c337,c338,c339,c340,c341,c342,c343,c344,c345,c346,c347,c348,c349,c358,c359,c361,c362,c363,c364]
private def nodes : Array Node := #[.dual ⟨#[-1,0,0,1,-1,0,1,0,0],0⟩,.dual ⟨#[0,0,0,0,0,0,0,0,0],8192⟩,.palette #[11,3,11,3,11,13,13,9,9,9,13,11,13,13,14,13,13,13],.dual ⟨#[0,0,-1,0,-1,1,1,0,0],0⟩,.pivot 9 [(⟨4,9,true⟩,3),(⟨5,9,false⟩,3)],.dual ⟨#[0,0,0,0,0,0,0,0,0],1⟩,.palette #[13,3,13,3,13,17,13,17,13,17,12,12,12,13,14,13,17,17],.palette #[13,3,13,3,13,13,17,17,13,17,12,12,12,13,14,13,13,17],.palette #[8,3,8,3,8,17,8,17,8,17,12,12,12,8,14,8,8,17],.palette #[13,3,13,3,13,16,13,16,13,16,12,12,12,13,14,13,16,13],.palette #[17,3,17,3,17,13,13,13,17,13,12,12,12,13,14,17,17,17],.palette #[13,3,13,3,13,13,6,6,13,6,12,12,12,13,14,13,13,13],.palette #[13,3,13,3,13,9,13,9,13,9,12,12,12,13,14,13,13,13],.palette #[13,6,13,13,13,17,6,17,13,17,12,12,12,13,14,13,13,17],.palette #[17,6,17,13,17,13,6,13,17,13,12,12,12,13,14,17,17,17],.palette #[13,6,13,13,13,9,6,9,13,9,12,12,12,13,14,13,13,13],.palette #[11,3,11,3,11,17,17,13,17,13,17,11,17,13,14,17,17,17],.palette #[17,13,17,13,17,6,6,6,17,6,12,6,12,13,14,17,17,17],.palette #[17,13,17,11,17,11,13,11,17,11,12,11,12,13,14,17,17,17],.palette #[17,13,17,13,17,13,6,6,17,6,12,12,12,13,14,17,17,17],.palette #[17,13,17,13,17,9,13,9,17,9,12,12,12,13,14,17,17,17]]
private def groups : List PartitionJobs := [(c310,[((.cut 0),0)]),(c312,[((.cut 0),1)]),(c313,[((.cut 0),2)]),(c316,[((.cut 0),4)]),(c317,[((.cut 0),5)]),(c318,[((.cut 0),4)]),(c330,[((.cut 0),5)]),(c331,[((.cut 0),5)]),(c332,[((.cut 0),5)]),(c333,[((.cut 0),5)]),(c334,[((.cut 0),5)]),(c335,[((.cut 0),5)]),(c336,[((.cut 0),5)]),(c337,[((.cut 0),1)]),(c338,[((.cut 0),1)]),(c339,[((.cut 0),1)]),(c340,[((.cut 0),6)]),(c341,[((.cut 0),7)]),(c342,[((.cut 0),8)]),(c343,[((.cut 0),9)]),(c344,[((.cut 0),10)]),(c345,[((.cut 0),11)]),(c346,[((.cut 0),12)]),(c347,[((.cut 0),13)]),(c348,[((.cut 0),14)]),(c349,[((.cut 0),15)]),(c358,[((.cut 0),16)]),(c359,[((.cut 0),5)]),(c361,[((.cut 0),17)]),(c362,[((.cut 0),18)]),(c363,[((.cut 0),19)]),(c364,[((.cut 0),20)])]
private theorem checked : groups.all (partitionTest record.model nodes 4)=true := by decide +kernel
theorem rejects : Rejects record.model covers := rejects_partitionTests checked
def t310 : RejectedPartition record.model := ⟨c310,rejects _ (by decide +kernel)⟩
def t312 : RejectedPartition record.model := ⟨c312,rejects _ (by decide +kernel)⟩
def t313 : RejectedPartition record.model := ⟨c313,rejects _ (by decide +kernel)⟩
def t316 : RejectedPartition record.model := ⟨c316,rejects _ (by decide +kernel)⟩
def t317 : RejectedPartition record.model := ⟨c317,rejects _ (by decide +kernel)⟩
def t318 : RejectedPartition record.model := ⟨c318,rejects _ (by decide +kernel)⟩
def t330 : RejectedPartition record.model := ⟨c330,rejects _ (by decide +kernel)⟩
def t331 : RejectedPartition record.model := ⟨c331,rejects _ (by decide +kernel)⟩
def t332 : RejectedPartition record.model := ⟨c332,rejects _ (by decide +kernel)⟩
def t333 : RejectedPartition record.model := ⟨c333,rejects _ (by decide +kernel)⟩
def t334 : RejectedPartition record.model := ⟨c334,rejects _ (by decide +kernel)⟩
def t335 : RejectedPartition record.model := ⟨c335,rejects _ (by decide +kernel)⟩
def t336 : RejectedPartition record.model := ⟨c336,rejects _ (by decide +kernel)⟩
def t337 : RejectedPartition record.model := ⟨c337,rejects _ (by decide +kernel)⟩
def t338 : RejectedPartition record.model := ⟨c338,rejects _ (by decide +kernel)⟩
def t339 : RejectedPartition record.model := ⟨c339,rejects _ (by decide +kernel)⟩
def t340 : RejectedPartition record.model := ⟨c340,rejects _ (by decide +kernel)⟩
def t341 : RejectedPartition record.model := ⟨c341,rejects _ (by decide +kernel)⟩
def t342 : RejectedPartition record.model := ⟨c342,rejects _ (by decide +kernel)⟩
def t343 : RejectedPartition record.model := ⟨c343,rejects _ (by decide +kernel)⟩
def t344 : RejectedPartition record.model := ⟨c344,rejects _ (by decide +kernel)⟩
def t345 : RejectedPartition record.model := ⟨c345,rejects _ (by decide +kernel)⟩
def t346 : RejectedPartition record.model := ⟨c346,rejects _ (by decide +kernel)⟩
def t347 : RejectedPartition record.model := ⟨c347,rejects _ (by decide +kernel)⟩
def t348 : RejectedPartition record.model := ⟨c348,rejects _ (by decide +kernel)⟩
def t349 : RejectedPartition record.model := ⟨c349,rejects _ (by decide +kernel)⟩
def t358 : RejectedPartition record.model := ⟨c358,rejects _ (by decide +kernel)⟩
def t359 : RejectedPartition record.model := ⟨c359,rejects _ (by decide +kernel)⟩
def t361 : RejectedPartition record.model := ⟨c361,rejects _ (by decide +kernel)⟩
def t362 : RejectedPartition record.model := ⟨c362,rejects _ (by decide +kernel)⟩
def t363 : RejectedPartition record.model := ⟨c363,rejects _ (by decide +kernel)⟩
def t364 : RejectedPartition record.model := ⟨c364,rejects _ (by decide +kernel)⟩
end PolygonDissection.ExteriorPortWords.Search.HeavyS2P1L158.ZEGT310To364
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS2P1L158.ZEGT310To364.rejects
