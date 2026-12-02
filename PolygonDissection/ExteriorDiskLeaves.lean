import PolygonDissection.ExteriorIndexedSites
import PolygonDissection.ExteriorWordNaming

namespace PolygonDissection.ExteriorPortWords
open private diskData from PolygonDissection.ExteriorRunModels
set_option maxRecDepth 12000

/-- Literal side number of each boundary interval in the selected word. -/
def sideNumbers (w : Word) := w.zipIdx.flatMap fun (s,i) => List.replicate (1+s.interior.length) i

theorem sideNumbers_length (w : Word) : (sideNumbers w).length=(letters w).length := by
  rw [← tagged_letters,List.length_map]
  simp only [sideNumbers,sites,List.length_flatMap,List.map_map,Function.comp_def]
  congr 1
  apply List.map_congr_left
  rintro ⟨s,i⟩ _
  simp [Nat.add_comm]

def diskLeaves (disk : Bool) (w : Word) (offset : Nat) : List Leaf :=
  (sideNumbers w).zipIdx.map fun (side,i) =>
    ⟨offset+i,offset+(i+1)%(sites w).length,(if disk then 1 else 0),
      side+(if disk then 3 else 0),false⟩

theorem diskLeaves_length (d : Bool) (w : Word) (offset : Nat) :
    (diskLeaves d w offset).length=(letters w).length := by simp [diskLeaves,sideNumbers_length]

theorem diskLeaves_read (d : Bool) (w : Word) (offset : Nat) (i : Fin (letters w).length) :
    (diskLeaves d w offset)[i.val]! = Leaf.mk (offset+i.val) (offset+(cyclicNext i).val)
      (if d then 1 else 0) ((sideNumbers w)[i.val]!+(if d then 3 else 0)) false := by
  have h : i.val<(sideNumbers w).length := by rw [sideNumbers_length]; exact i.isLt
  have sz : (sites w).length=(letters w).length := by rw [← tagged_letters,List.length_map]
  have he : i.val<(diskLeaves d w offset).length := by rw [diskLeaves_length]; exact i.isLt
  rw [getElem!_pos (diskLeaves d w offset) _ he]
  simp [diskLeaves,List.getElem_zipIdx,cyclicNext,sz,getElem!_pos (sideNumbers w) i.val h]

private theorem disk_size (d : Bool) (w : Word) (f base : Nat) :
    (diskData d w f base).1.size=(diskVertices d w f).length := by
  simp [diskData,Id.run,diskVertices]

theorem base_leaves (i j ft fs : Nat) : (base (i,j,ft,fs)).1.leaves =
    diskLeaves false triangleWords[i]! 0 ++
    diskLeaves true squareWords[j]! (diskVertices false triangleWords[i]! ft).length := by
  change diskLeaves false _ 0 ++ diskLeaves true _ (diskData false _ ft 0).1.size = _
  rw [disk_size]

theorem base_stops (i j ft fs : Nat) : (base (i,j,ft,fs)).2 =
    (List.range ft).map ((letters triangleWords[i]!).length+·) ++
    (List.range fs).map ((diskVertices false triangleWords[i]! ft).length+(letters squareWords[j]!).length+·) := by
  have h (w : Word) : (sites w).length=(letters w).length := by rw [← tagged_letters,List.length_map]
  change (List.range ft).map (fun k => 0+(_ : List Site).length+k) ++
    (List.range fs).map (fun k => (diskData false triangleWords[i]! ft 0).1.size+(_ : List Site).length+k)=_
  simp only [List.length_map,Nat.zero_add,h,disk_size]

end PolygonDissection.ExteriorPortWords
#print axioms PolygonDissection.ExteriorPortWords.diskLeaves_read
#print axioms PolygonDissection.ExteriorPortWords.base_leaves
#print axioms PolygonDissection.ExteriorPortWords.base_stops
