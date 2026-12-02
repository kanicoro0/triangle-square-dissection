import PolygonDissection.ExteriorDiskSites

namespace PolygonDissection.ExteriorPortWords

/-- The two disk segments of the original model array in their original order. -/
def diskVertices (disk : Bool) (l : Word) (f : Nat) : List Site :=
  ((sites l).map (fun (c,p) => outerSite disk (c.isSome,p))) ++
    (List.range (qCount l)).map (fun i => innerSite disk (decide (i<f)))

theorem base_sites (i j ft fs : Nat) : (base (i,j,ft,fs)).1.vertices =
    (diskVertices false triangleWords[i]! ft ++ diskVertices true squareWords[j]! fs).toArray := by
  have one (d : Bool) (l : Word) (f : Nat) :
      ((sites l).map (fun (c,p) => outerSite d (c.isSome,p)) ++
        (List.range (qCount l)).map (fun i => Site.mk d (if i<f then 2 else 3) (-6*(if d then -1 else 1)))) =
      diskVertices d l f := by simp [diskVertices,innerSite]
  exact (Array.toArray_append).trans (congrArg List.toArray (congrArg₂ List.append
    (one false triangleWords[i]! ft) (one true squareWords[j]! fs)))

theorem tagged_letters (l : Word) :
    (sites l).map (fun (c,p) => (c.isSome,p))=letters l := by
  simp only [letters,sites,List.map_flatMap,List.map_cons,List.map_map,Function.comp_def]
  simpa only [List.flatMap_map,Function.comp_def] using congrArg
    (fun xs : List Side => xs.flatMap (fun s => (true,s.corner)::s.interior.map (false,·))) (List.zipIdx_map_fst 0 l)

theorem disk_vertices_eq (d : Bool) (l : Word) (f : Nat) :
    diskVertices d l f = (letters l).map (outerSite d) ++
      (List.range (qCount l)).map (fun i => innerSite d (decide (i<f))) := by
  rw [← tagged_letters,List.map_map]
  rfl

private def indexSum (a b c : Nat) : Fin a ⊕ (Fin b ⊕ Fin c) ≃ Fin (a+(b+c)) :=
  (Equiv.sumCongr (Equiv.refl _) finSumFinEquiv).trans finSumFinEquiv

/-- Send each original exterior, flat and other interior index to its
literal location in the checked disk array. -/
theorem disk_site_indices (d : Bool) (l : Word) (f : Nat) (bound : f≤qCount l) :
    ∃ e : Fin (letters l).length ⊕ (Fin f ⊕ Fin (qCount l-f)) ≃ Fin (diskVertices d l f).length,
      (∀ j, (e (.inl j)).val=j.val ∧ (diskVertices d l f).get (e (.inl j))=outerSite d ((letters l).get j)) ∧
      (∀ j, (e (.inr (.inl j))).val=(letters l).length+j.val ∧
        (diskVertices d l f).get (e (.inr (.inl j)))=innerSite d true) ∧
      (∀ j, (e (.inr (.inr j))).val=(letters l).length+(f+j.val) ∧
        (diskVertices d l f).get (e (.inr (.inr j)))=innerSite d false) := by
  let a := (letters l).length
  have sz : a+(f+(qCount l-f))=(diskVertices d l f).length := by
    rw [disk_vertices_eq]; simp [a]; omega
  let e := (indexSum a f (qCount l-f)).trans (finCongr sz)
  refine ⟨e,fun j => ⟨rfl,?_⟩,fun j => ⟨rfl,?_⟩,fun j => ⟨rfl,?_⟩⟩
  · simp only [List.get_eq_getElem]
    change (diskVertices d l f)[j.val]'_ = _
    simp [disk_vertices_eq,List.getElem_append_left,j.isLt]
  · simp only [List.get_eq_getElem]
    change (diskVertices d l f)[a+j.val]'_ = _
    simp [disk_vertices_eq,List.getElem_append_right,a,j.isLt]
  · simp only [List.get_eq_getElem]
    change (diskVertices d l f)[a+(f+j.val)]'_ = _
    simp [disk_vertices_eq,List.getElem_append_right,a]

end PolygonDissection.ExteriorPortWords
#print axioms PolygonDissection.ExteriorPortWords.base_sites
#print axioms PolygonDissection.ExteriorPortWords.disk_site_indices
