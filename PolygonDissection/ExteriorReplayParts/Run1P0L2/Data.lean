import PolygonDissection.ExteriorSlicedReplay

namespace PolygonDissection.ExteriorPortWords.Search.Run1P0L2
set_option maxRecDepth 100000
set_option maxHeartbeats 0

def record : Record :=
  ⟨0,2,⟨#[⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,3,-6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,2,9⟩,⟨true,2,9⟩,⟨true,2,6⟩,⟨true,2,0⟩],[⟨0,1,0,0,false⟩,⟨1,2,0,0,false⟩,⟨2,3,0,1,false⟩,⟨3,4,0,1,false⟩,⟨4,5,0,2,false⟩,⟨5,0,0,2,false⟩,⟨7,8,1,3,false⟩,⟨8,9,1,3,false⟩,⟨9,10,1,4,false⟩,⟨10,11,1,5,false⟩,⟨11,7,1,6,false⟩,⟨8,13,2,7,false⟩,⟨12,8,2,7,true⟩,⟨13,12,2,7,true⟩],3⟩,
   [#[0,0,-1,1,1,-1,-1,-1],#[0,-1,-1,1,1,1,-1,-1],#[1,-1,-1,1,1,-1,-1,-1],#[-1,1,-1,1,1,-1,-1,-1],#[-1,0,-1,1,1,1,-1,-1],#[0,0,-1,1,-1,-1,1,-1],#[0,-1,-1,1,-1,1,1,-1],#[1,-1,-1,1,-1,-1,1,-1],#[-1,1,-1,1,-1,-1,1,-1],#[-1,0,-1,1,-1,1,1,-1],#[0,-1,0,1,1,-1,-1,-1],#[-1,-1,1,1,1,-1,-1,-1],#[-1,-1,0,1,1,1,-1,-1],#[0,-1,0,1,-1,-1,1,-1],#[-1,-1,1,1,-1,-1,1,-1],#[-1,-1,0,1,-1,1,1,-1],#[-1,0,0,1,1,-1,-1,-1],#[-1,0,0,1,-1,-1,1,-1],#[0,0,1,0,-1,0,-1,0],#[0,1,0,0,-1,0,-1,0],#[1,0,0,0,-1,0,-1,0],#[0,-1,0,1,1,0,-1,0],#[0,0,-1,1,1,0,-1,0],#[-1,0,0,1,1,0,-1,0]]⟩

def records := [record]
theorem model_eq : lookup 1 0 2=some record.model := by decide +kernel

end PolygonDissection.ExteriorPortWords.Search.Run1P0L2
