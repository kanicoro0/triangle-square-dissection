import PolygonDissection.ExteriorReplayParts.Run1P3L2.Data
import PolygonDissection.ExteriorOddCensus

namespace PolygonDissection.ExteriorPortWords.Search.Run1P3L2
set_option maxRecDepth 100000
set_option maxHeartbeats 0

open WeightMasks
set_option maxRecDepth 100000
set_option maxHeartbeats 0

def table : Array (Array (Nat × Nat)) := #[#[(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0)],#[(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0)],#[(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0)],#[(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0)],#[(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0)],#[(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0)],#[(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0)],#[(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0)],#[(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0)],#[(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0)],#[(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0)],#[(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0)],#[(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0)],#[(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0)],#[(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0)],#[(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0)]]
def rows0 : List (List Block) := [[⟨32768,2,40960⟩,⟨10272,1,7728⟩,⟨4104,2,3084⟩,⟨1154,1,4931⟩,⟨17237,1,41343⟩],[⟨43040,1,48688⟩,⟨4104,2,3084⟩,⟨1154,1,4931⟩,⟨17237,1,41343⟩],[⟨32768,2,40960⟩,⟨4128,2,3120⟩,⟨10248,1,7692⟩,⟨1154,1,4931⟩,⟨17237,1,41343⟩],[⟨36896,2,44080⟩,⟨10248,1,7692⟩,⟨1154,1,4931⟩,⟨17237,1,41343⟩]]
def rows1 : List (List Block) := [[⟨32768,2,40960⟩,⟨14376,1,4668⟩,⟨1154,1,4931⟩,⟨17237,1,41343⟩],[⟨10272,1,7728⟩,⟨36872,2,44044⟩,⟨1154,1,4931⟩,⟨17237,1,41343⟩],[⟨4128,2,3120⟩,⟨43016,1,48652⟩,⟨1154,1,4931⟩,⟨17237,1,41343⟩],[⟨32768,2,40960⟩,⟨10272,1,7728⟩,⟨1160,1,4940⟩,⟨4098,2,3075⟩,⟨17237,1,41343⟩]]
def rows2 : List (List Block) := [[⟨43040,1,48688⟩,⟨1160,1,4940⟩,⟨4098,2,3075⟩,⟨17237,1,41343⟩],[⟨32768,2,40960⟩,⟨1184,1,4976⟩,⟨10248,1,7692⟩,⟨4098,2,3075⟩,⟨17237,1,41343⟩],[⟨33952,1,45936⟩,⟨10248,1,7692⟩,⟨4098,2,3075⟩,⟨17237,1,41343⟩],[⟨10272,1,7728⟩,⟨33928,1,45900⟩,⟨4098,2,3075⟩,⟨17237,1,41343⟩]]
def rows3 : List (List Block) := [[⟨1184,1,4976⟩,⟨43016,1,48652⟩,⟨4098,2,3075⟩,⟨17237,1,41343⟩],[⟨32768,2,40960⟩,⟨10272,1,7728⟩,⟨5258,1,8015⟩,⟨17237,1,41343⟩],[⟨32768,2,40960⟩,⟨10248,1,7692⟩,⟨5282,1,8051⟩,⟨17237,1,41343⟩],[⟨32768,2,40960⟩,⟨4128,2,3120⟩,⟨1160,1,4940⟩,⟨10242,1,7683⟩,⟨17237,1,41343⟩]]
def rows4 : List (List Block) := [[⟨36896,2,44080⟩,⟨1160,1,4940⟩,⟨10242,1,7683⟩,⟨17237,1,41343⟩],[⟨32768,2,40960⟩,⟨1184,1,4976⟩,⟨4104,2,3084⟩,⟨10242,1,7683⟩,⟨17237,1,41343⟩],[⟨33952,1,45936⟩,⟨4104,2,3084⟩,⟨10242,1,7683⟩,⟨17237,1,41343⟩],[⟨32768,2,40960⟩,⟨5288,1,8060⟩,⟨10242,1,7683⟩,⟨17237,1,41343⟩]]
def rows5 : List (List Block) := [[⟨4128,2,3120⟩,⟨33928,1,45900⟩,⟨10242,1,7683⟩,⟨17237,1,41343⟩],[⟨1184,1,4976⟩,⟨36872,2,44044⟩,⟨10242,1,7683⟩,⟨17237,1,41343⟩],[⟨32768,2,40960⟩,⟨1184,1,4976⟩,⟨14346,1,4623⟩,⟨17237,1,41343⟩],[⟨32768,2,40960⟩,⟨1160,1,4940⟩,⟨14370,1,4659⟩,⟨17237,1,41343⟩]]
def rows6 : List (List Block) := [[⟨10272,1,7728⟩,⟨4104,2,3084⟩,⟨33922,1,45891⟩,⟨17237,1,41343⟩],[⟨4128,2,3120⟩,⟨10248,1,7692⟩,⟨33922,1,45891⟩,⟨17237,1,41343⟩],[⟨10272,1,7728⟩,⟨1160,1,4940⟩,⟨36866,2,44035⟩,⟨17237,1,41343⟩],[⟨1184,1,4976⟩,⟨10248,1,7692⟩,⟨36866,2,44035⟩,⟨17237,1,41343⟩]]
def rows7 : List (List Block) := [[⟨4128,2,3120⟩,⟨1160,1,4940⟩,⟨43010,1,48643⟩,⟨17237,1,41343⟩],[⟨1184,1,4976⟩,⟨4104,2,3084⟩,⟨43010,1,48643⟩,⟨17237,1,41343⟩],[⟨34976,1,46704⟩,⟨9224,1,6924⟩,⟨258,2,24771⟩,⟨21077,1,52671⟩],[⟨33952,1,45936⟩,⟨10248,1,7692⟩,⟨258,2,24771⟩,⟨21077,1,52671⟩]]
def rows8 : List (List Block) := [[⟨10272,1,7728⟩,⟨33928,1,45900⟩,⟨258,2,24771⟩,⟨21077,1,52671⟩],[⟨9248,1,6960⟩,⟨34952,1,46668⟩,⟨258,2,24771⟩,⟨21077,1,52671⟩],[⟨34976,1,46704⟩,⟨264,2,24780⟩,⟨9218,1,6915⟩,⟨21077,1,52671⟩],[⟨288,2,24816⟩,⟨34952,1,46668⟩,⟨9218,1,6915⟩,⟨21077,1,52671⟩]]
def rows9 : List (List Block) := [[⟨33952,1,45936⟩,⟨264,2,24780⟩,⟨10242,1,7683⟩,⟨21077,1,52671⟩],[⟨288,2,24816⟩,⟨33928,1,45900⟩,⟨10242,1,7683⟩,⟨21077,1,52671⟩],[⟨10272,1,7728⟩,⟨264,2,24780⟩,⟨33922,1,45891⟩,⟨21077,1,52671⟩],[⟨288,2,24816⟩,⟨10248,1,7692⟩,⟨33922,1,45891⟩,⟨21077,1,52671⟩]]
def rows10 : List (List Block) := [[⟨9248,1,6960⟩,⟨264,2,24780⟩,⟨34946,1,46659⟩,⟨21077,1,52671⟩],[⟨288,2,24816⟩,⟨9224,1,6924⟩,⟨34946,1,46659⟩,⟨21077,1,52671⟩],[⟨32768,2,40960⟩,⟨10272,1,7728⟩,⟨1160,1,4940⟩,⟨21335,1,44412⟩],[⟨32768,2,40960⟩,⟨9248,1,6960⟩,⟨2184,1,5708⟩,⟨21335,1,44412⟩]]
def rows11 : List (List Block) := [[⟨32768,2,40960⟩,⟨2208,1,5744⟩,⟨9224,1,6924⟩,⟨21335,1,44412⟩],[⟨32768,2,40960⟩,⟨1184,1,4976⟩,⟨10248,1,7692⟩,⟨21335,1,44412⟩],[⟨32768,2,40960⟩,⟨10272,1,7728⟩,⟨1154,1,4931⟩,⟨21341,1,44403⟩],[⟨32768,2,40960⟩,⟨9248,1,6960⟩,⟨2178,1,5699⟩,⟨21341,1,44403⟩]]
def rows12 : List (List Block) := [[⟨32768,2,40960⟩,⟨2208,1,5744⟩,⟨9218,1,6915⟩,⟨21341,1,44403⟩],[⟨32768,2,40960⟩,⟨1184,1,4976⟩,⟨10242,1,7683⟩,⟨21341,1,44403⟩],[⟨32768,2,40960⟩,⟨10248,1,7692⟩,⟨1154,1,4931⟩,⟨21365,1,44367⟩],[⟨32768,2,40960⟩,⟨9224,1,6924⟩,⟨2178,1,5699⟩,⟨21365,1,44367⟩]]
def rows13 : List (List Block) := [[⟨32768,2,40960⟩,⟨2184,1,5708⟩,⟨9218,1,6915⟩,⟨21365,1,44367⟩],[⟨32768,2,40960⟩,⟨1160,1,4940⟩,⟨10242,1,7683⟩,⟨21365,1,44367⟩],[⟨16416,2,49200⟩,⟨10248,1,7692⟩,⟨1154,1,4931⟩,⟨37717,1,52607⟩],[⟨10272,1,7728⟩,⟨16392,2,49164⟩,⟨1154,1,4931⟩,⟨37717,1,52607⟩]]
def rows14 : List (List Block) := [[⟨16416,2,49200⟩,⟨9224,1,6924⟩,⟨2178,1,5699⟩,⟨37717,1,52607⟩],[⟨9248,1,6960⟩,⟨16392,2,49164⟩,⟨2178,1,5699⟩,⟨37717,1,52607⟩],[⟨16416,2,49200⟩,⟨2184,1,5708⟩,⟨9218,1,6915⟩,⟨37717,1,52607⟩],[⟨2208,1,5744⟩,⟨16392,2,49164⟩,⟨9218,1,6915⟩,⟨37717,1,52607⟩]]
def rows15 : List (List Block) := [[⟨16416,2,49200⟩,⟨1160,1,4940⟩,⟨10242,1,7683⟩,⟨37717,1,52607⟩],[⟨1184,1,4976⟩,⟨16392,2,49164⟩,⟨10242,1,7683⟩,⟨37717,1,52607⟩],[⟨10272,1,7728⟩,⟨1160,1,4940⟩,⟨16386,2,49155⟩,⟨37717,1,52607⟩],[⟨9248,1,6960⟩,⟨2184,1,5708⟩,⟨16386,2,49155⟩,⟨37717,1,52607⟩]]
def rows16 : List (List Block) := [[⟨2208,1,5744⟩,⟨9224,1,6924⟩,⟨16386,2,49155⟩,⟨37717,1,52607⟩],[⟨1184,1,4976⟩,⟨10248,1,7692⟩,⟨16386,2,49155⟩,⟨37717,1,52607⟩],[⟨10272,1,7728⟩,⟨4104,2,3084⟩,⟨1154,1,4931⟩,⟨50005,1,383⟩],[⟨4128,2,3120⟩,⟨10248,1,7692⟩,⟨1154,1,4931⟩,⟨50005,1,383⟩]]
def rows17 : List (List Block) := [[⟨10272,1,7728⟩,⟨1160,1,4940⟩,⟨4098,2,3075⟩,⟨50005,1,383⟩],[⟨1184,1,4976⟩,⟨10248,1,7692⟩,⟨4098,2,3075⟩,⟨50005,1,383⟩],[⟨4128,2,3120⟩,⟨1160,1,4940⟩,⟨10242,1,7683⟩,⟨50005,1,383⟩],[⟨1184,1,4976⟩,⟨4104,2,3084⟩,⟨10242,1,7683⟩,⟨50005,1,383⟩]]
def census : List (List Block) := rows0 ++ rows1 ++ rows2 ++ rows3 ++ rows4 ++ rows5 ++ rows6 ++ rows7 ++ rows8 ++ rows9 ++ rows10 ++ rows11 ++ rows12 ++ rows13 ++ rows14 ++ rows15 ++ rows16 ++ rows17 ++ []


