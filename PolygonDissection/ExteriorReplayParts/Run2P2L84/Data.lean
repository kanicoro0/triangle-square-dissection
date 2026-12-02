import PolygonDissection.ExteriorMaskCertificate

namespace PolygonDissection.ExteriorPortWords.Search.Run2P2L84
open WeightMasks
set_option maxRecDepth 100000
set_option maxHeartbeats 0

def record : Record :=
  ⟨2,84,⟨#[⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,2,-6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,1,3⟩,⟨true,3,12⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨false,2,0⟩,⟨false,2,0⟩],[⟨0,1,0,0,false⟩,⟨1,2,0,0,false⟩,⟨2,3,0,1,false⟩,⟨3,4,0,1,false⟩,⟨4,5,0,2,false⟩,⟨5,0,0,2,false⟩,⟨7,8,1,3,false⟩,⟨8,9,1,3,false⟩,⟨9,10,1,4,false⟩,⟨10,11,1,5,false⟩,⟨11,12,1,5,false⟩,⟨12,7,1,6,false⟩,⟨14,15,2,7,false⟩,⟨6,14,2,7,true⟩,⟨15,6,2,7,true⟩,⟨8,11,3,8,false⟩,⟨13,8,3,8,true⟩,⟨11,13,3,8,true⟩],4⟩,
   []⟩

def records := [record]
theorem model_eq : lookup 2 2 84=some record.model := by decide +kernel

end PolygonDissection.ExteriorPortWords.Search.Run2P2L84
