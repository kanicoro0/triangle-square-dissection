import PolygonDissection.ExteriorHeavyParts.S2P2L87Data
import PolygonDissection.ExteriorAllBans
import PolygonDissection.ExteriorOddBan
import PolygonDissection.ExteriorPartitionRows
import PolygonDissection.ExteriorGroupedJobs
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS2P2L87.ZEGT156To210
open OddDual
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def c156 : List Block := [⟨2069,1,99903⟩,⟨90176,2,118784⟩]
def c159 : List Block := [⟨2069,1,99903⟩,⟨122944,2,98304⟩]
def c160 : List Block := [⟨2069,1,99903⟩,⟨123146,2,123087⟩]
def c163 : List Block := [⟨2327,1,100092⟩,⟨90176,2,118784⟩]
def c165 : List Block := [⟨2327,1,100092⟩,⟨122944,2,98304⟩]
def c167 : List Block := [⟨2389,1,124671⟩,⟨81920,2,176128⟩]
def c176 : List Block := [⟨8842,1,199119⟩,⟨116757,1,222783⟩]
def c177 : List Block := [⟨8898,1,223683⟩,⟨116757,1,222783⟩]
def c178 : List Block := [⟨9130,1,198975⟩,⟨116757,1,222783⟩]
def c179 : List Block := [⟨9162,1,223503⟩,⟨116757,1,222783⟩]
def c180 : List Block := [⟨16384,2,12288⟩,⟨43351,1,177916⟩]
def c181 : List Block := [⟨16384,2,12288⟩,⟨100693,1,210687⟩]
def c182 : List Block := [⟨16384,2,12288⟩,⟨108887,1,14076⟩]
def c183 : List Block := [⟨17026,1,14787⟩,⟨43093,1,177727⟩]
def c184 : List Block := [⟨17026,1,14787⟩,⟨108629,1,13887⟩]
def c185 : List Block := [⟨17290,1,14607⟩,⟨43093,1,177727⟩]
def c186 : List Block := [⟨17290,1,14607⟩,⟨108629,1,13887⟩]
def c198 : List Block := [⟨26709,1,185919⟩,⟨66178,1,166339⟩]
def c199 : List Block := [⟨26709,1,185919⟩,⟨66442,1,166159⟩]
def c200 : List Block := [⟨26709,1,185919⟩,⟨98946,1,186819⟩]
def c201 : List Block := [⟨26709,1,185919⟩,⟨99210,1,186639⟩]
def c202 : List Block := [⟨26967,1,186108⟩,⟨65536,2,163840⟩]
def c204 : List Block := [⟨59415,1,190012⟩,⟨66184,1,166348⟩]
def c205 : List Block := [⟨59415,1,190012⟩,⟨66240,1,190912⟩]
def c206 : List Block := [⟨59415,1,190012⟩,⟨66472,1,166204⟩]
def c207 : List Block := [⟨59415,1,190012⟩,⟨66504,1,190732⟩]
def c208 : List Block := [⟨59477,1,165439⟩,⟨66178,1,166339⟩]
def c209 : List Block := [⟨59477,1,165439⟩,⟨66442,1,166159⟩]
def c210 : List Block := [⟨59679,1,190192⟩,⟨65536,2,163840⟩]
def covers := [c156,c159,c160,c163,c165,c167,c176,c177,c178,c179,c180,c181,c182,c183,c184,c185,c186,c198,c199,c200,c201,c202,c204,c205,c206,c207,c208,c209,c210]
private def nodes : Array Node := #[.dual ⟨#[0,0,0,0,0,0,0,0,0],32768⟩,.dual ⟨#[0,0,-1,0,0,1,0,0,0],0⟩,.pivot 9 [(⟨4,9,true⟩,1),(⟨5,9,false⟩,1)],.dual ⟨#[0,0,0,0,-1,0,1,-1,-1],16384⟩,.palette #[16,13,16,13,16,6,6,9,6,9,6,16,6,13,16,16,16],.palette #[16,13,16,12,16,12,13,9,12,9,12,16,12,13,16,16,16],.palette #[16,13,16,13,16,13,6,9,9,9,6,16,6,13,16,16,16],.palette #[16,13,16,13,16,12,13,9,9,9,12,16,12,13,16,16,16],.dual ⟨#[0,0,0,0,-1,0,1,-1,0],16384⟩,.palette #[13,14,13,16,13,16,13,9,16,9,16,13,16,13,14,13,16],.palette #[13,14,13,12,13,12,13,9,12,9,12,13,12,13,14,13,13],.palette #[13,14,13,14,13,16,13,9,9,9,16,13,16,13,14,13,16],.palette #[13,14,13,14,13,12,13,9,9,9,12,13,12,13,14,13,13],.palette #[13,16,13,15,13,15,13,9,15,9,15,13,15,13,13,15,16],.palette #[13,16,13,16,13,15,13,9,9,9,15,13,15,13,13,15,16],.palette #[13,16,13,12,13,12,13,9,12,9,12,13,12,13,13,16,16],.palette #[13,16,13,16,13,12,13,9,9,9,12,13,12,13,13,16,16],.dual ⟨#[0,0,0,0,-1,0,1,0,-1],8195⟩,.palette #[13,13,13,16,13,6,6,9,6,9,6,13,6,13,13,13,16],.palette #[13,13,13,12,13,12,16,9,12,9,12,13,12,13,13,13,16],.palette #[13,13,13,16,13,16,6,9,9,9,6,13,6,13,13,13,16],.palette #[13,13,13,16,13,12,16,9,9,9,12,13,12,13,13,13,16],.palette #[11,16,11,12,11,12,11,9,12,9,12,11,12,11,11,11,16],.palette #[11,16,11,16,11,12,11,9,9,9,12,11,12,11,11,11,16],.dual ⟨#[0,0,0,0,-1,0,1,0,-1],4111⟩]
private def groups : List PartitionJobs := [(c156,[((.cut 0),0)]),(c159,[((.cut 0),0)]),(c160,[((.cut 0),2)]),(c163,[((.cut 0),0)]),(c165,[((.cut 0),0)]),(c167,[((.cut 0),3)]),(c176,[((.cut 0),4)]),(c177,[((.cut 0),5)]),(c178,[((.cut 0),6)]),(c179,[((.cut 0),7)]),(c180,[((.cut 0),8)]),(c181,[((.cut 0),8)]),(c182,[((.cut 0),8)]),(c183,[((.cut 0),9)]),(c184,[((.cut 0),10)]),(c185,[((.cut 0),11)]),(c186,[((.cut 0),12)]),(c198,[((.cut 0),13)]),(c199,[((.cut 0),14)]),(c200,[((.cut 0),15)]),(c201,[((.cut 0),16)]),(c202,[((.cut 0),17)]),(c204,[((.cut 0),18)]),(c205,[((.cut 0),19)]),(c206,[((.cut 0),20)]),(c207,[((.cut 0),21)]),(c208,[((.cut 0),22)]),(c209,[((.cut 0),23)]),(c210,[((.cut 0),24)])]
private theorem checked : groups.all (partitionTest record.model nodes 4)=true := by decide +kernel
theorem rejects : Rejects record.model covers := rejects_partitionTests checked
def t156 : RejectedPartition record.model := ⟨c156,rejects _ (by decide +kernel)⟩
def t159 : RejectedPartition record.model := ⟨c159,rejects _ (by decide +kernel)⟩
def t160 : RejectedPartition record.model := ⟨c160,rejects _ (by decide +kernel)⟩
def t163 : RejectedPartition record.model := ⟨c163,rejects _ (by decide +kernel)⟩
def t165 : RejectedPartition record.model := ⟨c165,rejects _ (by decide +kernel)⟩
def t167 : RejectedPartition record.model := ⟨c167,rejects _ (by decide +kernel)⟩
def t176 : RejectedPartition record.model := ⟨c176,rejects _ (by decide +kernel)⟩
def t177 : RejectedPartition record.model := ⟨c177,rejects _ (by decide +kernel)⟩
def t178 : RejectedPartition record.model := ⟨c178,rejects _ (by decide +kernel)⟩
def t179 : RejectedPartition record.model := ⟨c179,rejects _ (by decide +kernel)⟩
def t180 : RejectedPartition record.model := ⟨c180,rejects _ (by decide +kernel)⟩
def t181 : RejectedPartition record.model := ⟨c181,rejects _ (by decide +kernel)⟩
def t182 : RejectedPartition record.model := ⟨c182,rejects _ (by decide +kernel)⟩
def t183 : RejectedPartition record.model := ⟨c183,rejects _ (by decide +kernel)⟩
def t184 : RejectedPartition record.model := ⟨c184,rejects _ (by decide +kernel)⟩
def t185 : RejectedPartition record.model := ⟨c185,rejects _ (by decide +kernel)⟩
def t186 : RejectedPartition record.model := ⟨c186,rejects _ (by decide +kernel)⟩
def t198 : RejectedPartition record.model := ⟨c198,rejects _ (by decide +kernel)⟩
def t199 : RejectedPartition record.model := ⟨c199,rejects _ (by decide +kernel)⟩
def t200 : RejectedPartition record.model := ⟨c200,rejects _ (by decide +kernel)⟩
def t201 : RejectedPartition record.model := ⟨c201,rejects _ (by decide +kernel)⟩
def t202 : RejectedPartition record.model := ⟨c202,rejects _ (by decide +kernel)⟩
def t204 : RejectedPartition record.model := ⟨c204,rejects _ (by decide +kernel)⟩
def t205 : RejectedPartition record.model := ⟨c205,rejects _ (by decide +kernel)⟩
def t206 : RejectedPartition record.model := ⟨c206,rejects _ (by decide +kernel)⟩
def t207 : RejectedPartition record.model := ⟨c207,rejects _ (by decide +kernel)⟩
def t208 : RejectedPartition record.model := ⟨c208,rejects _ (by decide +kernel)⟩
def t209 : RejectedPartition record.model := ⟨c209,rejects _ (by decide +kernel)⟩
def t210 : RejectedPartition record.model := ⟨c210,rejects _ (by decide +kernel)⟩
end PolygonDissection.ExteriorPortWords.Search.HeavyS2P2L87.ZEGT156To210
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS2P2L87.ZEGT156To210.rejects