open WeightMasks
set_option maxRecDepth 100000
set_option maxHeartbeats 0

theorem covered : coversCheck record.model census=true := by decide +kernel


set_option maxRecDepth 100000
set_option maxHeartbeats 0

def odd0 : OddDual.Ready := ⟨⟨#[],4⟩,[(0,2),(1,2),(2,3),(2,4),(2,5),(2,6),(2,7),(2,8),(2,9),(2,10),(2,11),(2,12),(2,13),(2,14),(2,15)]⟩
def odd1 : OddDual.Ready := ⟨⟨#[],16⟩,[(0,4),(1,4),(2,4),(3,4),(4,5),(4,6),(4,7),(4,8),(4,9),(4,10),(4,11),(4,12),(4,13),(4,14),(4,15)]⟩
def odd2 : OddDual.Ready := ⟨⟨#[],1⟩,[(0,1),(0,2),(0,3),(0,4),(0,5),(0,6),(0,7),(0,8),(0,9),(0,10),(0,11),(0,12),(0,13),(0,14),(0,15)]⟩
def odd3 : OddDual.Ready := ⟨⟨#[-1,0,0,1,1,0,-1],0⟩,[(0,1),(0,2),(1,2),(0,3),(1,3),(0,4),(1,4),(0,5),(1,5),(0,10),(1,10),(0,11),(1,11),(0,12),(1,12),(2,12),(3,12),(4,12),(5,12),(10,12),(11,12),(0,13),(1,13),(12,13),(0,14),(1,14),(12,14),(0,15),(1,15),(12,15)]⟩
def odd4 : OddDual.Ready := ⟨⟨#[],8⟩,[(0,3),(1,3),(2,3),(3,4),(3,5),(3,6),(3,7),(3,8),(3,9),(3,10),(3,11),(3,12),(3,13),(3,14),(3,15)]⟩
def odd5 : OddDual.Ready := ⟨⟨#[],128⟩,[(0,7),(1,7),(2,7),(3,7),(4,7),(5,7),(6,7),(7,8),(7,9),(7,10),(7,11),(7,12),(7,13),(7,14),(7,15)]⟩
def odd6 : OddDual.Ready := ⟨⟨#[0,-1,0,1,1,0,-1],0⟩,[(0,2),(1,2),(0,3),(1,3),(2,3),(2,4),(3,4),(2,5),(3,5),(2,10),(3,10),(2,11),(3,11),(0,12),(1,12),(2,12),(3,12),(4,12),(5,12),(10,12),(11,12),(2,13),(3,13),(12,13),(2,14),(3,14),(12,14),(2,15),(3,15),(12,15)]⟩
def odd7 : OddDual.Ready := ⟨⟨#[0,0,-1,1,1,0,-1],0⟩,[(0,4),(1,4),(2,4),(3,4),(0,5),(1,5),(2,5),(3,5),(4,5),(4,10),(5,10),(4,11),(5,11),(0,12),(1,12),(2,12),(3,12),(4,12),(5,12),(10,12),(11,12),(4,13),(5,13),(12,13),(4,14),(5,14),(12,14),(4,15),(5,15),(12,15)]⟩
def odd8 : OddDual.Ready := ⟨⟨#[-1,1,-1,1,1,0,-1],0⟩,[(0,1),(0,4),(1,4),(0,5),(1,5),(4,5),(0,10),(1,10),(4,10),(5,10),(0,11),(1,11),(4,11),(5,11),(0,12),(1,12),(4,12),(5,12),(10,12),(11,12),(0,13),(1,13),(4,13),(5,13),(12,13),(0,14),(1,14),(4,14),(5,14),(12,14),(0,15),(1,15),(4,15),(5,15),(12,15)]⟩
def odd9 : OddDual.Ready := ⟨⟨#[],2⟩,[(0,1),(1,2),(1,3),(1,4),(1,5),(1,6),(1,7),(1,8),(1,9),(1,10),(1,11),(1,12),(1,13),(1,14),(1,15)]⟩
def odd10 : OddDual.Ready := ⟨⟨#[0,-1,-1,1,1,1,-1,-1],0⟩,[(0,2),(1,2),(0,3),(1,3),(2,3),(0,4),(1,4),(2,4),(3,4),(0,5),(1,5),(2,5),(3,5),(4,5),(0,12),(1,12),(2,12),(3,12),(4,12),(5,12),(0,13),(1,13),(2,13),(3,13),(4,13),(5,13),(12,13)]⟩
def odd11 : OddDual.Ready := ⟨⟨#[],512⟩,[(0,9),(1,9),(2,9),(3,9),(4,9),(5,9),(6,9),(7,9),(8,9),(9,10),(9,11),(9,12),(9,13),(9,14),(9,15)]⟩
def odd12 : OddDual.Ready := ⟨⟨#[],64⟩,[(0,6),(1,6),(2,6),(3,6),(4,6),(5,6),(6,7),(6,8),(6,9),(6,10),(6,11),(6,12),(6,13),(6,14),(6,15)]⟩
def odd13 : OddDual.Ready := ⟨⟨#[-1,0,0,0,1,1,-1],0⟩,[(0,1),(0,2),(1,2),(0,3),(1,3),(0,4),(1,4),(0,5),(1,5),(0,6),(1,6),(0,7),(1,7),(0,8),(1,8),(0,12),(1,12),(2,12),(3,12),(4,12),(5,12),(6,12),(7,12),(8,12),(0,13),(1,13),(12,13),(0,14),(1,14),(12,14),(0,15),(1,15),(12,15)]⟩
def odd14 : OddDual.Ready := ⟨⟨#[0,0,-1,0,1,1,-1],0⟩,[(0,4),(1,4),(2,4),(3,4),(0,5),(1,5),(2,5),(3,5),(4,5),(4,6),(5,6),(4,7),(5,7),(4,8),(5,8),(0,12),(1,12),(2,12),(3,12),(4,12),(5,12),(6,12),(7,12),(8,12),(4,13),(5,13),(12,13),(4,14),(5,14),(12,14),(4,15),(5,15),(12,15)]⟩
def odd15 : OddDual.Ready := ⟨⟨#[0,-1,0,0,1,1,-1],0⟩,[(0,2),(1,2),(0,3),(1,3),(2,3),(2,4),(3,4),(2,5),(3,5),(2,6),(3,6),(2,7),(3,7),(2,8),(3,8),(0,12),(1,12),(2,12),(3,12),(4,12),(5,12),(6,12),(7,12),(8,12),(2,13),(3,13),(12,13),(2,14),(3,14),(12,14),(2,15),(3,15),(12,15)]⟩
def odd16 : OddDual.Ready := ⟨⟨#[],16384⟩,[(0,14),(1,14),(2,14),(3,14),(4,14),(5,14),(6,14),(7,14),(8,14),(9,14),(10,14),(11,14),(12,14),(13,14),(14,15)]⟩
def odd17 : OddDual.Ready := ⟨⟨#[-1,0,-1,1,1,1,-1],0⟩,[(0,1),(0,2),(1,2),(0,3),(1,3),(0,4),(1,4),(2,4),(3,4),(0,5),(1,5),(2,5),(3,5),(4,5),(0,12),(1,12),(2,12),(3,12),(4,12),(5,12),(0,13),(1,13),(4,13),(5,13),(12,13),(0,14),(1,14),(4,14),(5,14),(12,14),(0,15),(1,15),(4,15),(5,15),(12,15)]⟩
def odd18 : OddDual.Ready := ⟨⟨#[-1,-1,0,1,1,1,-1],0⟩,[(0,1),(0,2),(1,2),(0,3),(1,3),(2,3),(0,4),(1,4),(2,4),(3,4),(0,5),(1,5),(2,5),(3,5),(0,12),(1,12),(2,12),(3,12),(4,12),(5,12),(0,13),(1,13),(2,13),(3,13),(12,13),(0,14),(1,14),(2,14),(3,14),(12,14),(0,15),(1,15),(2,15),(3,15),(12,15)]⟩
def entries : List OddDual.Ready := [odd0,odd1,odd2,odd3,odd4,odd5,odd6,odd7,odd8,odd9,odd10,odd11,odd12,odd13,odd14,odd15,odd16,odd17,odd18]
def pool := entries.toArray


