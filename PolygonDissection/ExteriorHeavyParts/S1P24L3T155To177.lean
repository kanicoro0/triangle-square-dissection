import PolygonDissection.ExteriorHeavyParts.S1P24L3Data
import PolygonDissection.ExteriorAllBans
import PolygonDissection.ExteriorPartitionRows
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS1P24L3.T155To177
open OddDual
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def c155 : List Block := [⟨976,1,4728⟩,⟨10283,1,44158⟩,⟨16384,2,40960⟩]
def c156 : List Block := [⟨1154,1,5763⟩,⟨2089,1,27773⟩,⟨8468,2,49566⟩]
def c157 : List Block := [⟨1154,1,5763⟩,⟨2089,1,27773⟩,⟨8516,2,49638⟩]
def c158 : List Block := [⟨1154,1,5763⟩,⟨8208,2,49176⟩,⟨18733,1,52731⟩]
def c159 : List Block := [⟨1154,1,5763⟩,⟨8256,2,49248⟩,⟨18733,1,52731⟩]
def c162 : List Block := [⟨1168,1,5784⟩,⟨8194,2,49155⟩,⟨18733,1,52731⟩]
def c163 : List Block := [⟨1168,1,5784⟩,⟨10543,1,44536⟩,⟨16384,2,40960⟩]
def c164 : List Block := [⟨2089,1,27773⟩,⟨5136,1,7704⟩,⟨16642,2,41347⟩]
def c165 : List Block := [⟨2089,1,27773⟩,⟨5136,1,7704⟩,⟨24838,2,24965⟩]
def c166 : List Block := [⟨2089,1,27773⟩,⟨8194,2,49155⟩,⟨17028,1,45958⟩]
def c167 : List Block := [⟨2089,1,27773⟩,⟨8194,2,49155⟩,⟨17300,1,45598⟩]
def c168 : List Block := [⟨2089,1,27773⟩,⟨8194,2,49155⟩,⟨17348,1,45670⟩]
def c173 : List Block := [⟨2089,1,27773⟩,⟨8852,1,54174⟩,⟨16642,2,41347⟩]
def c174 : List Block := [⟨2089,1,27773⟩,⟨9424,1,55032⟩,⟨16642,2,41347⟩]
def c176 : List Block := [⟨2361,1,28133⟩,⟨8194,2,49155⟩,⟨17028,1,45958⟩]
def c177 : List Block := [⟨2361,1,28133⟩,⟨8194,2,49155⟩,⟨17540,1,46726⟩]
def covers := [c155,c156,c157,c158,c159,c162,c163,c164,c165,c166,c167,c168,c173,c174,c176,c177]
private def nodes : Array Node := #[.palette #[13,13,12,13,6,13,6,9,9,9,12,13,12,13,14],.dual ⟨#[1,1,-1,-1,-1,-1,1,-1],0⟩,.dual ⟨#[1,-1,1,-1,-1,-1,1,-1],0⟩,.pivot 11 [(⟨3,11,false⟩,1),(⟨4,11,true⟩,1),(⟨5,11,false⟩,2),(⟨6,11,true⟩,2)],.dual ⟨#[0,0,0,0,0,0,0,0],28⟩,.dual ⟨#[0,0,0,0,0,0,0,0],512⟩,.dual ⟨#[0,0,0,0,0,0,0,0],100⟩,.dual ⟨#[1,-1,0,0,-1,1,-1,-1],0⟩,.palette #[0,1,2,0,1,0,3,4,5,4,1,0,1,1,2],.pivot 1 [(⟨1,9,true⟩,7),(⟨1,12,false⟩,7),(⟨1,15,true⟩,8)],.dual ⟨#[1,-1,0,0,-1,0,1,-1],2⟩,.dual ⟨#[1,0,-1,0,-1,0,1,-1],2⟩,.dual ⟨#[0,-1,0,0,-1,1,1,0],0⟩,.dual ⟨#[0,0,0,0,0,0,0,0],7⟩,.dual ⟨#[0,-1,-1,1,-1,1,1,0],0⟩,.dual ⟨#[0,-1,-1,1,-1,1,1,-1],0⟩,.palette #[11,13,14,11,12,11,12,9,12,9,12,11,12,13,14],.palette #[11,13,14,11,14,11,12,9,9,9,12,11,12,13,14],.palette #[11,13,14,11,12,11,14,9,9,9,12,11,12,13,14],.pivot 10 [(⟨3,10,true⟩,1),(⟨4,10,false⟩,1),(⟨5,10,true⟩,2),(⟨6,10,false⟩,2)],.dual ⟨#[0,0,-1,0,-1,1,1,0],0⟩,.dual ⟨#[-1,0,-1,1,-1,1,1,-1],0⟩,.palette #[0,1,2,0,0,0,3,4,0,3,4,0,3,1,2],.pivot 10 [(⟨2,10,false⟩,21),(⟨7,10,false⟩,22)]]
private def rows : List (Job × Nat) := [((c155,(.cut 0)),0),((c156,(.cut 1)),3),((c156,(.cut 3)),4),((c156,(.cut 5)),3),((c156,.anchor),5),((c156,.half),2),((c157,(.cut 1)),3),((c157,(.cut 3)),6),((c157,(.cut 5)),3),((c157,.anchor),5),((c157,.half),1),((c158,(.cut 1)),9),((c158,(.cut 3)),4),((c158,(.cut 5)),9),((c158,.anchor),5),((c158,.half),10),((c159,(.cut 1)),9),((c159,(.cut 3)),6),((c159,(.cut 5)),9),((c159,.anchor),5),((c159,.half),11),((c162,(.cut 1)),12),((c162,(.cut 3)),13),((c162,(.cut 5)),12),((c162,.anchor),5),((c162,.half),14),((c163,(.cut 1)),12),((c163,(.cut 3)),13),((c163,(.cut 5)),12),((c163,.anchor),5),((c163,.half),15),((c164,(.cut 0)),12),((c165,(.cut 0)),12),((c166,(.cut 0)),16),((c167,(.cut 0)),17),((c168,(.cut 0)),18),((c173,(.cut 0)),10),((c174,(.cut 0)),19),((c176,(.cut 1)),3),((c176,(.cut 3)),9),((c176,(.cut 5)),3),((c176,.anchor),12),((c176,.half),20),((c177,(.cut 1)),9),((c177,(.cut 3)),9),((c177,(.cut 5)),23),((c177,.anchor),5),((c177,.half),23)]
private theorem checked : jobsCheck record.model nodes 4 rows=true := by decide +kernel
theorem rejects : Rejects record.model covers := rejects_shared checked (by decide +kernel)
def t155 : RejectedPartition record.model := ⟨c155,rejects _ (by decide +kernel)⟩
def t156 : RejectedPartition record.model := ⟨c156,rejects _ (by decide +kernel)⟩
def t157 : RejectedPartition record.model := ⟨c157,rejects _ (by decide +kernel)⟩
def t158 : RejectedPartition record.model := ⟨c158,rejects _ (by decide +kernel)⟩
def t159 : RejectedPartition record.model := ⟨c159,rejects _ (by decide +kernel)⟩
def t162 : RejectedPartition record.model := ⟨c162,rejects _ (by decide +kernel)⟩
def t163 : RejectedPartition record.model := ⟨c163,rejects _ (by decide +kernel)⟩
def t164 : RejectedPartition record.model := ⟨c164,rejects _ (by decide +kernel)⟩
def t165 : RejectedPartition record.model := ⟨c165,rejects _ (by decide +kernel)⟩
def t166 : RejectedPartition record.model := ⟨c166,rejects _ (by decide +kernel)⟩
def t167 : RejectedPartition record.model := ⟨c167,rejects _ (by decide +kernel)⟩
def t168 : RejectedPartition record.model := ⟨c168,rejects _ (by decide +kernel)⟩
def t173 : RejectedPartition record.model := ⟨c173,rejects _ (by decide +kernel)⟩
def t174 : RejectedPartition record.model := ⟨c174,rejects _ (by decide +kernel)⟩
def t176 : RejectedPartition record.model := ⟨c176,rejects _ (by decide +kernel)⟩
def t177 : RejectedPartition record.model := ⟨c177,rejects _ (by decide +kernel)⟩
end PolygonDissection.ExteriorPortWords.Search.HeavyS1P24L3.T155To177
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS1P24L3.T155To177.rejects
