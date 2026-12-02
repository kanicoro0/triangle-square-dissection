import PolygonDissection.ExteriorHeavyParts.S2P1L2Data
import PolygonDissection.ExteriorAllBans
import PolygonDissection.ExteriorPartitionRows
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS2P1L2.T163To184
open OddDual
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def c163 : List Block := [⟨320,2,123072⟩,⟨26647,1,210492⟩,⟨33416,1,186828⟩]
def c164 : List Block := [⟨320,2,123072⟩,⟨26647,1,210492⟩,⟨37896,1,188172⟩]
def c166 : List Block := [⟨642,1,14787⟩,⟨2080,2,1584⟩,⟨24597,1,196671⟩]
def c167 : List Block := [⟨642,1,14787⟩,⟨8224,2,196656⟩,⟨18453,1,1599⟩]
def c168 : List Block := [⟨642,1,14787⟩,⟨8520,2,176332⟩,⟨18453,1,1599⟩]
def c169 : List Block := [⟨642,1,14787⟩,⟨8520,2,176332⟩,⟨51221,1,165439⟩]
def c171 : List Block := [⟨642,1,14787⟩,⟨18453,1,1599⟩,⟨41288,2,12492⟩]
def c172 : List Block := [⟨642,1,14787⟩,⟨24597,1,196671⟩,⟨35144,2,210636⟩]
def c174 : List Block := [⟨672,1,2544⟩,⟨8194,2,208899⟩,⟨18453,1,1599⟩]
def c176 : List Block := [⟨672,1,2544⟩,⟨8256,2,221184⟩,⟨18453,1,1599⟩]
def c177 : List Block := [⟨672,1,2544⟩,⟨8458,2,188623⟩,⟨18453,1,1599⟩]
def c178 : List Block := [⟨672,1,2544⟩,⟨8458,2,188623⟩,⟨51221,1,165439⟩]
def c180 : List Block := [⟨672,1,2544⟩,⟨18453,1,1599⟩,⟨32768,2,163840⟩]
def c181 : List Block := [⟨672,1,2544⟩,⟨18453,1,1599⟩,⟨41226,2,24783⟩]
def c182 : List Block := [⟨672,1,2544⟩,⟨24597,1,196671⟩,⟨35082,2,222927⟩]
def c184 : List Block := [⟨930,1,112947⟩,⟨8200,2,217100⟩,⟨18453,1,1599⟩]
def covers := [c163,c164,c166,c167,c168,c169,c171,c172,c174,c176,c177,c178,c180,c181,c182,c184]
private def nodes : Array Node := #[.dual ⟨#[0,0,0,0,0,0,0,0,0],4⟩,.dual ⟨#[1,-1,0,1,-1,0,-1,-1,-1],0⟩,.dual ⟨#[-1,1,0,1,-1,0,-1,-1,-1],0⟩,.pivot 15 [(⟨0,15,false⟩,1),(⟨1,15,true⟩,1),(⟨2,15,false⟩,2),(⟨3,15,true⟩,2)],.pivot 13 [(⟨8,13,true⟩,3),(⟨11,13,false⟩,3)],.dual ⟨#[0,0,0,0,0,0,0,-1,-1],8192⟩,.dual ⟨#[0,0,0,0,0,0,0,0,0],65587⟩,.dual ⟨#[-1,0,0,1,0,0,0,0,0],0⟩,.dual ⟨#[0,0,-1,0,-1,1,1,0,0],0⟩,.dual ⟨#[0,0,0,0,0,0,0,0,0],16⟩,.dual ⟨#[0,0,0,0,0,0,0,0,0],524⟩]
private def rows : List (Job × Nat) := [((c163,(.cut 1)),0),((c163,(.cut 11)),4),((c163,(.cut 13)),5),((c163,(.cut 3)),0),((c163,(.cut 5)),0),((c163,(.cut 7)),0),((c163,(.cut 9)),6),((c163,.anchor),7),((c163,.half),8),((c164,(.cut 1)),0),((c164,(.cut 11)),6),((c164,(.cut 13)),5),((c164,(.cut 3)),5),((c164,(.cut 5)),0),((c164,(.cut 7)),6),((c164,(.cut 9)),6),((c164,.anchor),7),((c164,.half),9),((c166,(.cut 0)),7),((c167,(.cut 0)),7),((c168,(.cut 0)),7),((c169,(.cut 0)),7),((c171,(.cut 0)),7),((c172,(.cut 0)),7),((c174,(.cut 0)),9),((c176,(.cut 0)),9),((c177,(.cut 0)),9),((c178,(.cut 0)),9),((c180,(.cut 0)),9),((c181,(.cut 0)),9),((c182,(.cut 0)),9),((c184,(.cut 0)),10)]
private theorem checked : jobsCheck record.model nodes 4 rows=true := by decide +kernel
theorem rejects : Rejects record.model covers := rejects_shared checked (by decide +kernel)
def t163 : RejectedPartition record.model := ⟨c163,rejects _ (by decide +kernel)⟩
def t164 : RejectedPartition record.model := ⟨c164,rejects _ (by decide +kernel)⟩
def t166 : RejectedPartition record.model := ⟨c166,rejects _ (by decide +kernel)⟩
def t167 : RejectedPartition record.model := ⟨c167,rejects _ (by decide +kernel)⟩
def t168 : RejectedPartition record.model := ⟨c168,rejects _ (by decide +kernel)⟩
def t169 : RejectedPartition record.model := ⟨c169,rejects _ (by decide +kernel)⟩
def t171 : RejectedPartition record.model := ⟨c171,rejects _ (by decide +kernel)⟩
def t172 : RejectedPartition record.model := ⟨c172,rejects _ (by decide +kernel)⟩
def t174 : RejectedPartition record.model := ⟨c174,rejects _ (by decide +kernel)⟩
def t176 : RejectedPartition record.model := ⟨c176,rejects _ (by decide +kernel)⟩
def t177 : RejectedPartition record.model := ⟨c177,rejects _ (by decide +kernel)⟩
def t178 : RejectedPartition record.model := ⟨c178,rejects _ (by decide +kernel)⟩
def t180 : RejectedPartition record.model := ⟨c180,rejects _ (by decide +kernel)⟩
def t181 : RejectedPartition record.model := ⟨c181,rejects _ (by decide +kernel)⟩
def t182 : RejectedPartition record.model := ⟨c182,rejects _ (by decide +kernel)⟩
def t184 : RejectedPartition record.model := ⟨c184,rejects _ (by decide +kernel)⟩
end PolygonDissection.ExteriorPortWords.Search.HeavyS2P1L2.T163To184
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS2P1L2.T163To184.rejects