set_option maxRecDepth 100000
set_option maxHeartbeats 0

theorem pre0 : OddDual.checked record.model odd0=true := by decide +kernel
theorem pre1 : OddDual.checked record.model odd1=true := by decide +kernel
theorem pre2 : OddDual.checked record.model odd2=true := by decide +kernel
theorem pre3 : OddDual.checked record.model odd3=true := by decide +kernel
theorem pre4 : OddDual.checked record.model odd4=true := by decide +kernel
theorem pre5 : OddDual.checked record.model odd5=true := by decide +kernel
theorem pre6 : OddDual.checked record.model odd6=true := by decide +kernel
theorem pre7 : OddDual.checked record.model odd7=true := by decide +kernel

set_option maxRecDepth 100000
set_option maxHeartbeats 0

theorem pre8 : OddDual.checked record.model odd8=true := by decide +kernel
theorem pre9 : OddDual.checked record.model odd9=true := by decide +kernel
theorem pre10 : OddDual.checked record.model odd10=true := by decide +kernel
theorem pre11 : OddDual.checked record.model odd11=true := by decide +kernel
theorem pre12 : OddDual.checked record.model odd12=true := by decide +kernel
theorem pre13 : OddDual.checked record.model odd13=true := by decide +kernel
theorem pre14 : OddDual.checked record.model odd14=true := by decide +kernel
theorem pre15 : OddDual.checked record.model odd15=true := by decide +kernel

