import PolygonDissection.ExteriorHeavyParts.S2P1L38Data
import PolygonDissection.ExteriorAllBans
import PolygonDissection.ExteriorOddBan
import PolygonDissection.ExteriorPartitionRows
import PolygonDissection.ExteriorGroupedJobs
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS2P1L38.ZEGT371To414
open OddDual
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def c371 : List Block := [⟨33416,1,22988⟩,⟨74050,2,184515⟩,⟨149525,1,165439⟩]
def c372 : List Block := [⟨40968,2,217100⟩,⟨66178,1,113091⟩,⟨149845,1,190207⟩]
def c373 : List Block := [⟨40968,2,217100⟩,⟨66690,1,113475⟩,⟨149845,1,190207⟩]
def c374 : List Block := [⟨49429,1,20735⟩,⟨65536,2,98304⟩,⟨140810,1,111247⟩]
def c375 : List Block := [⟨49429,1,20735⟩,⟨65536,2,98304⟩,⟨140872,1,123532⟩]
def c376 : List Block := [⟨49429,1,20735⟩,⟨65536,2,98304⟩,⟨142506,1,114047⟩]
def c377 : List Block := [⟨49429,1,20735⟩,⟨65536,2,98304⟩,⟨142568,1,126332⟩]
def c378 : List Block := [⟨49429,1,20735⟩,⟨65536,2,98304⟩,⟨144450,1,122627⟩]
def c379 : List Block := [⟨49429,1,20735⟩,⟨65536,2,98304⟩,⟨146506,1,121103⟩]
def c380 : List Block := [⟨49429,1,20735⟩,⟨66184,1,100812⟩,⟨141378,2,120323⟩]
def c381 : List Block := [⟨49429,1,20735⟩,⟨66690,1,113475⟩,⟨133128,2,165388⟩]
def c382 : List Block := [⟨49429,1,20735⟩,⟨67592,2,99852⟩,⟨139970,1,121283⟩]
def c383 : List Block := [⟨49429,1,20735⟩,⟨67592,2,99852⟩,⟨144450,1,122627⟩]
def c384 : List Block := [⟨51485,1,22259⟩,⟨65536,2,98304⟩,⟨139970,1,121283⟩]
def c385 : List Block := [⟨51485,1,22259⟩,⟨65536,2,98304⟩,⟨140482,1,121667⟩]
def c386 : List Block := [⟨57365,1,217151⟩,⟨65794,2,110787⟩,⟨136256,1,192256⟩]
def c387 : List Block := [⟨57365,1,217151⟩,⟨65794,2,110787⟩,⟨138312,1,190732⟩]
def c388 : List Block := [⟨57365,1,217151⟩,⟨65856,2,123072⟩,⟨131714,1,178627⟩]
def c389 : List Block := [⟨57365,1,217151⟩,⟨65856,2,123072⟩,⟨133770,1,180175⟩]
def c390 : List Block := [⟨57365,1,217151⟩,⟨66178,1,113091⟩,⟨133448,2,190156⟩]
def c391 : List Block := [⟨57365,1,217151⟩,⟨66690,1,113475⟩,⟨133448,2,190156⟩]
def c392 : List Block := [⟨57629,1,217331⟩,⟨66178,1,113091⟩,⟨133184,2,189952⟩]
def c393 : List Block := [⟨57629,1,217331⟩,⟨66720,1,101232⟩,⟨133122,2,177667⟩]
def c394 : List Block := [⟨57629,1,217331⟩,⟨67648,2,124416⟩,⟨136194,1,179971⟩]
def c396 : List Block := [⟨258,2,12483⟩,⟨26653,1,198195⟩]
def c400 : List Block := [⟨264,2,204⟩,⟨26677,1,198159⟩]
def c404 : List Block := [⟨264,2,204⟩,⟨59445,1,218639⟩]
def c410 : List Block := [⟨642,1,14787⟩,⟨18453,1,1599⟩]
def c411 : List Block := [⟨642,1,14787⟩,⟨125013,1,177727⟩]
def c412 : List Block := [⟨642,1,14787⟩,⟨256085,1,13887⟩]
def c413 : List Block := [⟨648,1,2508⟩,⟨18453,1,1599⟩]
def c414 : List Block := [⟨648,1,2508⟩,⟨124951,1,190012⟩]
def covers := [c371,c372,c373,c374,c375,c376,c377,c378,c379,c380,c381,c382,c383,c384,c385,c386,c387,c388,c389,c390,c391,c392,c393,c394,c396,c400,c404,c410,c411,c412,c413,c414]
private def nodes : Array Node := #[.dual ⟨#[0,-1,0,1,-1,0,1,0,0],0⟩,.dual ⟨#[0,0,-1,0,-1,1,1,0,0],0⟩,.pivot 9 [(⟨4,9,true⟩,1),(⟨5,9,false⟩,1)],.dual ⟨#[-1,0,0,1,0,0,0,0,0],0⟩,.palette #[17,16,17,13,17,5,17,10,11,12,10,11,12,13,14,13,16,17],.palette #[11,16,11,3,11,12,17,16,11,12,16,11,12,13,14,13,16,17],.dual ⟨#[0,0,0,0,0,0,0,0,0],256⟩,.dual ⟨#[1,-1,0,0,-1,0,1,-1,-1],2⟩,.dual ⟨#[1,-1,0,0,-1,0,1,-1,-1],1⟩,.dual ⟨#[-1,-1,-1,1,-1,1,1,-1,-1],0⟩,.pivot 15 [(⟨0,15,true⟩,7),(⟨1,15,false⟩,8),(⟨6,15,false⟩,9),(⟨9,15,false⟩,9),(⟨13,15,true⟩,9)],.dual ⟨#[0,0,0,0,-1,0,0,0,-1],0⟩,.dual ⟨#[0,0,0,0,0,0,0,0,-1],512⟩,.dual ⟨#[0,0,0,0,0,0,0,-1,-1],8192⟩,.dual ⟨#[0,0,-1,1,-1,0,1,0,0],0⟩,.pivot 6 [(⟨4,6,true⟩,14),(⟨5,6,false⟩,14)],.pivot 12 [(⟨2,12,true⟩,15)],.pivot 1 [(⟨1,3,false⟩,16),(⟨1,14,true⟩,15)],.dual ⟨#[-1,0,0,1,-1,0,1,-1,0],0⟩,.dual ⟨#[0,0,0,0,0,0,0,0,0],4096⟩,.dual ⟨#[-1,0,-1,1,-1,1,1,-1,-1],0⟩,.palette #[13,16,13,5,13,5,17,11,8,11,12,11,12,13,14,13,16,17],.palette #[13,16,13,17,13,5,17,9,8,9,12,12,12,13,14,13,16,17],.palette #[0,1,2,1,0,3,4,1,5,1,4,1,4,2,6,2,4,1],.dual ⟨#[0,0,0,0,0,0,0,0,0],2⟩,.pivot 0 [(⟨0,3,true⟩,23),(⟨0,17,true⟩,24)],.dual ⟨#[-1,1,0,1,-1,1,-1,-1,-1],128⟩,.dual ⟨#[-1,1,0,1,-1,1,-1,-1,-1],64⟩,.pivot 6 [(⟨6,7,true⟩,26),(⟨6,13,true⟩,27),(⟨6,15,true⟩,26)],.palette #[4,17,13,17,4,5,16,17,16,17,10,17,12,13,14,13,16,17],.dual ⟨#[-1,1,0,1,-1,1,-1,-1,-1],196619⟩,.pivot 1 [(⟨1,3,false⟩,30)],.pivot 0 [(⟨0,2,false⟩,28),(⟨0,3,true⟩,29),(⟨0,17,true⟩,31)],.palette #[4,17,13,17,4,5,16,17,16,17,12,17,12,13,14,13,16,17],.pivot 0 [(⟨0,2,false⟩,28),(⟨0,3,true⟩,33),(⟨0,17,true⟩,31)],.pivot 9 [(⟨8,9,true⟩,32),(⟨9,11,false⟩,34)],.palette #[0,1,2,1,0,3,4,1,5,1,4,1,4,2,6,2,1,4],.pivot 0 [(⟨0,3,true⟩,36),(⟨0,16,false⟩,24)],.dual ⟨#[0,0,0,-1,-1,0,1,-1,-1],0⟩,.dual ⟨#[0,0,0,0,-1,0,1,0,-1],16384⟩,.dual ⟨#[-1,0,-1,1,-1,1,1,1,-1],0⟩,.palette #[4,1,4,4,4,5,17,17,1,17,17,13,17,13,14,17,17,17],.dual ⟨#[0,0,0,0,-1,-1,1,-1,-1],0⟩,.dual ⟨#[0,0,0,0,0,0,0,0,0],131264⟩,.dual ⟨#[0,0,0,0,0,0,0,0,0],4⟩,.palette #[5,17,5,3,5,5,17,17,8,17,17,13,17,13,14,17,17,17],.dual ⟨#[0,0,0,0,0,0,0,0,0],512⟩,.dual ⟨#[0,0,0,0,0,0,0,0,0],16⟩,.palette #[5,17,5,3,5,5,17,17,8,17,17,13,17,13,14,13,17,17],.palette #[11,17,11,3,11,11,17,17,8,17,17,11,17,13,14,13,17,17]]
private def groups : List PartitionJobs := [(c371,[((.cut 0),0)]),(c372,[((.cut 0),2)]),(c373,[((.cut 1),3),((.cut 13),4),((.cut 3),5),(.anchor,6),(.half,10)]),(c374,[((.cut 0),11)]),(c375,[((.cut 0),11)]),(c376,[((.cut 0),12)]),(c377,[((.cut 0),12)]),(c378,[((.cut 0),13)]),(c379,[((.cut 0),17)]),(c380,[((.cut 0),0)]),(c381,[((.cut 0),3)]),(c382,[((.cut 0),18)]),(c383,[((.cut 0),19)]),(c384,[((.cut 0),18)]),(c385,[((.cut 1),3),((.cut 13),13),((.cut 3),13),(.anchor,0),(.half,20)]),(c386,[((.cut 0),21)]),(c387,[((.cut 0),22)]),(c388,[((.cut 0),25)]),(c389,[((.cut 0),35)]),(c390,[((.cut 0),37)]),(c391,[((.cut 0),37)]),(c392,[((.cut 1),3),((.cut 13),38),((.cut 3),3),(.anchor,0),(.half,14)]),(c393,[((.cut 1),14),((.cut 13),39),((.cut 3),14),(.anchor,0),(.half,40)]),(c394,[((.cut 0),25)]),(c396,[((.cut 1),41),((.cut 13),42),((.cut 3),43),(.anchor,44),(.half,3)]),(c400,[((.cut 1),45),((.cut 13),46),((.cut 3),43),(.anchor,47),(.half,44)]),(c404,[((.cut 1),48),((.cut 13),46),((.cut 3),49),(.anchor,47),(.half,44)]),(c410,[((.cut 0),3)]),(c411,[((.cut 0),3)]),(c412,[((.cut 0),3)]),(c413,[((.cut 0),0)]),(c414,[((.cut 0),0)])]
private theorem checked : groups.all (partitionTest record.model nodes 4)=true := by decide +kernel
theorem rejects : Rejects record.model covers := rejects_partitionTests checked
def t371 : RejectedPartition record.model := ⟨c371,rejects _ (by decide +kernel)⟩
def t372 : RejectedPartition record.model := ⟨c372,rejects _ (by decide +kernel)⟩
def t373 : RejectedPartition record.model := ⟨c373,rejects _ (by decide +kernel)⟩
def t374 : RejectedPartition record.model := ⟨c374,rejects _ (by decide +kernel)⟩
def t375 : RejectedPartition record.model := ⟨c375,rejects _ (by decide +kernel)⟩
def t376 : RejectedPartition record.model := ⟨c376,rejects _ (by decide +kernel)⟩
def t377 : RejectedPartition record.model := ⟨c377,rejects _ (by decide +kernel)⟩
def t378 : RejectedPartition record.model := ⟨c378,rejects _ (by decide +kernel)⟩
def t379 : RejectedPartition record.model := ⟨c379,rejects _ (by decide +kernel)⟩
def t380 : RejectedPartition record.model := ⟨c380,rejects _ (by decide +kernel)⟩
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
def t391 : RejectedPartition record.model := ⟨c391,rejects _ (by decide +kernel)⟩
def t392 : RejectedPartition record.model := ⟨c392,rejects _ (by decide +kernel)⟩
def t393 : RejectedPartition record.model := ⟨c393,rejects _ (by decide +kernel)⟩
def t394 : RejectedPartition record.model := ⟨c394,rejects _ (by decide +kernel)⟩
def t396 : RejectedPartition record.model := ⟨c396,rejects _ (by decide +kernel)⟩
def t400 : RejectedPartition record.model := ⟨c400,rejects _ (by decide +kernel)⟩
def t404 : RejectedPartition record.model := ⟨c404,rejects _ (by decide +kernel)⟩
def t410 : RejectedPartition record.model := ⟨c410,rejects _ (by decide +kernel)⟩
def t411 : RejectedPartition record.model := ⟨c411,rejects _ (by decide +kernel)⟩
def t412 : RejectedPartition record.model := ⟨c412,rejects _ (by decide +kernel)⟩
def t413 : RejectedPartition record.model := ⟨c413,rejects _ (by decide +kernel)⟩
def t414 : RejectedPartition record.model := ⟨c414,rejects _ (by decide +kernel)⟩
end PolygonDissection.ExteriorPortWords.Search.HeavyS2P1L38.ZEGT371To414
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS2P1L38.ZEGT371To414.rejects
