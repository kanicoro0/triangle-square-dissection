import PolygonDissection.ExteriorMaskCertificate

namespace PolygonDissection.ExteriorPortWords.Search.Run2P0L128
open WeightMasks
set_option maxRecDepth 100000
set_option maxHeartbeats 0

def record : Record :=
  ⟨0,128,⟨#[⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,3,-6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,2,6⟩,⟨true,2,0⟩,⟨true,2,0⟩],[⟨0,1,0,0,false⟩,⟨1,2,0,0,false⟩,⟨2,3,0,1,false⟩,⟨3,4,0,1,false⟩,⟨4,5,0,2,false⟩,⟨5,0,0,2,false⟩,⟨7,8,1,3,false⟩,⟨8,9,1,3,false⟩,⟨9,10,1,4,false⟩,⟨10,11,1,5,false⟩,⟨11,12,1,5,false⟩,⟨12,7,1,6,false⟩,⟨15,16,2,7,false⟩,⟨13,15,2,7,true⟩,⟨16,13,2,7,true⟩,⟨8,11,3,8,false⟩,⟨14,8,3,8,true⟩,⟨11,14,3,8,true⟩],4⟩,
   []⟩

def records := [record]
theorem model_eq : lookup 2 0 128=some record.model := by decide +kernel

end PolygonDissection.ExteriorPortWords.Search.Run2P0L128
