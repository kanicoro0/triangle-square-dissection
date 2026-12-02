import PolygonDissection.ExteriorHeavyParts.S2P0L12Data
import PolygonDissection.ExteriorAllBans
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS2P0L12.L5To278
open OddDual
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def c5 : List Block := [⟨98304,2,184320⟩,⟨4640,1,3504⟩,⟨1160,1,2892⟩,⟨26967,1,186108⟩]
def c75 : List Block := [⟨70688,1,167728⟩,⟨8200,2,24588⟩,⟨642,1,2499⟩,⟨51541,1,190207⟩]
def c80 : List Block := [⟨73760,2,188464⟩,⟨4616,1,3468⟩,⟨1154,1,2883⟩,⟨51541,1,190207⟩]
def c82 : List Block := [⟨70176,1,167344⟩,⟨8200,2,24588⟩,⟨1154,1,2883⟩,⟨51541,1,190207⟩]
def c96 : List Block := [⟨66208,1,166384⟩,⟨8200,2,24588⟩,⟨5122,1,3843⟩,⟨51541,1,190207⟩]
def c133 : List Block := [⟨70688,1,167728⟩,⟨648,1,2508⟩,⟨258,2,12483⟩,⟨59477,1,177727⟩]
def c142 : List Block := [⟨65536,2,163840⟩,⟨5416,1,16380⟩,⟨642,1,2499⟩,⟨59477,1,177727⟩]
def c163 : List Block := [⟨65536,2,163840⟩,⟨4640,1,3504⟩,⟨1160,1,2892⟩,⟨59735,1,165628⟩]
def c278 : List Block := [⟨16416,2,196656⟩,⟨4616,1,3468⟩,⟨1154,1,2883⟩,⟨108885,1,198399⟩]
def covers := [c5,c75,c80,c82,c96,c133,c142,c163,c278]
private def nodes : Array Node := #[.palette #[0,1,2,3,2,4,5,6,7,8,6,7,8,9,7,7,8],.dual ⟨#[0,0,0,0,0,0,0,0,0],4096⟩,.palette #[0,1,0,2,0,3,4,5,0,6,5,0,6,2,0,0,3],.palette #[0,1,0,2,0,3,4,1,0,3,1,0,3,5,0,0,6],.palette #[0,1,2,3,2,4,5,6,2,7,6,2,7,3,2,2,7],.palette #[0,1,0,2,0,3,4,1,0,3,1,0,3,2,5,0,6],.palette #[0,1,0,2,0,3,4,5,0,6,5,0,6,7,0,0,3],.dual ⟨#[0,0,0,0,0,0,0,0,0],256⟩,.dual ⟨#[0,-1,1,0,-1,0,1,-1,-1],32⟩,.dual ⟨#[0,-1,1,0,-1,0,1,-1,-1],16⟩,.dual ⟨#[-1,-1,-1,1,-1,1,1,-1,-1],0⟩,.pivot 15 [(⟨4,15,false⟩,8),(⟨5,15,true⟩,9),(⟨7,15,false⟩,10)],.dual ⟨#[0,-1,-1,1,-1,1,1,0,0],0⟩,.dual ⟨#[-1,0,0,1,-1,0,1,0,0],0⟩,.dual ⟨#[-1,-1,0,1,-1,1,1,0,0],0⟩,.dual ⟨#[-1,0,0,0,-1,1,1,0,0],0⟩,.palette #[0,1,0,2,0,3,4,5,1,5,3,0,3,0,0,0,3],.palette #[0,1,0,2,0,2,3,4,2,4,2,0,2,0,0,0,5],.dual ⟨#[0,-1,-1,1,-1,1,1,0,-1],0⟩]
private def rows : List (Job × Nat) := [((c82,(.cut 1)),0),((c82,(.cut 11)),1),((c82,(.cut 13)),2),((c82,(.cut 3)),3),((c82,(.cut 5)),4),((c82,(.cut 7)),5),((c82,(.cut 9)),6),((c82,.anchor),7),((c82,.half),11),((c5,(.cut 0)),12),((c75,(.cut 0)),13),((c80,(.cut 0)),14),((c96,(.cut 0)),15),((c133,(.cut 0)),16),((c142,(.cut 0)),17),((c163,(.cut 0)),18),((c278,(.cut 0)),14)]
private theorem checked : jobsCheck record.model nodes 4 rows=true := by decide +kernel
theorem rejects : Rejects record.model covers := rejects_shared checked (by decide +kernel)
end PolygonDissection.ExteriorPortWords.Search.HeavyS2P0L12.L5To278
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS2P0L12.L5To278.rejects
