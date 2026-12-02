import PolygonDissection.ExteriorReplayParts.Run2P0L164.Data
import PolygonDissection.ExteriorOddCensus

namespace PolygonDissection.ExteriorPortWords.Search.Run2P0L164
set_option maxRecDepth 100000
set_option maxHeartbeats 0

open WeightMasks
set_option maxRecDepth 100000
set_option maxHeartbeats 0

def table : Array (Array (Nat × Nat)) := #[#[(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0)],#[(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0)],#[(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0)],#[(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0)],#[(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0)],#[(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0)],#[(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0)],#[(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0)],#[(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0)],#[(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0)],#[(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0)],#[(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0)],#[(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0)],#[(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0)],#[(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0)],#[(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0)]]
def rows0 : List (List Block) := [[⟨32768,2,40960⟩,⟨5152,1,3888⟩,⟨2056,2,1548⟩,⟨642,1,2499⟩,⟨24917,1,41215⟩],[⟨37920,1,44848⟩,⟨2056,2,1548⟩,⟨642,1,2499⟩,⟨24917,1,41215⟩],[⟨32768,2,40960⟩,⟨2080,2,1584⟩,⟨5128,1,3852⟩,⟨642,1,2499⟩,⟨24917,1,41215⟩],[⟨34848,2,42544⟩,⟨5128,1,3852⟩,⟨642,1,2499⟩,⟨24917,1,41215⟩]]
def rows1 : List (List Block) := [[⟨32768,2,40960⟩,⟨7208,1,2364⟩,⟨642,1,2499⟩,⟨24917,1,41215⟩],[⟨5152,1,3888⟩,⟨34824,2,42508⟩,⟨642,1,2499⟩,⟨24917,1,41215⟩],[⟨2080,2,1584⟩,⟨37896,1,44812⟩,⟨642,1,2499⟩,⟨24917,1,41215⟩],[⟨32768,2,40960⟩,⟨5152,1,3888⟩,⟨648,1,2508⟩,⟨2050,2,1539⟩,⟨24917,1,41215⟩]]
def rows2 : List (List Block) := [[⟨37920,1,44848⟩,⟨648,1,2508⟩,⟨2050,2,1539⟩,⟨24917,1,41215⟩],[⟨32768,2,40960⟩,⟨672,1,2544⟩,⟨5128,1,3852⟩,⟨2050,2,1539⟩,⟨24917,1,41215⟩],[⟨33440,1,43504⟩,⟨5128,1,3852⟩,⟨2050,2,1539⟩,⟨24917,1,41215⟩],[⟨5152,1,3888⟩,⟨33416,1,43468⟩,⟨2050,2,1539⟩,⟨24917,1,41215⟩]]
def rows3 : List (List Block) := [[⟨672,1,2544⟩,⟨37896,1,44812⟩,⟨2050,2,1539⟩,⟨24917,1,41215⟩],[⟨32768,2,40960⟩,⟨5152,1,3888⟩,⟨2698,1,4047⟩,⟨24917,1,41215⟩],[⟨32768,2,40960⟩,⟨5128,1,3852⟩,⟨2722,1,4083⟩,⟨24917,1,41215⟩],[⟨32768,2,40960⟩,⟨2080,2,1584⟩,⟨648,1,2508⟩,⟨5122,1,3843⟩,⟨24917,1,41215⟩]]
def rows4 : List (List Block) := [[⟨34848,2,42544⟩,⟨648,1,2508⟩,⟨5122,1,3843⟩,⟨24917,1,41215⟩],[⟨32768,2,40960⟩,⟨672,1,2544⟩,⟨2056,2,1548⟩,⟨5122,1,3843⟩,⟨24917,1,41215⟩],[⟨33440,1,43504⟩,⟨2056,2,1548⟩,⟨5122,1,3843⟩,⟨24917,1,41215⟩],[⟨32768,2,40960⟩,⟨2728,1,4092⟩,⟨5122,1,3843⟩,⟨24917,1,41215⟩]]
def rows5 : List (List Block) := [[⟨2080,2,1584⟩,⟨33416,1,43468⟩,⟨5122,1,3843⟩,⟨24917,1,41215⟩],[⟨672,1,2544⟩,⟨34824,2,42508⟩,⟨5122,1,3843⟩,⟨24917,1,41215⟩],[⟨32768,2,40960⟩,⟨672,1,2544⟩,⟨7178,1,2319⟩,⟨24917,1,41215⟩],[⟨32768,2,40960⟩,⟨648,1,2508⟩,⟨7202,1,2355⟩,⟨24917,1,41215⟩]]
def rows6 : List (List Block) := [[⟨5152,1,3888⟩,⟨2056,2,1548⟩,⟨33410,1,43459⟩,⟨24917,1,41215⟩],[⟨2080,2,1584⟩,⟨5128,1,3852⟩,⟨33410,1,43459⟩,⟨24917,1,41215⟩],[⟨5152,1,3888⟩,⟨648,1,2508⟩,⟨34818,2,42499⟩,⟨24917,1,41215⟩],[⟨672,1,2544⟩,⟨5128,1,3852⟩,⟨34818,2,42499⟩,⟨24917,1,41215⟩]]
def rows7 : List (List Block) := [[⟨2080,2,1584⟩,⟨648,1,2508⟩,⟨37890,1,44803⟩,⟨24917,1,41215⟩],[⟨672,1,2544⟩,⟨2056,2,1548⟩,⟨37890,1,44803⟩,⟨24917,1,41215⟩],[⟨32768,2,40960⟩,⟨5152,1,3888⟩,⟨648,1,2508⟩,⟨258,2,20675⟩,⟨26709,1,63039⟩],[⟨37920,1,44848⟩,⟨648,1,2508⟩,⟨258,2,20675⟩,⟨26709,1,63039⟩]]
def rows8 : List (List Block) := [[⟨32768,2,40960⟩,⟨672,1,2544⟩,⟨5128,1,3852⟩,⟨258,2,20675⟩,⟨26709,1,63039⟩],[⟨33440,1,43504⟩,⟨5128,1,3852⟩,⟨258,2,20675⟩,⟨26709,1,63039⟩],[⟨5152,1,3888⟩,⟨33416,1,43468⟩,⟨258,2,20675⟩,⟨26709,1,63039⟩],[⟨672,1,2544⟩,⟨37896,1,44812⟩,⟨258,2,20675⟩,⟨26709,1,63039⟩]]
def rows9 : List (List Block) := [[⟨32768,2,40960⟩,⟨5152,1,3888⟩,⟨264,2,20684⟩,⟨642,1,2499⟩,⟨26709,1,63039⟩],[⟨37920,1,44848⟩,⟨264,2,20684⟩,⟨642,1,2499⟩,⟨26709,1,63039⟩],[⟨32768,2,40960⟩,⟨288,2,20720⟩,⟨5128,1,3852⟩,⟨642,1,2499⟩,⟨26709,1,63039⟩],[⟨33056,2,61680⟩,⟨5128,1,3852⟩,⟨642,1,2499⟩,⟨26709,1,63039⟩]]
def rows10 : List (List Block) := [[⟨32768,2,40960⟩,⟨5416,1,24572⟩,⟨642,1,2499⟩,⟨26709,1,63039⟩],[⟨5152,1,3888⟩,⟨33032,2,61644⟩,⟨642,1,2499⟩,⟨26709,1,63039⟩],[⟨288,2,20720⟩,⟨37896,1,44812⟩,⟨642,1,2499⟩,⟨26709,1,63039⟩],[⟨32768,2,40960⟩,⟨5152,1,3888⟩,⟨906,1,22799⟩,⟨26709,1,63039⟩]]
def rows11 : List (List Block) := [[⟨32768,2,40960⟩,⟨5128,1,3852⟩,⟨930,1,22835⟩,⟨26709,1,63039⟩],[⟨32768,2,40960⟩,⟨672,1,2544⟩,⟨264,2,20684⟩,⟨5122,1,3843⟩,⟨26709,1,63039⟩],[⟨33440,1,43504⟩,⟨264,2,20684⟩,⟨5122,1,3843⟩,⟨26709,1,63039⟩],[⟨32768,2,40960⟩,⟨288,2,20720⟩,⟨648,1,2508⟩,⟨5122,1,3843⟩,⟨26709,1,63039⟩]]
def rows12 : List (List Block) := [[⟨33056,2,61680⟩,⟨648,1,2508⟩,⟨5122,1,3843⟩,⟨26709,1,63039⟩],[⟨32768,2,40960⟩,⟨936,1,22844⟩,⟨5122,1,3843⟩,⟨26709,1,63039⟩],[⟨672,1,2544⟩,⟨33032,2,61644⟩,⟨5122,1,3843⟩,⟨26709,1,63039⟩],[⟨288,2,20720⟩,⟨33416,1,43468⟩,⟨5122,1,3843⟩,⟨26709,1,63039⟩]]
def rows13 : List (List Block) := [[⟨32768,2,40960⟩,⟨672,1,2544⟩,⟨5386,1,24527⟩,⟨26709,1,63039⟩],[⟨32768,2,40960⟩,⟨648,1,2508⟩,⟨5410,1,24563⟩,⟨26709,1,63039⟩],[⟨5152,1,3888⟩,⟨648,1,2508⟩,⟨33026,2,61635⟩,⟨26709,1,63039⟩],[⟨672,1,2544⟩,⟨5128,1,3852⟩,⟨33026,2,61635⟩,⟨26709,1,63039⟩]]
def rows14 : List (List Block) := [[⟨5152,1,3888⟩,⟨264,2,20684⟩,⟨33410,1,43459⟩,⟨26709,1,63039⟩],[⟨288,2,20720⟩,⟨5128,1,3852⟩,⟨33410,1,43459⟩,⟨26709,1,63039⟩],[⟨672,1,2544⟩,⟨264,2,20684⟩,⟨37890,1,44803⟩,⟨26709,1,63039⟩],[⟨288,2,20720⟩,⟨648,1,2508⟩,⟨37890,1,44803⟩,⟨26709,1,63039⟩]]
def rows15 : List (List Block) := [[⟨32768,2,40960⟩,⟨5152,1,3888⟩,⟨648,1,2508⟩,⟨26967,1,42748⟩],[⟨32768,2,40960⟩,⟨4640,1,3504⟩,⟨1160,1,2892⟩,⟨26967,1,42748⟩],[⟨32768,2,40960⟩,⟨1184,1,2928⟩,⟨4616,1,3468⟩,⟨26967,1,42748⟩],[⟨32768,2,40960⟩,⟨672,1,2544⟩,⟨5128,1,3852⟩,⟨26967,1,42748⟩]]
def rows16 : List (List Block) := [[⟨32768,2,40960⟩,⟨5152,1,3888⟩,⟨642,1,2499⟩,⟨26973,1,42739⟩],[⟨32768,2,40960⟩,⟨4640,1,3504⟩,⟨1154,1,2883⟩,⟨26973,1,42739⟩],[⟨32768,2,40960⟩,⟨1184,1,2928⟩,⟨4610,1,3459⟩,⟨26973,1,42739⟩],[⟨32768,2,40960⟩,⟨672,1,2544⟩,⟨5122,1,3843⟩,⟨26973,1,42739⟩]]
def rows17 : List (List Block) := [[⟨32768,2,40960⟩,⟨5128,1,3852⟩,⟨642,1,2499⟩,⟨26997,1,42703⟩],[⟨32768,2,40960⟩,⟨4616,1,3468⟩,⟨1154,1,2883⟩,⟨26997,1,42703⟩],[⟨32768,2,40960⟩,⟨1160,1,2892⟩,⟨4610,1,3459⟩,⟨26997,1,42703⟩],[⟨32768,2,40960⟩,⟨648,1,2508⟩,⟨5122,1,3843⟩,⟨26997,1,42703⟩]]
def rows18 : List (List Block) := [[⟨16416,2,12336⟩,⟨5128,1,3852⟩,⟨642,1,2499⟩,⟨43349,1,14079⟩],[⟨5152,1,3888⟩,⟨16392,2,12300⟩,⟨642,1,2499⟩,⟨43349,1,14079⟩],[⟨16416,2,12336⟩,⟨4616,1,3468⟩,⟨1154,1,2883⟩,⟨43349,1,14079⟩],[⟨4640,1,3504⟩,⟨16392,2,12300⟩,⟨1154,1,2883⟩,⟨43349,1,14079⟩]]
def rows19 : List (List Block) := [[⟨16416,2,12336⟩,⟨1160,1,2892⟩,⟨4610,1,3459⟩,⟨43349,1,14079⟩],[⟨1184,1,2928⟩,⟨16392,2,12300⟩,⟨4610,1,3459⟩,⟨43349,1,14079⟩],[⟨16416,2,12336⟩,⟨648,1,2508⟩,⟨5122,1,3843⟩,⟨43349,1,14079⟩],[⟨672,1,2544⟩,⟨16392,2,12300⟩,⟨5122,1,3843⟩,⟨43349,1,14079⟩]]
def rows20 : List (List Block) := [[⟨5152,1,3888⟩,⟨648,1,2508⟩,⟨16386,2,12291⟩,⟨43349,1,14079⟩],[⟨4640,1,3504⟩,⟨1160,1,2892⟩,⟨16386,2,12291⟩,⟨43349,1,14079⟩],[⟨1184,1,2928⟩,⟨4616,1,3468⟩,⟨16386,2,12291⟩,⟨43349,1,14079⟩],[⟨672,1,2544⟩,⟨5128,1,3852⟩,⟨16386,2,12291⟩,⟨43349,1,14079⟩]]
def rows21 : List (List Block) := [[⟨8224,2,49200⟩,⟨5128,1,3852⟩,⟨642,1,2499⟩,⟨51541,1,50943⟩],[⟨5152,1,3888⟩,⟨8200,2,49164⟩,⟨642,1,2499⟩,⟨51541,1,50943⟩],[⟨8224,2,49200⟩,⟨4616,1,3468⟩,⟨1154,1,2883⟩,⟨51541,1,50943⟩],[⟨4640,1,3504⟩,⟨8200,2,49164⟩,⟨1154,1,2883⟩,⟨51541,1,50943⟩]]
def rows22 : List (List Block) := [[⟨8224,2,49200⟩,⟨1160,1,2892⟩,⟨4610,1,3459⟩,⟨51541,1,50943⟩],[⟨1184,1,2928⟩,⟨8200,2,49164⟩,⟨4610,1,3459⟩,⟨51541,1,50943⟩],[⟨8224,2,49200⟩,⟨648,1,2508⟩,⟨5122,1,3843⟩,⟨51541,1,50943⟩],[⟨672,1,2544⟩,⟨8200,2,49164⟩,⟨5122,1,3843⟩,⟨51541,1,50943⟩]]
def rows23 : List (List Block) := [[⟨5152,1,3888⟩,⟨648,1,2508⟩,⟨8194,2,49155⟩,⟨51541,1,50943⟩],[⟨4640,1,3504⟩,⟨1160,1,2892⟩,⟨8194,2,49155⟩,⟨51541,1,50943⟩],[⟨1184,1,2928⟩,⟨4616,1,3468⟩,⟨8194,2,49155⟩,⟨51541,1,50943⟩],[⟨672,1,2544⟩,⟨5128,1,3852⟩,⟨8194,2,49155⟩,⟨51541,1,50943⟩]]
def rows24 : List (List Block) := [[⟨5152,1,3888⟩,⟨2056,2,1548⟩,⟨642,1,2499⟩,⟨57685,1,255⟩],[⟨2080,2,1584⟩,⟨5128,1,3852⟩,⟨642,1,2499⟩,⟨57685,1,255⟩],[⟨5152,1,3888⟩,⟨648,1,2508⟩,⟨2050,2,1539⟩,⟨57685,1,255⟩],[⟨672,1,2544⟩,⟨5128,1,3852⟩,⟨2050,2,1539⟩,⟨57685,1,255⟩]]
def rows25 : List (List Block) := [[⟨2080,2,1584⟩,⟨648,1,2508⟩,⟨5122,1,3843⟩,⟨57685,1,255⟩],[⟨672,1,2544⟩,⟨2056,2,1548⟩,⟨5122,1,3843⟩,⟨57685,1,255⟩],[⟨5152,1,3888⟩,⟨648,1,2508⟩,⟨258,2,20675⟩,⟨59477,1,22079⟩],[⟨672,1,2544⟩,⟨5128,1,3852⟩,⟨258,2,20675⟩,⟨59477,1,22079⟩]]
def rows26 : List (List Block) := [[⟨5152,1,3888⟩,⟨264,2,20684⟩,⟨642,1,2499⟩,⟨59477,1,22079⟩],[⟨288,2,20720⟩,⟨5128,1,3852⟩,⟨642,1,2499⟩,⟨59477,1,22079⟩],[⟨672,1,2544⟩,⟨264,2,20684⟩,⟨5122,1,3843⟩,⟨59477,1,22079⟩],[⟨288,2,20720⟩,⟨648,1,2508⟩,⟨5122,1,3843⟩,⟨59477,1,22079⟩]]
def census : List (List Block) := rows0 ++ rows1 ++ rows2 ++ rows3 ++ rows4 ++ rows5 ++ rows6 ++ rows7 ++ rows8 ++ rows9 ++ rows10 ++ rows11 ++ rows12 ++ rows13 ++ rows14 ++ rows15 ++ rows16 ++ rows17 ++ rows18 ++ rows19 ++ rows20 ++ rows21 ++ rows22 ++ rows23 ++ rows24 ++ rows25 ++ rows26 ++ []


