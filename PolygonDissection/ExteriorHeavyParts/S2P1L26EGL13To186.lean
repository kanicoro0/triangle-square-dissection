import PolygonDissection.ExteriorHeavyParts.S2P1L26Data
import PolygonDissection.ExteriorAllBans
import PolygonDissection.ExteriorOddBan
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS2P1L26.EGL13To186
open OddDual
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def c13 : List Block := [⟨32768,2,20480⟩,⟨5152,1,3888⟩,⟨10954,1,122831⟩,⟨16661,1,98559⟩]
def c64 : List Block := [⟨32768,2,20480⟩,⟨5152,1,3888⟩,⟨3018,1,220943⟩,⟨24597,1,196671⟩]
def c66 : List Block := [⟨32768,2,20480⟩,⟨4640,1,3504⟩,⟨3530,1,220559⟩,⟨24597,1,196671⟩]
def c89 : List Block := [⟨32768,2,20480⟩,⟨4640,1,3504⟩,⟨1160,1,2892⟩,⟨26967,1,22268⟩]
def c146 : List Block := [⟨8256,2,221184⟩,⟨4640,1,3504⟩,⟨1160,1,2892⟩,⟨51479,1,222972⟩]
def c147 : List Block := [⟨4672,1,28032⟩,⟨8224,2,196656⟩,⟨1160,1,2892⟩,⟨51479,1,222972⟩]
def c165 : List Block := [⟨4640,1,3504⟩,⟨1160,1,2892⟩,⟨8194,2,208899⟩,⟨51541,1,210687⟩]
def c170 : List Block := [⟨5152,1,3888⟩,⟨2760,1,192460⟩,⟨258,2,110787⟩,⟨57365,1,217151⟩]
def c186 : List Block := [⟨320,2,123072⟩,⟨5152,1,3888⟩,⟨2698,1,180175⟩,⟨57365,1,217151⟩]
def covers := [c13,c64,c66,c89,c146,c147,c165,c170,c186]
private def nodes : Array Node := #[.palette #[0,0,0,1,0,2,3,4,0,3,4,0,3,5,6,0],.palette #[0,0,0,1,0,2,3,4,0,5,4,0,5,2,6,0],.palette #[0,0,0,1,0,2,3,1,0,4,1,0,4,5,6,0],.dual ⟨#[0,0,0,0,0,0,0,0,0],256⟩,.dual ⟨#[0,-1,-1,1,-1,1,1,1,-1],0⟩,.dual ⟨#[1,0,-1,0,-1,0,1,-1,-1],8192⟩,.pivot 0 [(⟨0,1,false⟩,4),(⟨0,12,false⟩,5),(⟨0,15,false⟩,5),(⟨0,15,true⟩,5)],.palette #[0,1,0,1,0,2,1,1,0,1,3,1,3,1,4,5],.palette #[0,1,0,1,0,2,1,1,1,1,3,1,3,0,4,5],.palette #[0,1,0,1,0,2,1,1,1,3,1,1,3,0,4,5],.dual ⟨#[0,-1,-1,1,-1,1,1,-1,0],0⟩,.dual ⟨#[0,-1,-1,1,-1,1,1,0,0],0⟩,.palette #[0,1,0,2,0,3,2,2,1,2,4,2,4,0,5,0],.palette #[0,1,0,1,0,2,3,1,3,1,4,1,4,0,5,0]]
private def rows : List (Job × Nat) := [((c147,(.cut 1)),0),((c147,(.cut 13)),1),((c147,(.cut 3)),2),((c147,.anchor),3),((c147,.half),6),((c13,(.cut 0)),7),((c64,(.cut 0)),8),((c66,(.cut 0)),9),((c89,(.cut 0)),10),((c146,(.cut 0)),11),((c165,(.cut 0)),11),((c170,(.cut 0)),12),((c186,(.cut 0)),13)]
private theorem checked : jobsCheck record.model nodes 4 rows=true := by decide +kernel
theorem rejects : Rejects record.model covers := rejects_even checked (by decide +kernel)
end PolygonDissection.ExteriorPortWords.Search.HeavyS2P1L26.EGL13To186
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS2P1L26.EGL13To186.rejects
