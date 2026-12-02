import PolygonDissection.ExteriorHeavyParts.BData
import PolygonDissection.ExteriorAllBans
namespace PolygonDissection.ExteriorPortWords.Search.HeavyB.U816To831
open OddDual
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def c816 : List Block := [⟨131072,2,163840⟩,⟨37920,1,24368⟩,⟨648,1,2508⟩,⟨258,2,195⟩,⟨92245,1,185919⟩]
def c817 : List Block := [⟨32768,2,20480⟩,⟨136224,1,167728⟩,⟨648,1,2508⟩,⟨258,2,195⟩,⟨92245,1,185919⟩]
def c818 : List Block := [⟨168992,1,188208⟩,⟨648,1,2508⟩,⟨258,2,195⟩,⟨92245,1,185919⟩]
def c819 : List Block := [⟨131072,2,163840⟩,⟨33440,1,23024⟩,⟨5128,1,3852⟩,⟨258,2,195⟩,⟨92245,1,185919⟩]
def c820 : List Block := [⟨32768,2,20480⟩,⟨131744,1,166384⟩,⟨5128,1,3852⟩,⟨258,2,195⟩,⟨92245,1,185919⟩]
def c821 : List Block := [⟨164512,1,186864⟩,⟨5128,1,3852⟩,⟨258,2,195⟩,⟨92245,1,185919⟩]
def c822 : List Block := [⟨136224,1,167728⟩,⟨33416,1,22988⟩,⟨258,2,195⟩,⟨92245,1,185919⟩]
def c823 : List Block := [⟨131744,1,166384⟩,⟨37896,1,24332⟩,⟨258,2,195⟩,⟨92245,1,185919⟩]
def c824 : List Block := [⟨131072,2,163840⟩,⟨33056,2,20720⟩,⟨5128,1,3852⟩,⟨642,1,2499⟩,⟨92245,1,185919⟩]
def c825 : List Block := [⟨32768,2,20480⟩,⟨131360,2,164080⟩,⟨5128,1,3852⟩,⟨642,1,2499⟩,⟨92245,1,185919⟩]
def c826 : List Block := [⟨164128,2,184560⟩,⟨5128,1,3852⟩,⟨642,1,2499⟩,⟨92245,1,185919⟩]
def c827 : List Block := [⟨131072,2,163840⟩,⟨32768,2,20480⟩,⟨5416,1,4092⟩,⟨642,1,2499⟩,⟨92245,1,185919⟩]
def c828 : List Block := [⟨163840,2,184320⟩,⟨5416,1,4092⟩,⟨642,1,2499⟩,⟨92245,1,185919⟩]
def c829 : List Block := [⟨136224,1,167728⟩,⟨33032,2,20684⟩,⟨642,1,2499⟩,⟨92245,1,185919⟩]
def c830 : List Block := [⟨131360,2,164080⟩,⟨37896,1,24332⟩,⟨642,1,2499⟩,⟨92245,1,185919⟩]
def c831 : List Block := [⟨131072,2,163840⟩,⟨38184,1,24572⟩,⟨642,1,2499⟩,⟨92245,1,185919⟩]
def covers := [c816,c817,c818,c819,c820,c821,c822,c823,c824,c825,c826,c827,c828,c829,c830,c831]
private def nodes : Array Node := #[.palette #[0,1,0,2,0,3,0,4,5,4,3,0,3,0,0,3,0,6],.palette #[0,1,0,2,0,3,0,4,5,4,3,0,3,0,0,6,0,3],.palette #[0,1,0,2,0,3,0,4,5,4,3,0,3,0,0,3,0,3],.palette #[0,1,0,2,0,3,0,4,5,4,2,0,2,0,0,3,0,6],.palette #[0,1,0,2,0,3,0,4,5,4,2,0,2,0,0,6,0,3],.palette #[0,1,0,2,0,3,0,4,5,4,2,0,2,0,0,3,0,3],.palette #[0,1,0,2,0,3,0,4,5,4,3,0,3,0,0,2,0,3],.palette #[0,1,0,2,0,3,0,4,5,4,2,0,2,0,0,2,0,3],.palette #[0,1,0,2,0,2,3,4,2,4,2,0,2,3,3,5,3,6],.palette #[0,1,0,2,0,2,3,4,2,4,2,0,2,3,3,5,3,5],.palette #[0,1,0,2,0,2,0,3,2,3,2,0,2,0,0,2,0,4]]
private def rows : List (Job × Nat) := [((c816,(.cut 0)),0),((c817,(.cut 0)),1),((c818,(.cut 0)),2),((c819,(.cut 0)),3),((c820,(.cut 0)),4),((c821,(.cut 0)),5),((c822,(.cut 0)),6),((c823,(.cut 0)),7),((c824,(.cut 0)),3),((c825,(.cut 0)),4),((c826,(.cut 0)),5),((c827,(.cut 0)),8),((c828,(.cut 0)),9),((c829,(.cut 0)),6),((c830,(.cut 0)),7),((c831,(.cut 0)),10)]
private theorem checked : jobsCheck record.model nodes 4 rows=true := by decide +kernel
theorem rejects : Rejects record.model covers := rejects_shared checked (by decide +kernel)
end PolygonDissection.ExteriorPortWords.Search.HeavyB.U816To831
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyB.U816To831.rejects
