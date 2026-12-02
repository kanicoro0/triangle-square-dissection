import PolygonDissection.ExteriorHeavyParts.S2P0L183Data
import PolygonDissection.ExteriorAllBans
import PolygonDissection.ExteriorPartitionRows
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS2P0L183.T92To93
open OddDual
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def c92 : List Block := [⟨108885,1,26367⟩]
def c93 : List Block := [⟨123221,1,255⟩]
def covers := [c92,c93]
private def nodes : Array Node := #[.dual ⟨#[0,0,0,0,-1,0,1,1],8192⟩,.palette #[8,12,8,12,8,12,6,12,8,12,12,12,12,16,16,16,16]]
private def rows : List (Job × Nat) := [((c92,(.cut 0)),0),((c93,(.cut 0)),1)]
private theorem checked : jobsCheck record.model nodes 4 rows=true := by decide +kernel
theorem rejects : Rejects record.model covers := rejects_shared checked (by decide +kernel)
def t92 : RejectedPartition record.model := ⟨c92,rejects _ (by decide +kernel)⟩
def t93 : RejectedPartition record.model := ⟨c93,rejects _ (by decide +kernel)⟩
end PolygonDissection.ExteriorPortWords.Search.HeavyS2P0L183.T92To93
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS2P0L183.T92To93.rejects
