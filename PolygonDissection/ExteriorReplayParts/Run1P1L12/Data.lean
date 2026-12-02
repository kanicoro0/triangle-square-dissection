import PolygonDissection.ExteriorHeavyParts.S1P1L12Data
namespace PolygonDissection.ExteriorPortWords.Search.Run1P1L12
def record : Record :=
  ⟨1,12,⟨#[⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,2,-6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,2,9⟩,⟨true,2,9⟩,⟨true,3,6⟩,⟨false,2,0⟩,⟨false,2,0⟩],[⟨0,1,0,0,false⟩,⟨1,2,0,0,false⟩,⟨2,3,0,1,false⟩,⟨3,4,0,1,false⟩,⟨4,5,0,2,false⟩,⟨5,0,0,2,false⟩,⟨7,8,1,3,false⟩,⟨8,9,1,3,false⟩,⟨9,10,1,4,false⟩,⟨10,11,1,5,false⟩,⟨11,7,1,6,false⟩,⟨13,14,2,7,false⟩,⟨6,13,2,7,true⟩,⟨14,6,2,7,true⟩],3⟩,
   []⟩
def records := [record]
theorem model_eq : lookup 1 1 12=some record.model := HeavyS1P1L12.model_eq
end PolygonDissection.ExteriorPortWords.Search.Run1P1L12
