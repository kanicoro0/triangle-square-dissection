import PolygonDissection.ExteriorHeavyParts.S2P2L14Data
import PolygonDissection.ExteriorAllBans
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS2P2L14.C0To15
open OddDual
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def c0 : List Block := [⟨24928,2,176368⟩,⟨5128,1,3852⟩,⟨642,1,14787⟩,⟨2069,1,165439⟩]
def c1 : List Block := [⟨5152,1,3888⟩,⟨24904,2,176332⟩,⟨642,1,14787⟩,⟨2069,1,165439⟩]
def c2 : List Block := [⟨16384,2,20480⟩,⟨12840,1,200124⟩,⟨1474,1,121731⟩,⟨2069,1,165439⟩]
def c3 : List Block := [⟨16384,2,20480⟩,⟨9384,1,199548⟩,⟨4930,1,122179⟩,⟨2069,1,165439⟩]
def c4 : List Block := [⟨24928,2,176368⟩,⟨648,1,2508⟩,⟨5122,1,16131⟩,⟨2069,1,165439⟩]
def c5 : List Block := [⟨672,1,2544⟩,⟨24904,2,176332⟩,⟨5122,1,16131⟩,⟨2069,1,165439⟩]
def c6 : List Block := [⟨16384,2,20480⟩,⟨5152,1,3888⟩,⟨648,1,2508⟩,⟨8514,2,184515⟩,⟨2069,1,165439⟩]
def c7 : List Block := [⟨21536,1,24368⟩,⟨648,1,2508⟩,⟨8514,2,184515⟩,⟨2069,1,165439⟩]
def c8 : List Block := [⟨16384,2,20480⟩,⟨672,1,2544⟩,⟨5128,1,3852⟩,⟨8514,2,184515⟩,⟨2069,1,165439⟩]
def c9 : List Block := [⟨17056,1,23024⟩,⟨5128,1,3852⟩,⟨8514,2,184515⟩,⟨2069,1,165439⟩]
def c10 : List Block := [⟨5152,1,3888⟩,⟨17032,1,22988⟩,⟨8514,2,184515⟩,⟨2069,1,165439⟩]
def c11 : List Block := [⟨672,1,2544⟩,⟨21512,1,24332⟩,⟨8514,2,184515⟩,⟨2069,1,165439⟩]
def c12 : List Block := [⟨16384,2,20480⟩,⟨5152,1,3888⟩,⟨9162,1,186639⟩,⟨2069,1,165439⟩]
def c13 : List Block := [⟨16384,2,20480⟩,⟨5128,1,3852⟩,⟨9186,1,186675⟩,⟨2069,1,165439⟩]
def c14 : List Block := [⟨16384,2,20480⟩,⟨4520,1,99516⟩,⟨9794,1,217731⟩,⟨2069,1,165439⟩]
def c15 : List Block := [⟨16384,2,20480⟩,⟨1832,1,98940⟩,⟨12482,1,218179⟩,⟨2069,1,165439⟩]
def covers := [c0,c1,c2,c3,c4,c5,c6,c7,c8,c9,c10,c11,c12,c13,c14,c15]
private def nodes : Array Node := #[.dual ⟨#[0,0,0,0,0,0,0,0,0],1⟩,.dual ⟨#[0,0,0,0,0,0,0,-1,0],64⟩,.dual ⟨#[0,0,0,0,0,0,0,-1,0],128⟩,.palette #[0,1,0,2,0,3,3,4,3,4,1,0,1,3,3],.palette #[0,1,0,2,0,3,2,4,2,4,1,0,1,2,2],.palette #[0,1,0,2,0,3,1,4,1,4,3,0,3,1,5],.palette #[0,1,0,2,0,3,1,4,1,4,2,0,2,1,5],.palette #[0,1,0,2,0,3,1,4,1,4,2,0,2,1,4],.palette #[0,1,0,2,0,3,1,4,1,4,3,0,3,1,4],.dual ⟨#[0,0,-1,0,-1,1,1,-1,0],0⟩,.dual ⟨#[0,-1,0,0,-1,1,1,-1,0],0⟩,.dual ⟨#[0,0,0,0,0,0,0,0,0],128⟩,.dual ⟨#[0,0,0,0,0,0,0,0,0],64⟩]
private def rows : List (Job × Nat) := [((c0,(.cut 0)),0),((c1,(.cut 0)),0),((c2,(.cut 0)),1),((c3,(.cut 0)),2),((c4,(.cut 0)),3),((c5,(.cut 0)),4),((c6,(.cut 0)),5),((c7,(.cut 0)),5),((c8,(.cut 0)),6),((c9,(.cut 0)),7),((c10,(.cut 0)),8),((c11,(.cut 0)),6),((c12,(.cut 0)),9),((c13,(.cut 0)),10),((c14,(.cut 0)),11),((c15,(.cut 0)),12)]
private theorem checked : jobsCheck record.model nodes 4 rows=true := by decide +kernel
theorem rejects : Rejects record.model covers := rejects_shared checked (by decide +kernel)
end PolygonDissection.ExteriorPortWords.Search.HeavyS2P2L14.C0To15
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS2P2L14.C0To15.rejects
