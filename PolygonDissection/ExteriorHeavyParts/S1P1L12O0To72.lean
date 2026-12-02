import PolygonDissection.ExteriorHeavyParts.S1P1L12Data
import PolygonDissection.ExteriorAllBans
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS1P1L12.O0To72
open OddDual
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def c0 : List Block := [⟨16384,2,10240⟩,⟨11368,2,11580⟩,⟨642,1,1475⟩,⟨4373,1,255⟩]
def c2 : List Block := [⟨27752,2,1340⟩,⟨642,1,1475⟩,⟨4373,1,255⟩]
def c3 : List Block := [⟨19560,2,7484⟩,⟨8834,1,7619⟩,⟨4373,1,255⟩]
def c8 : List Block := [⟨16384,2,10240⟩,⟨12010,1,10495⟩,⟨4373,1,255⟩]
def c15 : List Block := [⟨704,1,13760⟩,⟨27690,2,13631⟩,⟨4373,1,255⟩]
def c18 : List Block := [⟨19560,2,7484⟩,⟨642,1,1475⟩,⟨12565,1,6399⟩]
def c21 : List Block := [⟨16384,2,10240⟩,⟨672,1,1520⟩,⟨264,2,204⟩,⟨15447,1,11580⟩]
def c22 : List Block := [⟨17056,1,11760⟩,⟨264,2,204⟩,⟨15447,1,11580⟩]
def c24 : List Block := [⟨16672,2,10480⟩,⟨648,1,1484⟩,⟨15447,1,11580⟩]
def c25 : List Block := [⟨16384,2,10240⟩,⟨936,1,1340⟩,⟨15447,1,11580⟩]
def c42 : List Block := [⟨16384,2,10240⟩,⟨672,1,1520⟩,⟨15711,1,11760⟩]
def c72 : List Block := [⟨704,1,13760⟩,⟨288,2,240⟩,⟨31775,1,13616⟩]
def covers := [c0,c2,c3,c8,c15,c18,c21,c22,c24,c25,c42,c72]
private def nodes : Array Node := #[.palette #[0,0,0,1,0,2,3,4,5,4,3,3,6,3,7],.palette #[0,0,0,1,0,2,3,2,4,2,0,0,5,3,6],.palette #[0,0,0,1,0,2,0,3,4,3,5,5,6,0,7],.dual ⟨#[-1,0,-1,0,1,1,1,-1],0⟩,.dual ⟨#[0,0,0,0,0,0,0,0],4⟩,.palette #[0,0,0,1,0,2,3,4,5,4,3,3,6,3,4],.palette #[0,0,0,1,0,2,3,2,4,2,0,0,5,6,7],.palette #[0,0,0,1,0,2,0,3,4,3,5,5,6,0,2],.dual ⟨#[-1,0,1,0,-1,1,-1,-1],0⟩,.pivot 11 [(⟨5,11,true⟩,8),(⟨10,11,false⟩,3)],.pivot 11 [(⟨5,11,true⟩,8),(⟨8,11,true⟩,3)],.palette #[0,0,0,1,0,2,0,3,4,3,0,0,5,0,2],.pivot 5 [(⟨5,8,false⟩,8),(⟨5,10,true⟩,8),(⟨5,13,false⟩,11)],.pivot 5 [(⟨5,8,false⟩,3),(⟨5,10,true⟩,3),(⟨5,11,true⟩,11)],.pivot 4 [(⟨4,8,true⟩,9),(⟨4,10,false⟩,10),(⟨4,11,false⟩,12),(⟨4,13,true⟩,13)],.palette #[0,0,0,0,0,1,2,2,3,2,4,4,5,4,4],.palette #[0,0,0,0,0,1,2,3,4,3,0,0,5,6,7],.palette #[0,0,0,0,0,1,2,3,4,3,5,5,6,0,0],.dual ⟨#[1,-1,0,0,-1,1,-1,-1],0⟩,.dual ⟨#[-1,1,0,0,-1,1,-1,-1],0⟩,.palette #[0,0,0,0,0,1,2,2,3,2,4,5,6,4,5],.pivot 11 [(⟨0,11,false⟩,18),(⟨0,11,true⟩,18),(⟨1,11,false⟩,18),(⟨1,11,true⟩,18),(⟨2,11,false⟩,19),(⟨2,11,true⟩,19),(⟨3,11,false⟩,19),(⟨3,11,true⟩,19),(⟨9,11,false⟩,20),(⟨9,11,true⟩,15)],.palette #[0,0,0,0,0,1,2,2,3,2,4,5,6,5,4],.pivot 11 [(⟨0,11,false⟩,18),(⟨0,11,true⟩,18),(⟨1,11,false⟩,18),(⟨1,11,true⟩,18),(⟨2,11,false⟩,19),(⟨2,11,true⟩,19),(⟨3,11,false⟩,19),(⟨3,11,true⟩,19),(⟨9,11,false⟩,15),(⟨9,11,true⟩,22)],.pivot 12 [(⟨8,12,false⟩,21),(⟨10,12,true⟩,23)],.dual ⟨#[0,0,0,0,0,0,0,0],16⟩,.dual ⟨#[-1,0,0,1,-1,-1,1,-1],0⟩,.dual ⟨#[-1,0,0,1,-1,0,1,0],0⟩,.dual ⟨#[-1,0,0,1,0,0,0,0],0⟩,.dual ⟨#[0,0,0,0,0,0,0,-1],1792⟩,.palette #[0,1,0,1,0,1,2,2,3,2,4,4,5,4,4],.dual ⟨#[0,1,0,0,-1,0,-1,0],0⟩,.pivot 2 [(⟨2,8,true⟩,31),(⟨2,10,false⟩,31)],.dual ⟨#[0,0,0,0,0,0,0,-1],515⟩,.dual ⟨#[0,0,0,0,0,0,0,-1],527⟩]
private def rows : List (Job × Nat) := [((c21,(.cut 1)),0),((c21,(.cut 3)),1),((c21,(.cut 5)),2),((c21,.anchor),3),((c21,.half),4),((c22,(.cut 1)),5),((c22,(.cut 3)),6),((c22,(.cut 5)),7),((c22,.anchor),14),((c22,.half),4),((c72,(.cut 1)),15),((c72,(.cut 3)),16),((c72,(.cut 5)),17),((c72,.anchor),24),((c72,.half),25),((c0,(.cut 0)),26),((c2,(.cut 0)),27),((c3,(.cut 0)),28),((c8,(.cut 0)),29),((c15,(.cut 0)),30),((c18,(.cut 0)),27),((c24,(.cut 0)),32),((c25,(.cut 0)),33),((c42,(.cut 0)),34)]
private theorem checked : jobsCheck record.model nodes 4 rows=true := by decide +kernel
theorem rejects : Rejects record.model covers := rejects_shared checked (by decide +kernel)
end PolygonDissection.ExteriorPortWords.Search.HeavyS1P1L12.O0To72
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS1P1L12.O0To72.rejects