open WeightMasks
set_option maxRecDepth 100000
set_option maxHeartbeats 0

theorem covered : coversCheck record.model census=true := by decide +kernel


set_option maxRecDepth 100000
set_option maxHeartbeats 0

def odd0 : OddDual.Ready := ⟨⟨#[],4⟩,[(0,2),(1,2),(2,3),(2,4),(2,5),(2,6),(2,7),(2,8),(2,9),(2,10),(2,11),(2,12),(2,13),(2,14),(2,15)]⟩
def odd1 : OddDual.Ready := ⟨⟨#[],16⟩,[(0,4),(1,4),(2,4),(3,4),(4,5),(4,6),(4,7),(4,8),(4,9),(4,10),(4,11),(4,12),(4,13),(4,14),(4,15)]⟩
def odd2 : OddDual.Ready := ⟨⟨#[],1⟩,[(0,1),(0,2),(0,3),(0,4),(0,5),(0,6),(0,7),(0,8),(0,9),(0,10),(0,11),(0,12),(0,13),(0,14),(0,15)]⟩
def odd3 : OddDual.Ready := ⟨⟨#[-1,0,0,1,1,0,-1],0⟩,[(0,1),(0,2),(1,2),(0,3),(1,3),(0,4),(1,4),(0,5),(1,5),(0,9),(1,9),(0,10),(1,10),(0,11),(1,11),(2,11),(3,11),(4,11),(5,11),(9,11),(10,11),(0,12),(1,12),(11,12),(0,13),(1,13),(11,13),(0,14),(1,14),(11,14),(0,15),(1,15),(11,15)]⟩
def odd4 : OddDual.Ready := ⟨⟨#[],8⟩,[(0,3),(1,3),(2,3),(3,4),(3,5),(3,6),(3,7),(3,8),(3,9),(3,10),(3,11),(3,12),(3,13),(3,14),(3,15)]⟩
def odd5 : OddDual.Ready := ⟨⟨#[0,-1,0,1,1,0,-1],0⟩,[(0,2),(1,2),(0,3),(1,3),(2,3),(2,4),(3,4),(2,5),(3,5),(2,9),(3,9),(2,10),(3,10),(0,11),(1,11),(2,11),(3,11),(4,11),(5,11),(9,11),(10,11),(2,12),(3,12),(11,12),(2,13),(3,13),(11,13),(2,14),(3,14),(11,14),(2,15),(3,15),(11,15)]⟩
def odd6 : OddDual.Ready := ⟨⟨#[0,0,-1,1,1,0,-1],0⟩,[(0,4),(1,4),(2,4),(3,4),(0,5),(1,5),(2,5),(3,5),(4,5),(4,9),(5,9),(4,10),(5,10),(0,11),(1,11),(2,11),(3,11),(4,11),(5,11),(9,11),(10,11),(4,12),(5,12),(11,12),(4,13),(5,13),(11,13),(4,14),(5,14),(11,14),(4,15),(5,15),(11,15)]⟩
def odd7 : OddDual.Ready := ⟨⟨#[-1,1,-1,1,1,0,-1],0⟩,[(0,1),(0,4),(1,4),(0,5),(1,5),(4,5),(0,9),(1,9),(4,9),(5,9),(0,10),(1,10),(4,10),(5,10),(0,11),(1,11),(4,11),(5,11),(9,11),(10,11),(0,12),(1,12),(4,12),(5,12),(11,12),(0,13),(1,13),(4,13),(5,13),(11,13),(0,14),(1,14),(4,14),(5,14),(11,14),(0,15),(1,15),(4,15),(5,15),(11,15)]⟩
def odd8 : OddDual.Ready := ⟨⟨#[],2⟩,[(0,1),(1,2),(1,3),(1,4),(1,5),(1,6),(1,7),(1,8),(1,9),(1,10),(1,11),(1,12),(1,13),(1,14),(1,15)]⟩
def odd9 : OddDual.Ready := ⟨⟨#[0,-1,0,0,1,1,-1],0⟩,[(0,2),(1,2),(0,3),(1,3),(2,3),(2,4),(3,4),(2,5),(3,5),(2,6),(3,6),(2,7),(3,7),(0,11),(1,11),(2,11),(3,11),(4,11),(5,11),(6,11),(7,11),(2,12),(3,12),(11,12),(2,13),(3,13),(11,13),(2,14),(3,14),(11,14),(2,15),(3,15),(11,15)]⟩
def odd10 : OddDual.Ready := ⟨⟨#[0,0,-1,0,1,1,-1],0⟩,[(0,4),(1,4),(2,4),(3,4),(0,5),(1,5),(2,5),(3,5),(4,5),(4,6),(5,6),(4,7),(5,7),(0,11),(1,11),(2,11),(3,11),(4,11),(5,11),(6,11),(7,11),(4,12),(5,12),(11,12),(4,13),(5,13),(11,13),(4,14),(5,14),(11,14),(4,15),(5,15),(11,15)]⟩
def odd11 : OddDual.Ready := ⟨⟨#[],64⟩,[(0,6),(1,6),(2,6),(3,6),(4,6),(5,6),(6,7),(6,8),(6,9),(6,10),(6,11),(6,12),(6,13),(6,14),(6,15)]⟩
def odd12 : OddDual.Ready := ⟨⟨#[],4096⟩,[(0,12),(1,12),(2,12),(3,12),(4,12),(5,12),(6,12),(7,12),(8,12),(9,12),(10,12),(11,12),(12,13),(12,14),(12,15)]⟩
def odd13 : OddDual.Ready := ⟨⟨#[-1,0,0,0,1,1,-1],0⟩,[(0,1),(0,2),(1,2),(0,3),(1,3),(0,4),(1,4),(0,5),(1,5),(0,6),(1,6),(0,7),(1,7),(0,11),(1,11),(2,11),(3,11),(4,11),(5,11),(6,11),(7,11),(0,12),(1,12),(11,12),(0,13),(1,13),(11,13),(0,14),(1,14),(11,14),(0,15),(1,15),(11,15)]⟩
def odd14 : OddDual.Ready := ⟨⟨#[0,-1,-1,1,1,1,-1],0⟩,[(0,2),(1,2),(0,3),(1,3),(2,3),(0,4),(1,4),(2,4),(3,4),(0,5),(1,5),(2,5),(3,5),(4,5),(0,11),(1,11),(2,11),(3,11),(4,11),(5,11),(2,12),(3,12),(4,12),(5,12),(11,12),(2,13),(3,13),(4,13),(5,13),(11,13),(2,14),(3,14),(4,14),(5,14),(11,14),(2,15),(3,15),(4,15),(5,15),(11,15)]⟩
def odd15 : OddDual.Ready := ⟨⟨#[],256⟩,[(0,8),(1,8),(2,8),(3,8),(4,8),(5,8),(6,8),(7,8),(8,9),(8,10),(8,11),(8,12),(8,13),(8,14),(8,15)]⟩
def odd16 : OddDual.Ready := ⟨⟨#[-1,0,-1,1,1,1,-1],0⟩,[(0,1),(0,2),(1,2),(0,3),(1,3),(0,4),(1,4),(2,4),(3,4),(0,5),(1,5),(2,5),(3,5),(4,5),(0,11),(1,11),(2,11),(3,11),(4,11),(5,11),(0,12),(1,12),(4,12),(5,12),(11,12),(0,13),(1,13),(4,13),(5,13),(11,13),(0,14),(1,14),(4,14),(5,14),(11,14),(0,15),(1,15),(4,15),(5,15),(11,15)]⟩
def odd17 : OddDual.Ready := ⟨⟨#[-1,-1,0,1,1,1,-1],0⟩,[(0,1),(0,2),(1,2),(0,3),(1,3),(2,3),(0,4),(1,4),(2,4),(3,4),(0,5),(1,5),(2,5),(3,5),(0,11),(1,11),(2,11),(3,11),(4,11),(5,11),(0,12),(1,12),(2,12),(3,12),(11,12),(0,13),(1,13),(2,13),(3,13),(11,13),(0,14),(1,14),(2,14),(3,14),(11,14),(0,15),(1,15),(2,15),(3,15),(11,15)]⟩
def entries : List OddDual.Ready := [odd0,odd1,odd2,odd3,odd4,odd5,odd6,odd7,odd8,odd9,odd10,odd11,odd12,odd13,odd14,odd15,odd16,odd17]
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

