import PolygonDissection.ExteriorHeavyParts.S1P22L12Data
namespace PolygonDissection.ExteriorPortWords.Search.Run1P22L12
def record : Record :=
  ⟨22,12,⟨#[⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,3,6⟩,⟨true,2,0⟩,⟨true,2,0⟩],[⟨0,1,0,0,false⟩,⟨1,2,0,0,false⟩,⟨2,3,0,0,false⟩,⟨3,4,0,1,false⟩,⟨4,5,0,1,false⟩,⟨5,6,0,2,false⟩,⟨6,0,0,2,false⟩,⟨7,8,1,3,false⟩,⟨8,9,1,3,false⟩,⟨9,10,1,4,false⟩,⟨10,11,1,5,false⟩,⟨11,12,1,5,false⟩,⟨12,7,1,6,false⟩,⟨15,16,2,7,false⟩,⟨13,15,2,7,true⟩,⟨16,13,2,7,true⟩],3⟩,
   []⟩
def records := [record]
theorem model_eq : lookup 1 22 12=some record.model := HeavyS1P22L12.model_eq
end PolygonDissection.ExteriorPortWords.Search.Run1P22L12
