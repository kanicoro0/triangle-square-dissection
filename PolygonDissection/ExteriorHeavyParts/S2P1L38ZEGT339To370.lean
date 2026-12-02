import PolygonDissection.ExteriorHeavyParts.S2P1L38Data
import PolygonDissection.ExteriorAllBans
import PolygonDissection.ExteriorOddBan
import PolygonDissection.ExteriorPartitionRows
import PolygonDissection.ExteriorGroupedJobs
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS2P1L38.ZEGT339To370
open OddDual
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def c339 : List Block := [⟨24597,1,196671⟩,⟨32768,2,20480⟩,⟨198466,1,217667⟩]
def c340 : List Block := [⟨24597,1,196671⟩,⟨32768,2,20480⟩,⟨198978,2,218819⟩]
def c341 : List Block := [⟨24597,1,196671⟩,⟨32768,2,20480⟩,⟨199362,1,221123⟩]
def c342 : List Block := [⟨24597,1,196671⟩,⟨32768,2,20480⟩,⟨199626,1,220943⟩]
def c343 : List Block := [⟨24597,1,196671⟩,⟨32768,2,20480⟩,⟨200138,1,220559⟩]
def c344 : List Block := [⟨24597,1,196671⟩,⟨33032,2,20684⟩,⟨198208,1,221824⟩]
def c345 : List Block := [⟨24597,1,196671⟩,⟨33032,2,20684⟩,⟨199362,1,221123⟩]
def c346 : List Block := [⟨24597,1,196671⟩,⟨33032,2,20684⟩,⟨199904,1,224624⟩]
def c347 : List Block := [⟨24597,1,196671⟩,⟨33032,2,20684⟩,⟨203842,1,219395⟩]
def c348 : List Block := [⟨24597,1,196671⟩,⟨33416,1,22988⟩,⟨198978,2,218819⟩]
def c349 : List Block := [⟨24597,1,196671⟩,⟨33928,1,23372⟩,⟨198978,2,218819⟩]
def c350 : List Block := [⟨24855,1,209148⟩,⟨33928,1,23372⟩,⟨67648,2,124416⟩]
def c351 : List Block := [⟨24855,1,209148⟩,⟨66696,1,101196⟩,⟨133184,2,189952⟩]
def c352 : List Block := [⟨24855,1,209148⟩,⟨66696,1,101196⟩,⟨165920,2,185904⟩]
def c353 : List Block := [⟨24855,1,209148⟩,⟨67648,2,124416⟩,⟨168968,1,188172⟩]
def c354 : List Block := [⟨24861,1,196851⟩,⟨32768,2,20480⟩,⟨68802,1,122179⟩]
def c355 : List Block := [⟨24861,1,196851⟩,⟨32768,2,20480⟩,⟨199362,1,221123⟩]
def c356 : List Block := [⟨24861,1,196851⟩,⟨32768,2,20480⟩,⟨203842,1,219395⟩]
def c357 : List Block := [⟨24917,1,221439⟩,⟨33928,1,23372⟩,⟨67586,2,112131⟩]
def c358 : List Block := [⟨24917,1,221439⟩,⟨66696,1,101196⟩,⟨133122,2,177667⟩]
def c359 : List Block := [⟨24917,1,221439⟩,⟨66696,1,101196⟩,⟨165920,2,185904⟩]
def c360 : List Block := [⟨24917,1,221439⟩,⟨67586,2,112131⟩,⟨168968,1,188172⟩]
def c361 : List Block := [⟨24917,1,221439⟩,⟨70658,1,114435⟩,⟨163840,2,184320⟩]
def c362 : List Block := [⟨24917,1,221439⟩,⟨72714,1,112911⟩,⟨163840,2,184320⟩]
def c363 : List Block := [⟨26973,1,222963⟩,⟨66178,1,113091⟩,⟨163840,2,184320⟩]
def c364 : List Block := [⟨26973,1,222963⟩,⟨66690,1,113475⟩,⟨163840,2,184320⟩]
def c365 : List Block := [⟨32768,2,20480⟩,⟨67010,1,121731⟩,⟨149525,1,165439⟩]
def c366 : List Block := [⟨32768,2,20480⟩,⟨74050,2,184515⟩,⟨149525,1,165439⟩]
def c367 : List Block := [⟨32768,2,20480⟩,⟨74434,1,186819⟩,⟨147733,1,164095⟩]
def c368 : List Block := [⟨32768,2,20480⟩,⟨74434,1,186819⟩,⟨149525,1,165439⟩]
def c369 : List Block := [⟨32768,2,20480⟩,⟨74698,1,186639⟩,⟨149525,1,165439⟩]
def c370 : List Block := [⟨32768,2,20480⟩,⟨76490,1,188367⟩,⟨147733,1,164095⟩]
def covers := [c339,c340,c341,c342,c343,c344,c345,c346,c347,c348,c349,c350,c351,c352,c353,c354,c355,c356,c357,c358,c359,c360,c361,c362,c363,c364,c365,c366,c367,c368,c369,c370]
private def nodes : Array Node := #[.dual ⟨#[-1,1,0,1,-1,1,-1,-1,-1],196619⟩,.dual ⟨#[0,0,0,0,0,0,0,-1,0],128⟩,.pivot 7 [(⟨7,8,false⟩,0),(⟨7,13,false⟩,1),(⟨7,13,true⟩,1),(⟨7,15,false⟩,0),(⟨7,15,true⟩,0)],.pivot 0 [(⟨0,16,false⟩,2),(⟨0,17,true⟩,2)],.dual ⟨#[-1,1,-1,1,-1,0,1,-1,-1],0⟩,.dual ⟨#[-1,1,-1,0,1,0,0,0,-1],0⟩,.dual ⟨#[-1,1,-1,1,0,0,0,0,-1],0⟩,.pivot 7 [(⟨7,8,false⟩,4),(⟨7,13,false⟩,5),(⟨7,13,true⟩,5),(⟨7,15,false⟩,6),(⟨7,15,true⟩,6)],.pivot 0 [(⟨0,16,false⟩,7),(⟨0,17,true⟩,7)],.pivot 3 [(⟨2,3,true⟩,3),(⟨3,5,false⟩,8)],.dual ⟨#[0,0,0,0,-1,0,1,-1,0],8192⟩,.palette #[13,17,13,5,13,5,17,11,12,11,12,11,12,13,14,15,17,17],.dual ⟨#[0,0,0,0,-1,1,-1,-1,0],0⟩,.pivot 9 [(⟨8,9,true⟩,12),(⟨9,11,false⟩,12)],.palette #[4,17,4,17,4,5,17,17,17,12,17,17,12,13,14,15,17,17],.palette #[13,17,13,17,13,5,17,11,11,12,11,11,12,13,14,15,17,17],.palette #[4,17,4,17,4,5,17,11,11,12,11,11,12,13,14,15,17,17],.dual ⟨#[0,0,0,0,0,0,0,0,0],16⟩,.palette #[4,5,4,3,4,5,17,5,15,17,17,5,5,13,14,15,17,17],.pivot 9 [(⟨8,9,true⟩,0),(⟨9,11,false⟩,0)],.dual ⟨#[0,0,-1,0,-1,1,1,0,-1],0⟩,.dual ⟨#[0,1,-1,1,-1,1,-1,-1,-1],64⟩,.pivot 8 [(⟨8,10,true⟩,20),(⟨8,11,false⟩,20),(⟨8,13,true⟩,21)],.pivot 9 [(⟨9,15,false⟩,22),(⟨9,15,true⟩,22)],.pivot 4 [(⟨4,16,false⟩,23),(⟨4,17,true⟩,23)],.dual ⟨#[0,-1,0,1,-1,0,1,0,0],0⟩,.dual ⟨#[0,0,0,0,-1,0,1,0,-1],16384⟩,.dual ⟨#[-1,0,0,1,0,0,0,0,0],0⟩,.dual ⟨#[0,-1,-1,1,-1,1,1,1,-1],0⟩,.dual ⟨#[0,-1,0,1,-1,0,1,0,-1],0⟩,.dual ⟨#[0,0,-1,1,-1,0,1,0,0],0⟩,.pivot 6 [(⟨4,6,true⟩,30),(⟨5,6,false⟩,30)],.pivot 2 [(⟨2,12,false⟩,31),(⟨2,17,true⟩,31)],.dual ⟨#[0,0,0,0,0,0,0,-1,0],512⟩,.dual ⟨#[0,0,0,0,0,0,0,-1,-1],8192⟩,.dual ⟨#[0,-1,1,1,-1,1,-1,-1,-1],4736⟩,.dual ⟨#[-1,-1,0,1,-1,1,1,-1,-1],0⟩,.dual ⟨#[0,0,0,0,0,0,0,0,0],256⟩,.pivot 2 [(⟨2,14,true⟩,31),(⟨2,17,true⟩,31)],.palette #[13,16,13,11,13,11,13,11,13,11,12,11,12,13,14,17,16,17],.palette #[13,16,13,16,13,9,13,9,13,9,12,12,12,13,14,17,16,17],.dual ⟨#[0,0,-1,0,-1,1,1,0,0],0⟩,.pivot 9 [(⟨4,9,true⟩,41),(⟨5,9,false⟩,41)],.palette #[13,16,13,13,13,5,13,10,11,12,10,11,12,13,14,17,16,17],.palette #[11,16,11,11,11,12,13,16,11,12,16,11,12,13,14,17,16,17],.dual ⟨#[-1,0,-1,1,-1,1,1,1,-1],0⟩,.dual ⟨#[0,0,0,0,0,0,0,-1,0],64⟩,.palette #[17,13,17,12,17,12,13,9,12,9,12,17,12,13,14,15,13,17]]
private def groups : List PartitionJobs := [(c339,[((.cut 0),9)]),(c340,[((.cut 0),10)]),(c341,[((.cut 0),11)]),(c342,[((.cut 0),13)]),(c343,[((.cut 1),14),((.cut 13),15),((.cut 3),16),(.anchor,0),(.half,17)]),(c344,[((.cut 0),18)]),(c345,[((.cut 0),19)]),(c346,[((.cut 0),24)]),(c347,[((.cut 0),10)]),(c348,[((.cut 0),25)]),(c349,[((.cut 0),25)]),(c350,[((.cut 1),25),((.cut 13),26),((.cut 3),25),(.anchor,27),(.half,28)]),(c351,[((.cut 1),25),((.cut 13),29),((.cut 3),25),(.anchor,27),(.half,28)]),(c352,[((.cut 1),25),((.cut 13),29),((.cut 3),25),(.anchor,27),(.half,28)]),(c353,[((.cut 0),32)]),(c354,[((.cut 0),33)]),(c355,[((.cut 0),13)]),(c356,[((.cut 0),10)]),(c357,[((.cut 1),25),((.cut 13),34),((.cut 3),25),(.anchor,35),(.half,36)]),(c358,[((.cut 1),25),((.cut 13),34),((.cut 3),25),(.anchor,37),(.half,36)]),(c359,[((.cut 1),25),((.cut 13),34),((.cut 3),25),(.anchor,37),(.half,36)]),(c360,[((.cut 0),38)]),(c361,[((.cut 0),39)]),(c362,[((.cut 0),40)]),(c363,[((.cut 0),42)]),(c364,[((.cut 1),27),((.cut 13),43),((.cut 3),44),(.anchor,25),(.half,45)]),(c365,[((.cut 0),46)]),(c366,[((.cut 0),10)]),(c367,[((.cut 0),10)]),(c368,[((.cut 0),47)]),(c369,[((.cut 0),10)]),(c370,[((.cut 0),13)])]
private theorem checked : groups.all (partitionTest record.model nodes 4)=true := by decide +kernel
theorem rejects : Rejects record.model covers := rejects_partitionTests checked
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
def t350 : RejectedPartition record.model := ⟨c350,rejects _ (by decide +kernel)⟩
def t351 : RejectedPartition record.model := ⟨c351,rejects _ (by decide +kernel)⟩
def t352 : RejectedPartition record.model := ⟨c352,rejects _ (by decide +kernel)⟩
def t353 : RejectedPartition record.model := ⟨c353,rejects _ (by decide +kernel)⟩
def t354 : RejectedPartition record.model := ⟨c354,rejects _ (by decide +kernel)⟩
def t355 : RejectedPartition record.model := ⟨c355,rejects _ (by decide +kernel)⟩
def t356 : RejectedPartition record.model := ⟨c356,rejects _ (by decide +kernel)⟩
def t357 : RejectedPartition record.model := ⟨c357,rejects _ (by decide +kernel)⟩
def t358 : RejectedPartition record.model := ⟨c358,rejects _ (by decide +kernel)⟩
def t359 : RejectedPartition record.model := ⟨c359,rejects _ (by decide +kernel)⟩
def t360 : RejectedPartition record.model := ⟨c360,rejects _ (by decide +kernel)⟩
def t361 : RejectedPartition record.model := ⟨c361,rejects _ (by decide +kernel)⟩
def t362 : RejectedPartition record.model := ⟨c362,rejects _ (by decide +kernel)⟩
def t363 : RejectedPartition record.model := ⟨c363,rejects _ (by decide +kernel)⟩
def t364 : RejectedPartition record.model := ⟨c364,rejects _ (by decide +kernel)⟩
def t365 : RejectedPartition record.model := ⟨c365,rejects _ (by decide +kernel)⟩
def t366 : RejectedPartition record.model := ⟨c366,rejects _ (by decide +kernel)⟩
def t367 : RejectedPartition record.model := ⟨c367,rejects _ (by decide +kernel)⟩
def t368 : RejectedPartition record.model := ⟨c368,rejects _ (by decide +kernel)⟩
def t369 : RejectedPartition record.model := ⟨c369,rejects _ (by decide +kernel)⟩
def t370 : RejectedPartition record.model := ⟨c370,rejects _ (by decide +kernel)⟩
end PolygonDissection.ExteriorPortWords.Search.HeavyS2P1L38.ZEGT339To370
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS2P1L38.ZEGT339To370.rejects