set_option maxRecDepth 100000
set_option maxHeartbeats 0

theorem pre16 : OddDual.checked record.model odd16=true := by decide +kernel
theorem pre17 : OddDual.checked record.model odd17=true := by decide +kernel
theorem pre18 : OddDual.checked record.model odd18=true := by decide +kernel

set_option maxRecDepth 100000
set_option maxHeartbeats 0

theorem prepared (i : Fin pool.size) : OddDual.checked record.model pool[i]=true := by
  have all : entries.all (OddDual.checked record.model)=true := by
    simp only [entries, List.all_cons, List.all_nil, Bool.true_and, pre0, pre1, pre2, pre3, pre4, pre5, pre6, pre7, pre8, pre9, pre10, pre11, pre12, pre13, pre14, pre15, pre16, pre17, pre18]
  apply List.all_eq_true.mp all
  exact List.getElem_mem (l:=entries) i.isLt


set_option maxRecDepth 100000
set_option maxHeartbeats 0

def data0 : List (List Block × Array Nat) := rows0.zip [#[0,1,2,1,2],#[0,3,2,1,2],#[0,0,2,0,2],#[0,0,2,0,2]]
theorem reject0 : OddDual.Rejects record.model rows0 := by
  apply OddDual.of_rows (data:=data0) prepared <;> decide +kernel


set_option maxRecDepth 100000
set_option maxHeartbeats 0

def data1 : List (List Block × Array Nat) := rows1.zip [#[3,4,2,5,2],#[1,1,2,1,2],#[1,3,2,0,2],#[2,1,0,1,0]]
theorem reject1 : OddDual.Rejects record.model rows1 := by
  apply OddDual.of_rows (data:=data1) prepared <;> decide +kernel


set_option maxRecDepth 100000
set_option maxHeartbeats 0

def data2 : List (List Block × Array Nat) := rows2.zip [#[2,6,0,1,0],#[2,0,0,0,0],#[2,0,0,0,0],#[2,1,0,1,1]]
theorem reject2 : OddDual.Rejects record.model rows2 := by
  apply OddDual.of_rows (data:=data2) prepared <;> decide +kernel


set_option maxRecDepth 100000
set_option maxHeartbeats 0

def data3 : List (List Block × Array Nat) := rows3.zip [#[2,7,0,0,1],#[1,1,1,1,1],#[0,0,0,0,0],#[2,2,2,2,2]]
theorem reject3 : OddDual.Rejects record.model rows3 := by
  apply OddDual.of_rows (data:=data3) prepared <;> decide +kernel


set_option maxRecDepth 100000
set_option maxHeartbeats 0

def data4 : List (List Block × Array Nat) := rows4.zip [#[2,2,2,2,2],#[2,2,2,2,2],#[2,2,2,2,2],#[2,2,2,2,2]]
theorem reject4 : OddDual.Rejects record.model rows4 := by
  apply OddDual.of_rows (data:=data4) prepared <;> decide +kernel


set_option maxRecDepth 100000
set_option maxHeartbeats 0

def data5 : List (List Block × Array Nat) := rows5.zip [#[2,2,2,2,2],#[2,2,2,2,2],#[8,9,1,5,1],#[6,2,0,5,0]]
theorem reject5 : OddDual.Rejects record.model rows5 := by
  apply OddDual.of_rows (data:=data5) prepared <;> decide +kernel


set_option maxRecDepth 100000
set_option maxHeartbeats 0

def data6 : List (List Block × Array Nat) := rows6.zip [#[0,1,2,1,1],#[0,0,2,0,0],#[1,1,0,1,0],#[0,0,0,0,0]]
theorem reject6 : OddDual.Rejects record.model rows6 := by
  apply OddDual.of_rows (data:=data6) prepared <;> decide +kernel


set_option maxRecDepth 100000
set_option maxHeartbeats 0

def data7 : List (List Block × Array Nat) := rows7.zip [#[1,6,2,2,0],#[0,7,2,2,1],#[10,11,0,12,0],#[10,10,0,12,0]]
theorem reject7 : OddDual.Rejects record.model rows7 := by
  apply OddDual.of_rows (data:=data7) prepared <;> decide +kernel


set_option maxRecDepth 100000
set_option maxHeartbeats 0

def data8 : List (List Block × Array Nat) := rows8.zip [#[10,10,0,12,1],#[10,11,0,12,1],#[10,11,2,12,2],#[10,11,2,12,2]]
theorem reject8 : OddDual.Rejects record.model rows8 := by
  apply OddDual.of_rows (data:=data8) prepared <;> decide +kernel


set_option maxRecDepth 100000
set_option maxHeartbeats 0

def data9 : List (List Block × Array Nat) := rows9.zip [#[10,13,2,12,2],#[10,13,2,12,2],#[10,14,2,12,1],#[10,15,2,12,0]]
theorem reject9 : OddDual.Rejects record.model rows9 := by
  apply OddDual.of_rows (data:=data9) prepared <;> decide +kernel


set_option maxRecDepth 100000
set_option maxHeartbeats 0

def data10 : List (List Block × Array Nat) := rows10.zip [#[10,11,2,12,1],#[10,11,2,12,0],#[6,6,0,16,0],#[10,11,0,16,0]]
theorem reject10 : OddDual.Rejects record.model rows10 := by
  apply OddDual.of_rows (data:=data10) prepared <;> decide +kernel


set_option maxRecDepth 100000
set_option maxHeartbeats 0

def data11 : List (List Block × Array Nat) := rows11.zip [#[10,11,0,16,0],#[7,7,0,16,0],#[3,3,2,16,2],#[17,11,2,16,2]]
theorem reject11 : OddDual.Rejects record.model rows11 := by
  apply OddDual.of_rows (data:=data11) prepared <;> decide +kernel


set_option maxRecDepth 100000
set_option maxHeartbeats 0

def data12 : List (List Block × Array Nat) := rows12.zip [#[17,11,2,16,2],#[7,7,2,16,2],#[3,3,2,16,2],#[18,11,2,16,2]]
theorem reject12 : OddDual.Rejects record.model rows12 := by
  apply OddDual.of_rows (data:=data12) prepared <;> decide +kernel


set_option maxRecDepth 100000
set_option maxHeartbeats 0

def data13 : List (List Block × Array Nat) := rows13.zip [#[18,11,2,16,2],#[6,6,2,16,2],#[3,3,2,5,2],#[3,3,2,5,2]]
theorem reject13 : OddDual.Rejects record.model rows13 := by
  apply OddDual.of_rows (data:=data13) prepared <;> decide +kernel


set_option maxRecDepth 100000
set_option maxHeartbeats 0

def data14 : List (List Block × Array Nat) := rows14.zip [#[10,11,2,5,2],#[10,11,2,5,2],#[10,11,2,5,2],#[10,11,2,5,2]]
theorem reject14 : OddDual.Rejects record.model rows14 := by
  apply OddDual.of_rows (data:=data14) prepared <;> decide +kernel


set_option maxRecDepth 100000
set_option maxHeartbeats 0

def data15 : List (List Block × Array Nat) := rows15.zip [#[6,6,2,5,2],#[7,7,2,5,2],#[6,6,0,5,0],#[10,11,0,5,0]]
theorem reject15 : OddDual.Rejects record.model rows15 := by
  apply OddDual.of_rows (data:=data15) prepared <;> decide +kernel


set_option maxRecDepth 100000
set_option maxHeartbeats 0

def data16 : List (List Block × Array Nat) := rows16.zip [#[10,11,0,5,0],#[7,7,0,5,0],#[0,1,2,1,2],#[0,0,2,0,2]]
theorem reject16 : OddDual.Rejects record.model rows16 := by
  apply OddDual.of_rows (data:=data16) prepared <;> decide +kernel


set_option maxRecDepth 100000
set_option maxHeartbeats 0

def data17 : List (List Block × Array Nat) := rows17.zip [#[2,1,0,1,0],#[2,0,0,0,0],#[2,2,2,2,2],#[2,2,2,2,2]]
theorem reject17 : OddDual.Rejects record.model rows17 := by
  apply OddDual.of_rows (data:=data17) prepared <;> decide +kernel


set_option maxRecDepth 100000
set_option maxHeartbeats 0

theorem excluded {r : Record} (hr : r ∈ records) {m b}
    (hm : lookup 1 r.profile r.layout=some m) (hb : b∈bansFor m) : ¬Candidate m b := by
  obtain rfl : r=record := List.mem_singleton.mp hr
  obtain rfl := Option.some.inj (model_eq.symm.trans hm)
  apply OddDual.of_census covered _ hb
  unfold census
  repeat' apply OddDual.join
  · exact reject0
  · exact reject1
  · exact reject2
  · exact reject3
  · exact reject4
  · exact reject5
  · exact reject6
  · exact reject7
  · exact reject8
  · exact reject9
  · exact reject10
  · exact reject11
  · exact reject12
  · exact reject13
  · exact reject14
  · exact reject15
  · exact reject16
  · exact reject17
  · intro _ h; exact (List.not_mem_nil h).elim

end PolygonDissection.ExteriorPortWords.Search.Run1P3L2
#print axioms PolygonDissection.ExteriorPortWords.Search.Run1P3L2.excluded
