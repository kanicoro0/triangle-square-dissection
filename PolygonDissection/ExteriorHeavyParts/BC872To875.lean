import PolygonDissection.ExteriorHeavyParts.BData
namespace PolygonDissection.ExteriorPortWords.Search.HeavyB.C872To875
open OddDual
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def c872 : List Block := [⟨131360,2,164080⟩,⟨5128,1,3852⟩,⟨642,1,2499⟩,⟨125013,1,165439⟩]
def c873 : List Block := [⟨131072,2,163840⟩,⟨5416,1,4092⟩,⟨642,1,2499⟩,⟨125013,1,165439⟩]
def c874 : List Block := [⟨131072,2,163840⟩,⟨5152,1,3888⟩,⟨906,1,2319⟩,⟨125013,1,165439⟩]
def c875 : List Block := [⟨131072,2,163840⟩,⟨5184,1,28416⟩,⟨672,1,2544⟩,⟨125215,1,190192⟩]
def covers := [c872,c873,c874,c875]
private def nodes : Array Node := #[.palette #[0,1,2,3,0,4,5,6,7,6,8,9,8,5,5,5,5,10],.palette #[0,1,0,2,0,3,4,5,6,5,2,0,2,0,4,4,0,3],.palette #[0,1,2,3,0,4,0,5,6,5,7,8,7,0,0,0,0,4],.palette #[0,1,0,2,0,3,4,5,6,5,2,0,2,4,4,4,4,7],.palette #[0,1,2,3,0,4,5,6,7,6,8,9,8,10,5,5,10,11],.palette #[0,1,0,2,0,3,4,5,6,5,2,0,2,7,4,4,7,8],.palette #[0,1,2,3,0,4,5,6,7,6,8,9,8,0,5,5,0,4],.palette #[0,1,0,2,0,3,0,4,5,4,2,0,2,0,0,0,0,3],.palette #[0,1,0,2,0,2,3,4,5,4,5,6,5,3,3,3,3,7],.palette #[0,1,0,2,0,2,3,4,2,4,2,0,2,5,3,3,5,6],.palette #[0,1,0,2,0,2,3,4,2,4,2,0,2,3,3,3,3,5],.palette #[0,1,0,2,0,2,3,4,5,4,5,6,5,7,3,3,7,8],.palette #[0,1,0,2,0,2,3,4,5,4,2,0,2,3,3,3,3,6],.palette #[0,1,0,1,0,2,3,4,4,4,5,6,5,3,3,3,3,7],.palette #[0,1,0,1,0,2,3,4,4,4,2,0,2,5,3,3,5,6],.palette #[0,1,0,1,0,2,3,4,4,4,2,0,2,3,3,3,3,5],.palette #[0,1,0,1,0,2,3,4,4,4,5,6,5,7,3,3,7,8],.palette #[0,1,2,1,0,3,4,5,6,5,3,0,3,4,4,4,4,7],.palette #[0,0,0,0,0,1,2,3,4,3,2,5,2,5,5,5,5,6],.palette #[0,0,0,0,0,1,2,1,0,1,3,4,3,0,5,6,0,7],.palette #[0,0,0,0,0,1,2,3,4,3,5,6,5,0,0,0,0,7],.palette #[0,0,0,0,0,1,2,1,0,1,3,4,3,5,5,5,5,6],.palette #[0,0,0,0,0,1,2,3,4,3,5,6,5,7,0,0,7,8],.palette #[0,0,0,0,0,1,2,1,0,1,2,0,2,3,0,0,3,4],.palette #[0,0,0,0,0,1,2,3,4,3,2,5,2,0,5,5,0,6],.dual ⟨#[0,0,-1,1,-1,0,1,0,-1],0⟩]
private def rows : List (Job × Nat) := [((c872,(.cut 1)),0),((c872,(.cut 11)),1),((c872,(.cut 13)),2),((c872,(.cut 3)),3),((c872,(.cut 5)),4),((c872,(.cut 7)),5),((c872,(.cut 9)),6),((c872,.anchor),7),((c872,.half),7),((c873,(.cut 1)),8),((c873,(.cut 11)),9),((c873,(.cut 13)),8),((c873,(.cut 3)),10),((c873,(.cut 5)),11),((c873,(.cut 7)),9),((c873,(.cut 9)),11),((c873,.anchor),12),((c873,.half),10),((c874,(.cut 1)),13),((c874,(.cut 11)),14),((c874,(.cut 13)),13),((c874,(.cut 3)),15),((c874,(.cut 5)),16),((c874,(.cut 7)),14),((c874,(.cut 9)),16),((c874,.anchor),17),((c874,.half),15),((c875,(.cut 1)),18),((c875,(.cut 11)),19),((c875,(.cut 13)),20),((c875,(.cut 3)),21),((c875,(.cut 5)),22),((c875,(.cut 7)),23),((c875,(.cut 9)),24),((c875,.anchor),25),((c875,.half),25)]
private theorem checked : jobsCheck record.model nodes 4 rows=true := by decide +kernel
theorem rejects : Rejects record.model covers := rejects_jobs checked (by decide +kernel)
end PolygonDissection.ExteriorPortWords.Search.HeavyB.C872To875
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyB.C872To875.rejects
