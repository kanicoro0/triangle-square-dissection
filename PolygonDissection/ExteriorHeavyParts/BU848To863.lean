import PolygonDissection.ExteriorHeavyParts.BData
import PolygonDissection.ExteriorAllBans
namespace PolygonDissection.ExteriorPortWords.Search.HeavyB.U848To863
open OddDual
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def c848 : List Block := [⟨163840,2,184320⟩,⟨4640,1,3504⟩,⟨1160,1,2892⟩,⟨92503,1,186108⟩]
def c849 : List Block := [⟨131072,2,163840⟩,⟨37408,1,23984⟩,⟨1160,1,2892⟩,⟨92503,1,186108⟩]
def c850 : List Block := [⟨32768,2,20480⟩,⟨135712,1,167344⟩,⟨1160,1,2892⟩,⟨92503,1,186108⟩]
def c851 : List Block := [⟨131072,2,163840⟩,⟨33440,1,23024⟩,⟨5128,1,3852⟩,⟨92503,1,186108⟩]
def c852 : List Block := [⟨32768,2,20480⟩,⟨131744,1,166384⟩,⟨5128,1,3852⟩,⟨92503,1,186108⟩]
def c853 : List Block := [⟨131072,2,163840⟩,⟨5184,1,28416⟩,⟨672,1,2544⟩,⟨264,2,204⟩,⟨124951,1,190012⟩]
def c854 : List Block := [⟨136256,1,192256⟩,⟨672,1,2544⟩,⟨264,2,204⟩,⟨124951,1,190012⟩]
def c855 : List Block := [⟨131072,2,163840⟩,⟨704,1,27072⟩,⟨5152,1,3888⟩,⟨264,2,204⟩,⟨124951,1,190012⟩]
def c856 : List Block := [⟨131776,1,190912⟩,⟨5152,1,3888⟩,⟨264,2,204⟩,⟨124951,1,190012⟩]
def c857 : List Block := [⟨5184,1,28416⟩,⟨131744,1,166384⟩,⟨264,2,204⟩,⟨124951,1,190012⟩]
def c858 : List Block := [⟨704,1,27072⟩,⟨136224,1,167728⟩,⟨264,2,204⟩,⟨124951,1,190012⟩]
def c859 : List Block := [⟨131072,2,163840⟩,⟨320,2,24768⟩,⟨5152,1,3888⟩,⟨648,1,2508⟩,⟨124951,1,190012⟩]
def c860 : List Block := [⟨131392,2,188608⟩,⟨5152,1,3888⟩,⟨648,1,2508⟩,⟨124951,1,190012⟩]
def c861 : List Block := [⟨131072,2,163840⟩,⟨5472,1,28656⟩,⟨648,1,2508⟩,⟨124951,1,190012⟩]
def c862 : List Block := [⟨5184,1,28416⟩,⟨131360,2,164080⟩,⟨648,1,2508⟩,⟨124951,1,190012⟩]
def c863 : List Block := [⟨320,2,24768⟩,⟨136224,1,167728⟩,⟨648,1,2508⟩,⟨124951,1,190012⟩]
def covers := [c848,c849,c850,c851,c852,c853,c854,c855,c856,c857,c858,c859,c860,c861,c862,c863]
private def nodes : Array Node := #[.dual ⟨#[0,-1,-1,1,-1,1,1,0,0],0⟩,.dual ⟨#[0,0,0,0,-1,0,1,0,-1],8195⟩,.dual ⟨#[0,0,0,0,-1,0,1,-1,0],65539⟩,.dual ⟨#[0,-1,0,0,-1,1,1,0,-1],0⟩,.dual ⟨#[0,-1,0,0,-1,1,1,-1,0],0⟩,.palette #[0,0,0,1,0,2,3,4,5,4,3,0,3,0,0,0,0,6],.palette #[0,0,0,1,0,2,3,4,5,4,3,0,3,0,0,0,0,3],.palette #[0,0,0,1,0,2,3,4,5,4,2,0,2,0,0,0,0,6],.palette #[0,0,0,1,0,2,3,4,5,4,2,0,2,0,0,0,0,3],.palette #[0,0,0,1,0,2,3,4,5,4,3,0,3,0,0,0,0,2],.palette #[0,0,0,1,0,2,3,4,5,4,2,0,2,0,0,0,0,2],.palette #[0,0,0,1,0,2,2,3,2,3,2,0,2,0,0,0,0,4]]
private def rows : List (Job × Nat) := [((c848,(.cut 0)),0),((c849,(.cut 0)),1),((c850,(.cut 0)),2),((c851,(.cut 0)),3),((c852,(.cut 0)),4),((c853,(.cut 0)),5),((c854,(.cut 0)),6),((c855,(.cut 0)),7),((c856,(.cut 0)),8),((c857,(.cut 0)),9),((c858,(.cut 0)),10),((c859,(.cut 0)),7),((c860,(.cut 0)),8),((c861,(.cut 0)),11),((c862,(.cut 0)),9),((c863,(.cut 0)),10)]
private theorem checked : jobsCheck record.model nodes 4 rows=true := by decide +kernel
theorem rejects : Rejects record.model covers := rejects_shared checked (by decide +kernel)
end PolygonDissection.ExteriorPortWords.Search.HeavyB.U848To863
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyB.U848To863.rejects
