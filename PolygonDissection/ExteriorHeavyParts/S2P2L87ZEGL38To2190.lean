import PolygonDissection.ExteriorHeavyParts.S2P2L87Data
import PolygonDissection.ExteriorAllBans
import PolygonDissection.ExteriorOddBan
import PolygonDissection.ExteriorGroupedJobs
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS2P2L87.ZEGL38To2190
open OddDual
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def c38 : List Block := [⟨704,1,27072⟩,⟨128040,1,126780⟩,⟨258,2,195⟩,⟨2069,1,99903⟩]
def c225 : List Block := [⟨320,2,24768⟩,⟨102944,1,187824⟩,⟨25738,1,211791⟩,⟨2069,1,99903⟩]
def c677 : List Block := [⟨103456,1,188208⟩,⟨8904,1,223692⟩,⟨258,2,195⟩,⟨18453,1,112191⟩]
def c679 : List Block := [⟨98976,1,186864⟩,⟨13384,1,225036⟩,⟨258,2,195⟩,⟨18453,1,112191⟩]
def c683 : List Block := [⟨66240,1,190912⟩,⟨46120,1,220988⟩,⟨258,2,195⟩,⟨18453,1,112191⟩]
def c892 : List Block := [⟨106560,2,110592⟩,⟨4640,1,3504⟩,⟨1160,1,2892⟩,⟨18711,1,112380⟩]
def c893 : List Block := [⟨98304,2,184320⟩,⟨12896,1,224688⟩,⟨1160,1,2892⟩,⟨18711,1,112380⟩]
def c895 : List Block := [⟨8256,2,221184⟩,⟨102944,1,187824⟩,⟨1160,1,2892⟩,⟨18711,1,112380⟩]
def c1125 : List Block := [⟨98304,2,184320⟩,⟨4640,1,3504⟩,⟨1160,1,2892⟩,⟨26967,1,186108⟩]
def c2154 : List Block := [⟨8256,2,221184⟩,⟨4640,1,3504⟩,⟨1160,1,2892⟩,⟨117015,1,222972⟩]
def c2190 : List Block := [⟨8224,2,196656⟩,⟨4616,1,3468⟩,⟨1154,1,2883⟩,⟨117077,1,198399⟩]
def covers := [c38,c225,c677,c679,c683,c892,c893,c895,c1125,c2154,c2190]
private def nodes : Array Node := #[.dual ⟨#[0,1,-1,0,-1,1,-1,-1,-1],0⟩,.dual ⟨#[0,-1,1,0,-1,1,-1,-1,-1],0⟩,.pivot 15 [(⟨2,15,false⟩,0),(⟨3,15,true⟩,0),(⟨4,15,false⟩,1),(⟨5,15,true⟩,1)],.pivot 13 [(⟨8,13,false⟩,2),(⟨11,13,true⟩,2)],.dual ⟨#[1,-1,1,-1,-1,-1,1,-1,-1],0⟩,.dual ⟨#[-1,1,1,-1,-1,-1,1,-1,-1],0⟩,.pivot 9 [(⟨0,9,true⟩,4),(⟨1,9,false⟩,4),(⟨2,9,true⟩,5),(⟨3,9,false⟩,5)],.palette #[0,1,0,1,0,2,3,1,3,4,1,0,2,1,1,4,2],.palette #[0,1,0,1,0,2,3,4,3,2,1,0,2,1,4,2,2],.pivot 8 [(⟨8,11,false⟩,6),(⟨8,12,true⟩,7),(⟨8,17,false⟩,8)],.palette #[0,1,0,2,0,3,2,4,5,4,3,0,3,2,0,3,3],.dual ⟨#[0,0,-1,0,0,1,0,0,0],0⟩,.pivot 15 [(⟨4,15,false⟩,1),(⟨5,15,true⟩,1),(⟨12,15,false⟩,11)],.pivot 8 [(⟨8,11,true⟩,10),(⟨8,14,true⟩,12),(⟨8,17,true⟩,12)],.palette #[0,1,0,2,0,3,2,4,5,4,2,0,2,2,0,3,3],.pivot 8 [(⟨8,11,true⟩,14),(⟨8,14,false⟩,1),(⟨8,17,false⟩,1)],.pivot 4 [(⟨4,12,false⟩,15),(⟨4,15,false⟩,15)],.palette #[0,1,0,2,0,2,3,4,5,4,2,0,2,2,0,2,3],.palette #[0,1,0,2,0,2,3,3,4,3,5,0,2,2,0,5,3],.pivot 12 [(⟨2,12,false⟩,0),(⟨3,12,true⟩,0),(⟨4,12,false⟩,1),(⟨5,12,true⟩,1),(⟨9,12,true⟩,18),(⟨10,12,false⟩,1),(⟨12,16,true⟩,1)],.palette #[0,1,0,2,0,2,3,3,4,3,2,0,5,2,0,5,3],.pivot 12 [(⟨2,12,false⟩,0),(⟨3,12,true⟩,0),(⟨4,12,false⟩,1),(⟨5,12,true⟩,1),(⟨9,12,true⟩,1),(⟨10,12,false⟩,20),(⟨12,16,true⟩,1)],.pivot 8 [(⟨8,11,true⟩,17),(⟨8,14,true⟩,19),(⟨8,17,false⟩,21)],.dual ⟨#[0,-1,-1,1,-1,1,1,0,0],0⟩,.palette #[0,0,0,1,0,2,3,1,0,2,1,0,2,3,0,4,4],.dual ⟨#[0,-1,-1,1,-1,1,1,1,-1],0⟩,.pivot 10 [(⟨5,10,true⟩,24),(⟨10,13,true⟩,25)],.dual ⟨#[0,-1,-1,1,-1,1,1,-1,1],0⟩,.pivot 5 [(⟨5,7,true⟩,24),(⟨5,13,false⟩,27),(⟨5,16,false⟩,25)],.palette #[0,0,0,1,0,2,2,1,0,3,1,0,3,2,0,4,4],.pivot 10 [(⟨5,10,true⟩,27),(⟨7,10,false⟩,29)],.pivot 5 [(⟨5,7,true⟩,25),(⟨5,10,true⟩,25),(⟨5,13,false⟩,29)],.pivot 4 [(⟨4,7,false⟩,26),(⟨4,10,false⟩,28),(⟨4,13,true⟩,30),(⟨4,16,true⟩,31)],.pivot 10 [(⟨5,10,true⟩,24),(⟨10,12,false⟩,27)],.pivot 5 [(⟨5,7,true⟩,24),(⟨5,12,true⟩,25),(⟨5,15,true⟩,27)],.palette #[0,0,0,1,0,2,3,1,0,4,1,0,4,3,0,2,2],.pivot 10 [(⟨5,10,true⟩,25),(⟨7,10,false⟩,35)],.pivot 5 [(⟨5,7,true⟩,27),(⟨5,10,true⟩,27),(⟨5,12,true⟩,35)],.pivot 4 [(⟨4,7,false⟩,33),(⟨4,10,false⟩,34),(⟨4,12,false⟩,36),(⟨4,15,false⟩,37)],.dual ⟨#[-1,-1,0,1,-1,1,1,0,0],0⟩]
private def groups : List PartitionJobs := [(c38,[((.cut 0),3)]),(c225,[((.cut 0),9)]),(c677,[((.cut 0),13)]),(c679,[((.cut 0),16)]),(c683,[((.cut 0),22)]),(c892,[((.cut 0),23)]),(c893,[((.cut 0),32)]),(c895,[((.cut 0),38)]),(c1125,[((.cut 0),23)]),(c2154,[((.cut 0),23)]),(c2190,[((.cut 0),39)])]
private theorem checked : groups.all (partitionTest record.model nodes 4)=true := by decide +kernel
theorem rejects : Rejects record.model covers := rejects_partitionTests checked
end PolygonDissection.ExteriorPortWords.Search.HeavyS2P2L87.ZEGL38To2190
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS2P2L87.ZEGL38To2190.rejects
