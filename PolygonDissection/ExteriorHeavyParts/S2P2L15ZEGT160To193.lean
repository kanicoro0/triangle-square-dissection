import PolygonDissection.ExteriorHeavyParts.S2P2L15Data
import PolygonDissection.ExteriorAllBans
import PolygonDissection.ExteriorOddBan
import PolygonDissection.ExteriorPartitionRows
import PolygonDissection.ExteriorGroupedJobs
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS2P2L15.ZEGT160To193
open OddDual
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def c160 : List Block := [⟨2069,1,1599⟩,⟨8194,2,208899⟩,⟨50120,1,211212⟩]
def c161 : List Block := [⟨2069,1,1599⟩,⟨8200,2,196620⟩,⟨17056,1,23024⟩]
def c162 : List Block := [⟨2069,1,1599⟩,⟨8200,2,196620⟩,⟨33730,1,219395⟩]
def c163 : List Block := [⟨2069,1,1599⟩,⟨8200,2,196620⟩,⟨50082,1,223539⟩]
def c164 : List Block := [⟨2069,1,1599⟩,⟨8200,2,196620⟩,⟨50114,1,198915⟩]
def c165 : List Block := [⟨2069,1,1599⟩,⟨8200,2,196620⟩,⟨50144,1,211248⟩]
def c166 : List Block := [⟨2069,1,1599⟩,⟨8256,2,221184⟩,⟨17320,1,121148⟩]
def c167 : List Block := [⟨2069,1,1599⟩,⟨8256,2,221184⟩,⟨33410,1,178627⟩]
def c168 : List Block := [⟨2069,1,1599⟩,⟨8256,2,221184⟩,⟨49800,1,186828⟩]
def c169 : List Block := [⟨2069,1,1599⟩,⟨8256,2,221184⟩,⟨50058,1,223503⟩]
def c170 : List Block := [⟨2069,1,1599⟩,⟨8842,1,211407⟩,⟨16672,2,119024⟩]
def c171 : List Block := [⟨2069,1,1599⟩,⟨8842,1,211407⟩,⟨49152,2,184320⟩]
def c172 : List Block := [⟨2069,1,1599⟩,⟨8842,1,211407⟩,⟨49472,2,209088⟩]
def c173 : List Block := [⟨2069,1,1599⟩,⟨8872,1,199164⟩,⟨16384,2,20480⟩]
def c174 : List Block := [⟨2069,1,1599⟩,⟨8872,1,199164⟩,⟨49472,2,209088⟩]
def c175 : List Block := [⟨2069,1,1599⟩,⟨8904,1,223692⟩,⟨16672,2,119024⟩]
def c176 : List Block := [⟨2069,1,1599⟩,⟨8904,1,223692⟩,⟨49152,2,184320⟩]
def c177 : List Block := [⟨2069,1,1599⟩,⟨9162,1,186639⟩,⟨16384,2,20480⟩]
def c178 : List Block := [⟨2069,1,1599⟩,⟨9162,1,186639⟩,⟨32768,2,163840⟩]
def c179 : List Block := [⟨2069,1,1599⟩,⟨9162,1,186639⟩,⟨49152,2,184320⟩]
def c180 : List Block := [⟨2069,1,1599⟩,⟨16384,2,20480⟩,⟨33416,1,166348⟩]
def c181 : List Block := [⟨2069,1,1599⟩,⟨16384,2,20480⟩,⟨33730,1,219395⟩]
def c182 : List Block := [⟨2069,1,1599⟩,⟨16384,2,20480⟩,⟨41666,1,121283⟩]
def c183 : List Block := [⟨2069,1,1599⟩,⟨16384,2,20480⟩,⟨41930,1,22799⟩]
def c184 : List Block := [⟨2069,1,1599⟩,⟨16648,2,118988⟩,⟨33410,1,178627⟩]
def c186 : List Block := [⟨2069,1,1599⟩,⟨16648,2,118988⟩,⟨41666,1,121283⟩]
def c187 : List Block := [⟨2069,1,1599⟩,⟨17032,1,22988⟩,⟨32768,2,163840⟩]
def c188 : List Block := [⟨2069,1,1599⟩,⟨24584,2,217100⟩,⟨33410,1,178627⟩]
def c190 : List Block := [⟨2069,1,1599⟩,⟨24584,2,217100⟩,⟨33730,1,219395⟩]
def c191 : List Block := [⟨2069,1,1599⟩,⟨24904,2,176332⟩,⟨33440,1,166384⟩]
def c192 : List Block := [⟨2069,1,1599⟩,⟨24904,2,176332⟩,⟨37920,1,167728⟩]
def c193 : List Block := [⟨2069,1,1599⟩,⟨25514,1,190783⟩,⟨32768,2,163840⟩]
def covers := [c160,c161,c162,c163,c164,c165,c166,c167,c168,c169,c170,c171,c172,c173,c174,c175,c176,c177,c178,c179,c180,c181,c182,c183,c184,c186,c187,c188,c190,c191,c192,c193]
private def nodes : Array Node := #[.dual ⟨#[0,-1,0,0,-1,1,1,0,0],0⟩,.dual ⟨#[0,0,0,0,0,0,0,0,0],16⟩,.dual ⟨#[0,0,0,0,0,0,0,0,0],1⟩,.palette #[4,15,4,3,4,15,6,15,15,15,6,11,6,13,15,15],.palette #[11,15,11,5,11,5,13,14,14,14,15,11,15,13,14,15],.dual ⟨#[0,0,0,0,0,0,0,0,0],4⟩,.dual ⟨#[0,0,-1,0,-1,1,1,0,0],0⟩,.pivot 9 [(⟨4,9,true⟩,6),(⟨5,9,false⟩,6)],.pivot 1 [(⟨1,3,false⟩,7)],.palette #[4,13,4,13,4,5,15,13,14,13,15,11,15,13,14,15],.dual ⟨#[0,0,0,0,0,0,0,-1,-1],8192⟩,.palette #[11,15,11,5,11,5,15,13,15,13,15,11,15,13,14,15],.palette #[11,12,11,5,11,5,15,13,15,13,12,11,12,13,15,15],.dual ⟨#[-1,1,-1,0,0,1,0,0,0],0⟩,.pivot 9 [(⟨4,9,true⟩,13),(⟨5,9,false⟩,13)],.pivot 1 [(⟨1,3,false⟩,14)],.dual ⟨#[0,0,0,0,-1,0,1,-1,0],8192⟩,.palette #[4,13,4,13,4,13,6,13,13,13,6,11,6,13,13,15]]
private def groups : List PartitionJobs := [(c160,[((.cut 0),0)]),(c161,[((.cut 0),1)]),(c162,[((.cut 0),2)]),(c163,[((.cut 0),3)]),(c164,[((.cut 0),2)]),(c165,[((.cut 0),1)]),(c166,[((.cut 0),4)]),(c167,[((.cut 0),2)]),(c168,[((.cut 0),5)]),(c169,[((.cut 0),8)]),(c170,[((.cut 0),9)]),(c171,[((.cut 0),10)]),(c172,[((.cut 0),8)]),(c173,[((.cut 0),11)]),(c174,[((.cut 0),12)]),(c175,[((.cut 0),5)]),(c176,[((.cut 0),5)]),(c177,[((.cut 0),15)]),(c178,[((.cut 0),15)]),(c179,[((.cut 0),8)]),(c180,[((.cut 0),5)]),(c181,[((.cut 0),2)]),(c182,[((.cut 0),2)]),(c183,[((.cut 0),16)]),(c184,[((.cut 0),2)]),(c186,[((.cut 0),2)]),(c187,[((.cut 0),5)]),(c188,[((.cut 0),2)]),(c190,[((.cut 0),2)]),(c191,[((.cut 0),6)]),(c192,[((.cut 0),6)]),(c193,[((.cut 0),17)])]
private theorem checked : groups.all (partitionTest record.model nodes 4)=true := by decide +kernel
theorem rejects : Rejects record.model covers := rejects_partitionTests checked
def t160 : RejectedPartition record.model := ⟨c160,rejects _ (by decide +kernel)⟩
def t161 : RejectedPartition record.model := ⟨c161,rejects _ (by decide +kernel)⟩
def t162 : RejectedPartition record.model := ⟨c162,rejects _ (by decide +kernel)⟩
def t163 : RejectedPartition record.model := ⟨c163,rejects _ (by decide +kernel)⟩
def t164 : RejectedPartition record.model := ⟨c164,rejects _ (by decide +kernel)⟩
def t165 : RejectedPartition record.model := ⟨c165,rejects _ (by decide +kernel)⟩
def t166 : RejectedPartition record.model := ⟨c166,rejects _ (by decide +kernel)⟩
def t167 : RejectedPartition record.model := ⟨c167,rejects _ (by decide +kernel)⟩
def t168 : RejectedPartition record.model := ⟨c168,rejects _ (by decide +kernel)⟩
def t169 : RejectedPartition record.model := ⟨c169,rejects _ (by decide +kernel)⟩
def t170 : RejectedPartition record.model := ⟨c170,rejects _ (by decide +kernel)⟩
def t171 : RejectedPartition record.model := ⟨c171,rejects _ (by decide +kernel)⟩
def t172 : RejectedPartition record.model := ⟨c172,rejects _ (by decide +kernel)⟩
def t173 : RejectedPartition record.model := ⟨c173,rejects _ (by decide +kernel)⟩
def t174 : RejectedPartition record.model := ⟨c174,rejects _ (by decide +kernel)⟩
def t175 : RejectedPartition record.model := ⟨c175,rejects _ (by decide +kernel)⟩
def t176 : RejectedPartition record.model := ⟨c176,rejects _ (by decide +kernel)⟩
def t177 : RejectedPartition record.model := ⟨c177,rejects _ (by decide +kernel)⟩
def t178 : RejectedPartition record.model := ⟨c178,rejects _ (by decide +kernel)⟩
def t179 : RejectedPartition record.model := ⟨c179,rejects _ (by decide +kernel)⟩
def t180 : RejectedPartition record.model := ⟨c180,rejects _ (by decide +kernel)⟩
def t181 : RejectedPartition record.model := ⟨c181,rejects _ (by decide +kernel)⟩
def t182 : RejectedPartition record.model := ⟨c182,rejects _ (by decide +kernel)⟩
def t183 : RejectedPartition record.model := ⟨c183,rejects _ (by decide +kernel)⟩
def t184 : RejectedPartition record.model := ⟨c184,rejects _ (by decide +kernel)⟩
def t186 : RejectedPartition record.model := ⟨c186,rejects _ (by decide +kernel)⟩
def t187 : RejectedPartition record.model := ⟨c187,rejects _ (by decide +kernel)⟩
def t188 : RejectedPartition record.model := ⟨c188,rejects _ (by decide +kernel)⟩
def t190 : RejectedPartition record.model := ⟨c190,rejects _ (by decide +kernel)⟩
def t191 : RejectedPartition record.model := ⟨c191,rejects _ (by decide +kernel)⟩
def t192 : RejectedPartition record.model := ⟨c192,rejects _ (by decide +kernel)⟩
def t193 : RejectedPartition record.model := ⟨c193,rejects _ (by decide +kernel)⟩
end PolygonDissection.ExteriorPortWords.Search.HeavyS2P2L15.ZEGT160To193
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS2P2L15.ZEGT160To193.rejects
