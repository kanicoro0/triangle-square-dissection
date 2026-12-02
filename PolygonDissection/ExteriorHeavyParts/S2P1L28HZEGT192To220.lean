import PolygonDissection.ExteriorHeavyParts.S2P1L28Data
import PolygonDissection.ExteriorAllBans
import PolygonDissection.ExteriorOddBan
import PolygonDissection.ExteriorPartitionRows
import PolygonDissection.ExteriorGroupedJobs
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS2P1L28.HZEGT192To220
open OddDual
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def c192 : List Block := [⟨24597,1,196671⟩,⟨98624,2,209088⟩]
def c193 : List Block := [⟨26647,1,210492⟩,⟨33032,2,118988⟩,⟨66720,1,166768⟩]
def c194 : List Block := [⟨26647,1,210492⟩,⟨98304,2,184320⟩]
def c195 : List Block := [⟨26647,1,210492⟩,⟨98624,2,209088⟩]
def c196 : List Block := [⟨26653,1,198195⟩,⟨98562,2,221379⟩]
def c197 : List Block := [⟨26653,1,198195⟩,⟨98624,2,209088⟩]
def c198 : List Block := [⟨26709,1,222783⟩,⟨33032,2,118988⟩,⟨66720,1,166768⟩]
def c199 : List Block := [⟨32768,2,20480⟩]
def c200 : List Block := [⟨33416,1,22988⟩,⟨83989,1,165439⟩]
def c201 : List Block := [⟨41226,2,188623⟩,⟨83989,1,165439⟩]
def c202 : List Block := [⟨49429,1,119039⟩,⟨70658,1,179971⟩]
def c203 : List Block := [⟨51221,1,22079⟩,⟨66184,1,166348⟩]
def c204 : List Block := [⟨51221,1,22079⟩,⟨66498,1,219395⟩]
def c205 : List Block := [⟨51221,1,22079⟩,⟨66690,1,179011⟩]
def c206 : List Block := [⟨51221,1,22079⟩,⟨74434,1,121283⟩]
def c207 : List Block := [⟨51485,1,120563⟩,⟨66240,1,190912⟩]
def c208 : List Block := [⟨57365,1,217151⟩,⟨66178,1,178627⟩]
def c209 : List Block := [⟨57365,1,217151⟩,⟨66690,1,179011⟩]
def c210 : List Block := [⟨57365,1,217151⟩,⟨70658,1,179971⟩]
def c211 : List Block := [⟨57623,1,188668⟩,⟨70664,1,167692⟩]
def c212 : List Block := [⟨57623,1,188668⟩,⟨70720,1,192256⟩]
def c213 : List Block := [⟨57623,1,188668⟩,⟨72744,1,166204⟩]
def c214 : List Block := [⟨57623,1,188668⟩,⟨72776,1,190732⟩]
def c215 : List Block := [⟨57685,1,176383⟩,⟨70658,1,179971⟩]
def c216 : List Block := [⟨57685,1,176383⟩,⟨70664,1,167692⟩]
def c217 : List Block := [⟨57685,1,176383⟩,⟨72714,1,178447⟩]
def c218 : List Block := [⟨57685,1,176383⟩,⟨72744,1,166204⟩]
def c219 : List Block := [⟨59421,1,218675⟩,⟨66178,1,178627⟩]
def c220 : List Block := [⟨65536,2,163840⟩]
def covers := [c192,c193,c194,c195,c196,c197,c198,c199,c200,c201,c202,c203,c204,c205,c206,c207,c208,c209,c210,c211,c212,c213,c214,c215,c216,c217,c218,c219,c220]
private def nodes : Array Node := #[.palette #[4,5,4,5,4,5,16,5,16,5,5,5,5,13,14,16,16],.dual ⟨#[0,0,0,0,0,0,0,0,0],16⟩,.dual ⟨#[0,0,0,0,0,0,0,0,0],128⟩,.dual ⟨#[-1,0,0,1,0,0,0,0,0],0⟩,.dual ⟨#[0,-1,-1,1,-1,1,1,1,-1],0⟩,.dual ⟨#[0,0,0,0,0,0,0,-1,-1],8192⟩,.dual ⟨#[0,0,-1,0,-1,1,1,0,0],0⟩,.pivot 9 [(⟨4,9,true⟩,6),(⟨5,9,false⟩,6)],.palette #[11,12,11,11,11,12,16,12,16,12,12,11,12,13,14,16,16],.dual ⟨#[0,0,0,0,0,0,0,0,0],256⟩,.dual ⟨#[-1,-1,-1,1,-1,1,1,-1,-1],0⟩,.dual ⟨#[0,0,0,0,0,0,0,-1,0],233471⟩,.dual ⟨#[0,0,0,0,0,0,0,0,0],4⟩,.dual ⟨#[0,0,0,1,-1,0,0,-1,0],32771⟩,.pivot 12 [(⟨6,12,false⟩,13),(⟨7,12,true⟩,13),(⟨12,15,true⟩,3)],.dual ⟨#[0,0,0,0,0,0,0,0,0],4096⟩,.pivot 0 [(⟨0,9,true⟩,15)],.pivot 6 [(⟨6,14,true⟩,2)],.pivot 0 [(⟨0,17,true⟩,15)],.palette #[13,13,13,16,13,6,6,6,13,6,12,6,12,13,14,13,16],.palette #[13,13,13,11,13,11,16,11,13,11,12,11,12,13,14,13,16],.palette #[13,13,13,16,13,16,6,6,13,6,12,12,12,13,14,13,16],.palette #[13,13,13,16,13,9,16,9,13,9,12,12,12,13,14,13,16],.palette #[13,16,13,11,13,11,13,11,13,11,12,11,12,13,14,13,16],.palette #[13,11,13,16,13,11,13,11,13,11,12,11,12,13,14,13,16],.palette #[13,16,13,16,13,9,13,9,13,9,12,12,12,13,14,13,16],.palette #[13,9,13,16,13,16,13,9,13,9,12,12,12,13,14,13,16],.dual ⟨#[0,0,0,0,0,0,0,0,-1],32767⟩]
private def groups : List PartitionJobs := [(c192,[((.cut 0),0)]),(c193,[((.cut 1),1),((.cut 13),2),((.cut 3),2),(.anchor,3),(.half,4)]),(c194,[((.cut 0),5)]),(c195,[((.cut 0),5)]),(c196,[((.cut 0),7)]),(c197,[((.cut 0),8)]),(c198,[((.cut 1),1),((.cut 13),2),((.cut 3),2),(.anchor,9),(.half,10)]),(c199,[((.cut 0),11)]),(c200,[((.cut 0),12)]),(c201,[((.cut 0),7)]),(c202,[((.cut 0),14)]),(c203,[((.cut 0),12)]),(c204,[((.cut 0),15)]),(c205,[((.cut 0),16)]),(c206,[((.cut 0),15)]),(c207,[((.cut 0),17)]),(c208,[((.cut 0),18)]),(c209,[((.cut 0),18)]),(c210,[((.cut 0),18)]),(c211,[((.cut 0),19)]),(c212,[((.cut 0),20)]),(c213,[((.cut 0),21)]),(c214,[((.cut 0),22)]),(c215,[((.cut 0),23)]),(c216,[((.cut 0),24)]),(c217,[((.cut 0),25)]),(c218,[((.cut 0),26)]),(c219,[((.cut 0),18)]),(c220,[((.cut 0),27)])]
private theorem checked : groups.all (partitionTest record.model nodes 4)=true := by decide +kernel
theorem rejects : Rejects record.model covers := rejects_partitionTests checked
def t192 : RejectedPartition record.model := ⟨c192,rejects _ (by decide +kernel)⟩
def t193 : RejectedPartition record.model := ⟨c193,rejects _ (by decide +kernel)⟩
def t194 : RejectedPartition record.model := ⟨c194,rejects _ (by decide +kernel)⟩
def t195 : RejectedPartition record.model := ⟨c195,rejects _ (by decide +kernel)⟩
def t196 : RejectedPartition record.model := ⟨c196,rejects _ (by decide +kernel)⟩
def t197 : RejectedPartition record.model := ⟨c197,rejects _ (by decide +kernel)⟩
def t198 : RejectedPartition record.model := ⟨c198,rejects _ (by decide +kernel)⟩
def t199 : RejectedPartition record.model := ⟨c199,rejects _ (by decide +kernel)⟩
def t200 : RejectedPartition record.model := ⟨c200,rejects _ (by decide +kernel)⟩
def t201 : RejectedPartition record.model := ⟨c201,rejects _ (by decide +kernel)⟩
def t202 : RejectedPartition record.model := ⟨c202,rejects _ (by decide +kernel)⟩
def t203 : RejectedPartition record.model := ⟨c203,rejects _ (by decide +kernel)⟩
def t204 : RejectedPartition record.model := ⟨c204,rejects _ (by decide +kernel)⟩
def t205 : RejectedPartition record.model := ⟨c205,rejects _ (by decide +kernel)⟩
def t206 : RejectedPartition record.model := ⟨c206,rejects _ (by decide +kernel)⟩
def t207 : RejectedPartition record.model := ⟨c207,rejects _ (by decide +kernel)⟩
def t208 : RejectedPartition record.model := ⟨c208,rejects _ (by decide +kernel)⟩
def t209 : RejectedPartition record.model := ⟨c209,rejects _ (by decide +kernel)⟩
def t210 : RejectedPartition record.model := ⟨c210,rejects _ (by decide +kernel)⟩
def t211 : RejectedPartition record.model := ⟨c211,rejects _ (by decide +kernel)⟩
def t212 : RejectedPartition record.model := ⟨c212,rejects _ (by decide +kernel)⟩
def t213 : RejectedPartition record.model := ⟨c213,rejects _ (by decide +kernel)⟩
def t214 : RejectedPartition record.model := ⟨c214,rejects _ (by decide +kernel)⟩
def t215 : RejectedPartition record.model := ⟨c215,rejects _ (by decide +kernel)⟩
def t216 : RejectedPartition record.model := ⟨c216,rejects _ (by decide +kernel)⟩
def t217 : RejectedPartition record.model := ⟨c217,rejects _ (by decide +kernel)⟩
def t218 : RejectedPartition record.model := ⟨c218,rejects _ (by decide +kernel)⟩
def t219 : RejectedPartition record.model := ⟨c219,rejects _ (by decide +kernel)⟩
def t220 : RejectedPartition record.model := ⟨c220,rejects _ (by decide +kernel)⟩
end PolygonDissection.ExteriorPortWords.Search.HeavyS2P1L28.HZEGT192To220
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS2P1L28.HZEGT192To220.rejects
