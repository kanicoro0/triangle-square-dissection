import PolygonDissection.ExteriorHeavyParts.BData
import PolygonDissection.ExteriorAllBans
namespace PolygonDissection.ExteriorPortWords.Search.HeavyB.U720To727
open OddDual
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def c720 : List Block := [⟨320,2,24768⟩,⟨189096,1,125436⟩,⟨5122,1,3843⟩,⟨67605,1,99903⟩]
def c721 : List Block := [⟨172096,2,110592⟩,⟨17056,1,14832⟩,⟨5386,1,4047⟩,⟨67605,1,99903⟩]
def c722 : List Block := [⟨32768,2,20480⟩,⟨156384,1,121328⟩,⟨5386,1,4047⟩,⟨67605,1,99903⟩]
def c723 : List Block := [⟨704,1,27072⟩,⟨188448,2,122928⟩,⟨5386,1,4047⟩,⟨67605,1,99903⟩]
def c724 : List Block := [⟨32768,2,20480⟩,⟨152416,1,187760⟩,⟨9354,1,199503⟩,⟨67605,1,99903⟩]
def c725 : List Block := [⟨168480,1,187824⟩,⟨16648,2,12492⟩,⟨9410,1,224067⟩,⟨67605,1,99903⟩]
def c726 : List Block := [⟨32768,2,20480⟩,⟨151744,1,185408⟩,⟨10026,1,197247⟩,⟨67605,1,99903⟩]
def c727 : List Block := [⟨135744,1,191872⟩,⟨42152,1,220028⟩,⟨16642,2,12483⟩,⟨67605,1,99903⟩]
def covers := [c720,c721,c722,c723,c724,c725,c726,c727]
private def nodes : Array Node := #[.palette #[0,1,2,3,2,4,5,5,6,7,5,8,7,5,6,7,8,7],.palette #[0,1,0,2,0,3,4,1,5,3,1,0,3,1,6,7,0,3],.palette #[0,1,0,2,0,3,1,4,5,6,4,7,6,1,8,3,0,3],.palette #[0,1,0,2,0,3,4,1,5,3,1,0,3,4,6,7,8,7],.palette #[0,1,2,3,2,4,5,6,7,8,6,9,8,6,10,11,9,8],.palette #[0,1,0,2,0,3,1,1,4,3,1,0,3,5,4,3,6,7],.palette #[0,1,0,2,0,3,4,4,5,6,4,7,6,1,5,6,0,3],.dual ⟨#[-1,0,1,1,-1,1,-1,-1,-1],64⟩,.dual ⟨#[0,0,0,0,0,0,0,0,0],4⟩,.palette #[0,1,0,2,0,2,3,4,5,3,4,6,3,4,5,4,6,3],.palette #[0,1,0,2,0,2,3,2,4,5,2,0,5,2,6,7,0,5],.palette #[0,1,0,2,0,2,3,4,5,6,4,7,6,2,8,2,0,3],.palette #[0,1,0,2,0,2,3,2,4,5,2,0,5,6,7,6,8,3],.palette #[0,1,0,2,0,2,3,4,5,6,4,7,6,4,8,9,7,6],.palette #[0,1,0,2,0,2,3,2,4,3,2,0,3,5,4,2,6,7],.palette #[0,1,0,2,0,2,3,4,5,3,4,6,3,2,5,4,0,7],.dual ⟨#[0,-1,1,1,-1,1,-1,-1,-1],66092⟩,.dual ⟨#[0,0,0,0,0,0,0,0,0],1⟩,.dual ⟨#[-1,0,0,0,-1,1,1,0,0],0⟩,.palette #[0,1,0,1,0,2,3,4,1,4,1,0,1,3,5,3,6,3],.palette #[0,1,0,1,0,2,2,3,1,3,1,0,1,2,2,4,0,2],.palette #[0,1,0,1,0,2,3,4,1,4,1,0,1,2,2,2,0,2],.dual ⟨#[0,0,0,0,0,0,0,-1,0],128⟩,.dual ⟨#[0,0,0,-1,1,1,-1,-1,-1],512⟩]
private def rows : List (Job × Nat) := [((c725,(.cut 1)),0),((c725,(.cut 11)),1),((c725,(.cut 13)),2),((c725,(.cut 3)),3),((c725,(.cut 5)),4),((c725,(.cut 7)),5),((c725,(.cut 9)),6),((c725,.anchor),7),((c725,.half),8),((c727,(.cut 1)),9),((c727,(.cut 11)),10),((c727,(.cut 13)),11),((c727,(.cut 3)),12),((c727,(.cut 5)),13),((c727,(.cut 7)),14),((c727,(.cut 9)),15),((c727,.anchor),16),((c727,.half),17),((c720,(.cut 0)),18),((c721,(.cut 0)),19),((c722,(.cut 0)),20),((c723,(.cut 0)),21),((c724,(.cut 0)),22),((c726,(.cut 0)),23)]
private theorem checked : jobsCheck record.model nodes 4 rows=true := by decide +kernel
theorem rejects : Rejects record.model covers := rejects_shared checked (by decide +kernel)
end PolygonDissection.ExteriorPortWords.Search.HeavyB.U720To727
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyB.U720To727.rejects
