import PolygonDissection.ExteriorHeavyParts.S2P0L183Data
import PolygonDissection.ExteriorAllBans
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS2P0L183.O127To241
open OddDual
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def c127 : List Block := [⟨65536,2,49152⟩,⟨8224,2,12336⟩,⟨4616,1,3468⟩,⟨1154,1,2883⟩,⟨51541,1,63231⟩]
def c128 : List Block := [⟨73760,2,61488⟩,⟨4616,1,3468⟩,⟨1154,1,2883⟩,⟨51541,1,63231⟩]
def c130 : List Block := [⟨70176,1,52656⟩,⟨8200,2,12300⟩,⟨1154,1,2883⟩,⟨51541,1,63231⟩]
def c131 : List Block := [⟨65536,2,49152⟩,⟨12840,1,15804⟩,⟨1154,1,2883⟩,⟨51541,1,63231⟩]
def c180 : List Block := [⟨65536,2,49152⟩,⟨5152,1,3888⟩,⟨2056,2,1548⟩,⟨642,1,2499⟩,⟨57685,1,49407⟩]
def c181 : List Block := [⟨70688,1,53040⟩,⟨2056,2,1548⟩,⟨642,1,2499⟩,⟨57685,1,49407⟩]
def c183 : List Block := [⟨67616,2,50736⟩,⟨5128,1,3852⟩,⟨642,1,2499⟩,⟨57685,1,49407⟩]
def c184 : List Block := [⟨65536,2,49152⟩,⟨7208,1,2364⟩,⟨642,1,2499⟩,⟨57685,1,49407⟩]
def c190 : List Block := [⟨66208,1,51696⟩,⟨5128,1,3852⟩,⟨2050,2,1539⟩,⟨57685,1,49407⟩]
def c193 : List Block := [⟨65536,2,49152⟩,⟨5152,1,3888⟩,⟨2698,1,4047⟩,⟨57685,1,49407⟩]
def c240 : List Block := [⟨65536,2,49152⟩,⟨5152,1,3888⟩,⟨648,1,2508⟩,⟨59735,1,50940⟩]
def c241 : List Block := [⟨65536,2,49152⟩,⟨4640,1,3504⟩,⟨1160,1,2892⟩,⟨59735,1,50940⟩]
def covers := [c127,c128,c130,c131,c180,c181,c183,c184,c190,c193,c240,c241]
private def nodes : Array Node := #[.palette #[0,1,2,3,0,4,5,6,7,8,6,7,8,9,10,10,11],.palette #[0,1,0,2,0,3,4,1,0,2,1,0,2,5,6,6,7],.palette #[0,1,2,3,0,4,5,6,7,8,6,7,8,4,0,0,9],.dual ⟨#[0,0,0,0,0,0,0,0],256⟩,.dual ⟨#[-1,-1,-1,1,-1,1,1,1],0⟩,.palette #[0,1,2,3,2,4,5,6,7,8,6,7,8,9,7,7,8],.palette #[0,1,0,2,0,3,4,1,0,3,1,0,3,5,6,6,7],.palette #[0,1,0,2,0,3,4,5,6,7,5,6,7,2,0,0,3],.dual ⟨#[0,-1,1,0,-1,0,1,1],32⟩,.dual ⟨#[0,-1,1,0,-1,0,1,1],16⟩,.pivot 15 [(⟨4,15,true⟩,8),(⟨5,15,false⟩,9),(⟨7,15,true⟩,4),(⟨10,15,true⟩,4)],.dual ⟨#[-1,-1,0,1,-1,1,1,0],0⟩,.dual ⟨#[0,0,0,0,-1,0,1,1],4096⟩,.palette #[0,1,0,2,0,3,4,1,0,1,5,6,5,7,7,7,8],.palette #[0,1,0,2,0,3,4,1,0,1,5,6,5,0,0,0,3],.palette #[0,1,0,2,0,2,3,1,0,1,4,4,4,5,5,5,6],.palette #[0,1,0,2,0,3,4,3,0,3,5,6,5,0,0,0,3],.palette #[0,1,0,1,0,2,3,1,0,1,4,1,4,5,5,5,6],.dual ⟨#[0,-1,-1,1,-1,1,1,0],0⟩]
private def rows : List (Job × Nat) := [((c127,(.cut 1)),0),((c127,(.cut 3)),1),((c127,(.cut 5)),2),((c127,.anchor),3),((c127,.half),4),((c130,(.cut 1)),5),((c130,(.cut 3)),6),((c130,(.cut 5)),7),((c130,.anchor),3),((c130,.half),10),((c128,(.cut 0)),11),((c131,(.cut 0)),12),((c180,(.cut 0)),13),((c181,(.cut 0)),14),((c183,(.cut 0)),14),((c184,(.cut 0)),15),((c190,(.cut 0)),16),((c193,(.cut 0)),17),((c240,(.cut 0)),18),((c241,(.cut 0)),18)]
private theorem checked : jobsCheck record.model nodes 4 rows=true := by decide +kernel
theorem rejects : Rejects record.model covers := rejects_shared checked (by decide +kernel)
end PolygonDissection.ExteriorPortWords.Search.HeavyS2P0L183.O127To241
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS2P0L183.O127To241.rejects
