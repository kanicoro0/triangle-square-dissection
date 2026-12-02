import PolygonDissection.ExteriorMaskCertificate

namespace PolygonDissection.ExteriorPortWords.Search.Run0P220L0
open WeightMasks
set_option maxRecDepth 100000
set_option maxHeartbeats 0

def record : Record :=
  ⟨220,0,⟨#[⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨true,1,3⟩,⟨true,3,12⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩],[⟨0,1,0,0,false⟩,⟨1,2,0,0,false⟩,⟨2,3,0,0,false⟩,⟨3,4,0,1,false⟩,⟨4,5,0,1,false⟩,⟨5,6,0,2,false⟩,⟨6,0,0,2,false⟩,⟨7,8,1,3,false⟩,⟨8,9,1,3,false⟩,⟨9,10,1,3,false⟩,⟨10,11,1,4,false⟩,⟨11,12,1,5,false⟩,⟨12,13,1,5,false⟩,⟨13,7,1,6,false⟩],2⟩,
   [#[-1,1,-1,1,1,0,-1],#[-1,0,-1,1,1,1,-1],#[-1,-1,0,1,1,1,-1]]⟩

def records := [record]
theorem model_eq : lookup 0 220 0=some record.model := by decide +kernel

end PolygonDissection.ExteriorPortWords.Search.Run0P220L0
