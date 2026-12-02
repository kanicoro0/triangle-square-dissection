import PolygonDissection.LeafRawStopsProfile
import PolygonDissection.ExteriorLetterCover
import PolygonDissection.LeafRawTriangleKernel
import PolygonDissection.CellKernelWord

namespace PolygonDissection.ExteriorPortWords
open Set ProblemStatement CommonEdgeOwners LeafRawPlacement LeafRawTargetProfile
open CellKernelCount CellKernelMarking CellKernelIntervals CellKernelWord CellKernelOrders
open CellOwnerWitness CellKernelFaces CellAngularFiber
noncomputable section
open scoped Classical

variable {P : Fin 3 → Set Plane}
variable (t : Raw (withExterior (triangle unitAreaSide) P))
local notation "D" => t.data
local notation "R" => keep D triangleCorners
local notation "K" => Retained D R

/-- Every starting dart on the actual triangle boundary yields a full
table word up to rotation. The index order is the geometric boundary order. -/
theorem actual_triangle_word (f : Fin 3 → RigidMotion)
    (hp : ∀ i, SimplePolygon (P i)) (ct : (⋃ i,P i)=triangle unitAreaSide)
    (cs : (⋃ i,(f i).toEquiv '' P i)=square 1)
    (dt : Pairwise (fun i j => Disjoint (interior (P i)) (interior (P j))))
    (a : K) (ha : a.val.1=none) :
    let w := word D triangleCorners t.vertices (triangle_keep_hits t) a ha t.start_mem_vertices
    ∃ (i : Fin triangleWords.size) (k : Nat), k<w.length ∧ w.rotate k=letters triangleWords[i] := by
  classical
  let order := reverseFaceOrder D R (triangle_keep_hits t) (keep_degree_two D triangleCorners) none a ha
  let m := (faceSet D R none).card
  let mark (j : Fin m) := t.data.start (order j).val.val
  let letter (j : Fin m) : Letter := (decide (mark j ∈ triangleCorners),ports D (mark j))
  let w := List.ofFn letter
  change ∃ _ _, _ < w.length ∧ _ = _
  have isWord : w = word D triangleCorners t.vertices (triangle_keep_hits t) a ha t.start_mem_vertices := rfl
  apply triangle_letter_cover
  · intro x hx
    obtain ⟨j,rfl⟩ := List.mem_ofFn.mp hx
    have alphabet := word_alphabet D triangleCorners t.vertices (triangle_keep_hits t) a ha
      t.start_mem_vertices (by simp) (letter j) (isWord ▸ List.mem_ofFn.mpr ⟨j,rfl⟩)
    by_cases h : mark j ∈ triangleCorners
    · let d := (order j).val.val
      have owner := (mem_faceSet D R none (order j).val).mp (order j).property
      have deg := (triangle_corner_profile t hp ct dt f cs (mark j) h).1
      have port := exterior_ports D (mark j) d rfl owner
      simp [letter,h,port,deg]
    · simpa [letter,h] using alphabet
  · rw [isWord]
    exact (word_corners D triangleCorners t.vertices (triangle_keep_hits t) a ha t.start_mem_vertices
      (triangle_corner_raw t)).trans triangleCorners_card
  · rw [isWord,word_branches]
    have hb := t.kernel_count (by simp)
    omega
  · apply List.all_eq_true.mpr
    rintro ⟨x,j⟩ mem
    have nth := List.mk_mem_zipIdx_iff_getElem?.mp mem
    obtain ⟨hj,eq⟩ := List.getElem?_eq_some_iff.mp nth
    have len : w.length=m := List.length_ofFn
    have pos : 0 < m := by omega
    let u : Fin m := ⟨j,by omega⟩
    let v : Fin m := ⟨(j+1)%m,Nat.mod_lt _ pos⟩
    have step : CellKernelFaces.next D R (triangle_keep_hits t) (order v).val=(order u).val :=
      reverseFaceOrder_step D R (triangle_keep_hits t) (keep_degree_two D triangleCorners) none a ha u
    have apart (corner : mark v ∈ triangleCorners) : mark u ∉ triangleCorners := by
      have out := triangle_successor_noncorner t f hp ct cs dt (order v).val
        ((mem_faceSet D R none _).mp (order v).property) corner
      rwa [step] at out
    have ex : x=letter u := by rw [← eq]; exact List.getElem_ofFn _
    have ey : w[(j+1)%w.length]! = letter v := by
      rw [len,getElem!_pos w _ (by rw [len]; exact v.isLt)]
      exact List.getElem_ofFn _
    change (!x.1 || !(w[(j+1)%w.length]!).1)=true
    rw [ex,ey]
    by_cases hc : mark v ∈ triangleCorners <;> simp_all [letter]

end
end PolygonDissection.ExteriorPortWords
#print axioms PolygonDissection.ExteriorPortWords.actual_triangle_word