set_option maxRecDepth 100000
set_option maxHeartbeats 0

theorem prepared (i : Fin pool.size) : OddDual.checked record.model pool[i]=true := by
  have all : entries.all (OddDual.checked record.model)=true := by
    simp only [entries, List.all_cons, List.all_nil, Bool.true_and, pre0, pre1, pre2, pre3, pre4, pre5, pre6, pre7, pre8, pre9, pre10, pre11, pre12, pre13, pre14, pre15, pre16, pre17]
  apply List.all_eq_true.mp all
  exact List.getElem_mem (l:=entries) i.isLt


set_option maxRecDepth 100000
set_option maxHeartbeats 0

def data0 : List (List Block × Array Nat) := rows0.zip [#[0,1,2,1,2],#[0,3,2,1,2],#[0,0,2,0,2],#[0,0,2,0,2]]
theorem reject0 : OddDual.Rejects record.model rows0 := by
  apply OddDual.of_rows (data:=data0) prepared <;> decide +kernel


set_option maxRecDepth 100000
set_option maxHeartbeats 0

def data1 : List (List Block × Array Nat) := rows1.zip [#[3,4,2,3,2],#[1,1,2,1,2],#[1,3,2,0,2],#[2,1,0,1,0]]
theorem reject1 : OddDual.Rejects record.model rows1 := by
  apply OddDual.of_rows (data:=data1) prepared <;> decide +kernel


set_option maxRecDepth 100000
set_option maxHeartbeats 0

def data2 : List (List Block × Array Nat) := rows2.zip [#[2,5,0,1,0],#[2,0,0,0,0],#[2,0,0,0,0],#[2,1,0,1,1]]
theorem reject2 : OddDual.Rejects record.model rows2 := by
  apply OddDual.of_rows (data:=data2) prepared <;> decide +kernel


set_option maxRecDepth 100000
set_option maxHeartbeats 0

def data3 : List (List Block × Array Nat) := rows3.zip [#[2,6,0,0,1],#[1,1,1,1,1],#[0,0,0,0,0],#[2,2,2,2,2]]
theorem reject3 : OddDual.Rejects record.model rows3 := by
  apply OddDual.of_rows (data:=data3) prepared <;> decide +kernel


set_option maxRecDepth 100000
set_option maxHeartbeats 0

def data4 : List (List Block × Array Nat) := rows4.zip [#[2,2,2,2,2],#[2,2,2,2,2],#[2,2,2,2,2],#[2,2,2,2,2]]
theorem reject4 : OddDual.Rejects record.model rows4 := by
  apply OddDual.of_rows (data:=data4) prepared <;> decide +kernel


set_option maxRecDepth 100000
set_option maxHeartbeats 0

def data5 : List (List Block × Array Nat) := rows5.zip [#[2,2,2,2,2],#[2,2,2,2,2],#[7,8,1,7,1],#[5,2,0,5,0]]
theorem reject5 : OddDual.Rejects record.model rows5 := by
  apply OddDual.of_rows (data:=data5) prepared <;> decide +kernel


set_option maxRecDepth 100000
set_option maxHeartbeats 0

def data6 : List (List Block × Array Nat) := rows6.zip [#[0,1,2,1,1],#[0,0,2,0,0],#[1,1,0,1,0],#[0,0,0,0,0]]
theorem reject6 : OddDual.Rejects record.model rows6 := by
  apply OddDual.of_rows (data:=data6) prepared <;> decide +kernel


set_option maxRecDepth 100000
set_option maxHeartbeats 0

def data7 : List (List Block × Array Nat) := rows7.zip [#[1,5,2,2,0],#[0,6,2,2,1],#[0,0,0,0,0],#[0,0,0,0,0]]
theorem reject7 : OddDual.Rejects record.model rows7 := by
  apply OddDual.of_rows (data:=data7) prepared <;> decide +kernel


set_option maxRecDepth 100000
set_option maxHeartbeats 0

def data8 : List (List Block × Array Nat) := rows8.zip [#[1,1,0,1,0],#[9,9,0,1,0],#[10,10,0,0,1],#[1,1,0,1,1]]
theorem reject8 : OddDual.Rejects record.model rows8 := by
  apply OddDual.of_rows (data:=data8) prepared <;> decide +kernel


set_option maxRecDepth 100000
set_option maxHeartbeats 0

def data9 : List (List Block × Array Nat) := rows9.zip [#[2,2,2,2,2],#[2,2,2,2,2],#[2,2,2,2,2],#[2,2,2,2,2]]
theorem reject9 : OddDual.Rejects record.model rows9 := by
  apply OddDual.of_rows (data:=data9) prepared <;> decide +kernel


set_option maxRecDepth 100000
set_option maxHeartbeats 0

def data10 : List (List Block × Array Nat) := rows10.zip [#[2,2,2,2,2],#[2,2,2,2,2],#[2,2,2,2,2],#[10,11,1,12,1]]
theorem reject10 : OddDual.Rejects record.model rows10 := by
  apply OddDual.of_rows (data:=data10) prepared <;> decide +kernel


set_option maxRecDepth 100000
set_option maxHeartbeats 0

def data11 : List (List Block × Array Nat) := rows11.zip [#[9,11,0,12,0],#[1,1,2,1,2],#[13,13,2,1,2],#[0,0,2,0,2]]
theorem reject11 : OddDual.Rejects record.model rows11 := by
  apply OddDual.of_rows (data:=data11) prepared <;> decide +kernel


set_option maxRecDepth 100000
set_option maxHeartbeats 0

def data12 : List (List Block × Array Nat) := rows12.zip [#[0,0,2,0,2],#[13,11,2,12,2],#[1,1,2,1,2],#[13,13,2,0,2]]
theorem reject12 : OddDual.Rejects record.model rows12 := by
  apply OddDual.of_rows (data:=data12) prepared <;> decide +kernel


set_option maxRecDepth 100000
set_option maxHeartbeats 0

def data13 : List (List Block × Array Nat) := rows13.zip [#[1,1,1,1,1],#[0,0,0,0,0],#[0,0,0,0,0],#[1,1,0,1,0]]
theorem reject13 : OddDual.Rejects record.model rows13 := by
  apply OddDual.of_rows (data:=data13) prepared <;> decide +kernel


set_option maxRecDepth 100000
set_option maxHeartbeats 0

def data14 : List (List Block × Array Nat) := rows14.zip [#[10,10,2,2,1],#[9,9,2,2,0],#[1,1,2,1,1],#[0,0,2,0,0]]
theorem reject14 : OddDual.Rejects record.model rows14 := by
  apply OddDual.of_rows (data:=data14) prepared <;> decide +kernel


set_option maxRecDepth 100000
set_option maxHeartbeats 0

def data15 : List (List Block × Array Nat) := rows15.zip [#[5,5,0,5,0],#[14,15,0,14,0],#[14,15,0,14,0],#[6,6,0,6,0]]
theorem reject15 : OddDual.Rejects record.model rows15 := by
  apply OddDual.of_rows (data:=data15) prepared <;> decide +kernel


set_option maxRecDepth 100000
set_option maxHeartbeats 0

def data16 : List (List Block × Array Nat) := rows16.zip [#[3,3,2,3,2],#[16,15,2,16,2],#[16,15,2,16,2],#[6,6,2,6,2]]
theorem reject16 : OddDual.Rejects record.model rows16 := by
  apply OddDual.of_rows (data:=data16) prepared <;> decide +kernel


set_option maxRecDepth 100000
set_option maxHeartbeats 0

def data17 : List (List Block × Array Nat) := rows17.zip [#[3,3,2,3,2],#[17,15,2,17,2],#[17,15,2,17,2],#[5,5,2,5,2]]
theorem reject17 : OddDual.Rejects record.model rows17 := by
  apply OddDual.of_rows (data:=data17) prepared <;> decide +kernel


set_option maxRecDepth 100000
set_option maxHeartbeats 0

def data18 : List (List Block × Array Nat) := rows18.zip [#[3,3,2,3,2],#[3,3,2,3,2],#[17,15,2,17,2],#[16,15,2,16,2]]
theorem reject18 : OddDual.Rejects record.model rows18 := by
  apply OddDual.of_rows (data:=data18) prepared <;> decide +kernel


set_option maxRecDepth 100000
set_option maxHeartbeats 0

def data19 : List (List Block × Array Nat) := rows19.zip [#[17,15,2,17,2],#[16,15,2,16,2],#[5,5,2,5,2],#[6,6,2,6,2]]
theorem reject19 : OddDual.Rejects record.model rows19 := by
  apply OddDual.of_rows (data:=data19) prepared <;> decide +kernel


set_option maxRecDepth 100000
set_option maxHeartbeats 0

def data20 : List (List Block × Array Nat) := rows20.zip [#[5,5,0,5,0],#[14,15,0,14,0],#[14,15,0,14,0],#[6,6,0,6,0]]
theorem reject20 : OddDual.Rejects record.model rows20 := by
  apply OddDual.of_rows (data:=data20) prepared <;> decide +kernel


set_option maxRecDepth 100000
set_option maxHeartbeats 0

def data21 : List (List Block × Array Nat) := rows21.zip [#[3,3,2,3,2],#[3,3,2,3,2],#[17,15,2,17,2],#[16,15,2,16,2]]
theorem reject21 : OddDual.Rejects record.model rows21 := by
  apply OddDual.of_rows (data:=data21) prepared <;> decide +kernel


set_option maxRecDepth 100000
set_option maxHeartbeats 0

def data22 : List (List Block × Array Nat) := rows22.zip [#[17,15,2,17,2],#[16,15,2,16,2],#[5,5,2,5,2],#[6,6,2,6,2]]
theorem reject22 : OddDual.Rejects record.model rows22 := by
  apply OddDual.of_rows (data:=data22) prepared <;> decide +kernel


set_option maxRecDepth 100000
set_option maxHeartbeats 0

def data23 : List (List Block × Array Nat) := rows23.zip [#[5,5,0,5,0],#[14,15,0,14,0],#[14,15,0,14,0],#[6,6,0,6,0]]
theorem reject23 : OddDual.Rejects record.model rows23 := by
  apply OddDual.of_rows (data:=data23) prepared <;> decide +kernel


set_option maxRecDepth 100000
set_option maxHeartbeats 0

def data24 : List (List Block × Array Nat) := rows24.zip [#[0,1,2,1,2],#[0,0,2,0,2],#[2,1,0,1,0],#[2,0,0,0,0]]
theorem reject24 : OddDual.Rejects record.model rows24 := by
  apply OddDual.of_rows (data:=data24) prepared <;> decide +kernel


set_option maxRecDepth 100000
set_option maxHeartbeats 0

def data25 : List (List Block × Array Nat) := rows25.zip [#[2,2,2,2,2],#[2,2,2,2,2],#[0,0,0,0,0],#[1,1,0,1,0]]
theorem reject25 : OddDual.Rejects record.model rows25 := by
  apply OddDual.of_rows (data:=data25) prepared <;> decide +kernel


set_option maxRecDepth 100000
set_option maxHeartbeats 0

def data26 : List (List Block × Array Nat) := rows26.zip [#[2,2,2,2,2],#[2,2,2,2,2],#[1,1,2,1,2],#[0,0,2,0,2]]
theorem reject26 : OddDual.Rejects record.model rows26 := by
  apply OddDual.of_rows (data:=data26) prepared <;> decide +kernel


set_option maxRecDepth 100000
set_option maxHeartbeats 0

theorem excluded {r : Record} (hr : r ∈ records) {m b}
    (hm : lookup 2 r.profile r.layout=some m) (hb : b∈bansFor m) : ¬Candidate m b := by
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
  · exact reject18
  · exact reject19
  · exact reject20
  · exact reject21
  · exact reject22
  · exact reject23
  · exact reject24
  · exact reject25
  · exact reject26
  · intro _ h; exact (List.not_mem_nil h).elim

end PolygonDissection.ExteriorPortWords.Search.Run2P0L164
#print axioms PolygonDissection.ExteriorPortWords.Search.Run2P0L164.excluded
