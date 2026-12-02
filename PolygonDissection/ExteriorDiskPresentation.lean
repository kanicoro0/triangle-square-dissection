import PolygonDissection.ExteriorIndexedSites

namespace PolygonDissection.ExteriorPortWords
open Set ProblemStatement CommonEdgeOwners LeafRawPlacement LeafRawVDProfile LeafSharedRawSurplus
open CellKernelCount CellKernelMarking CellKernelIntervals CellKernelWord CellAngularFiber LeafAngleDemand
open scoped Classical
noncomputable section

/-- The given boundary order is retained at its exact numeric offset in
the original model. Every old site has exactly one numeric name. -/
theorem present_disk {Q : Option (Fin 3) → Set Plane} (w : Raw Q) (C : Finset Plane)
    [∀ p : Plane, Fintype (Fiber w.data p)] (disk : Bool) (l : Word) (f : Nat)
    (closed : ∀ i, IsClosed (Q i)) (regular : ∀ i, closure (interior (Q i))=Q i)
    (dis : Pairwise (fun i j => Disjoint (interior (Q i)) (interior (Q j))))
    (corners : ∀ q∈C,onExterior w.data q)
    (angle : ∀ q (e : Fiber w.data q), e.val.1=none →
      Real.pi≤sectorAngle w.data q e ∧ (q∈C → Real.pi<sectorAngle w.data q e))
    (outer : Fin (letters l).length ≃ OuterDart w.data C)
    (labels : ∀ j, (decide (w.data.start (outer j).val.val∈C),ports w.data (w.data.start (outer j).val.val))=
      (letters l).get j)
    (flats : f=SharedFrameLayout.count (role w C) .flat)
    (total : qCount l=CellKernelCount.qCount w.data w.vertices) (bound : f≤qCount l) :
    ∃ e : Fin (diskVertices disk l f).length ≃ Old w C,
      (∀ j, physicalSite w C disk (e j)=(diskVertices disk l f).get j) ∧
      (∀ j : Fin (letters l).length, ∃ k, k.val=j.val ∧ (e k).val.val=w.data.start (outer j).val.val) ∧
      ∀ j : Fin f, ∃ k, k.val=(letters l).length+j.val ∧ role w C (e k).val=.flat := by
  obtain ⟨p,old,mid,last⟩ := named_disk_sites w C closed regular dis disk l f corners angle outer labels flats total
  obtain ⟨i,old',mid',last'⟩ := disk_site_indices disk l f bound
  refine ⟨i.symm.trans p,?_,fun j => ⟨i (.inl j),(old' j).1,?_⟩,fun j => ⟨i (.inr (.inl j)),(mid' j).1,?_⟩⟩
  · intro j
    obtain ⟨j,rfl⟩ := i.surjective j
    simp only [Equiv.trans_apply,Equiv.symm_apply_apply]
    rcases j with j|(j|j)
    · exact (old j).2.trans (old' j).2.symm
    · exact (mid j).1.trans (mid' j).2.symm
    · exact (last j).trans (last' j).2.symm
  · simpa only [Equiv.trans_apply,Equiv.symm_apply_apply] using (old j).1
  · simpa only [Equiv.trans_apply,Equiv.symm_apply_apply] using (mid j).2

/-- Join two consecutive concrete disk lists without any renumbering
inside either list. The second disk begins immediately after the first. -/
def joinIndices {α β γ : Type*} (a b : List α) (e : Fin a.length ≃ β) (f : Fin b.length ≃ γ) :
    Fin (a++b).length ≃ β ⊕ γ :=
  ((finCongr (List.length_append ..)).trans finSumFinEquiv.symm).trans (Equiv.sumCongr e f)

theorem joinIndices_read {α β γ : Type*} (a b : List α) (e : Fin a.length ≃ β) (f : Fin b.length ≃ γ)
    (left : β → α) (right : γ → α) (l : ∀ i, left (e i)=a.get i) (r : ∀ i, right (f i)=b.get i)
    (k : Fin (a++b).length) :
    Sum.elim left right (joinIndices a b e f k)=(a++b).get k := by
  let g := (finCongr (List.length_append (as:=a) (bs:=b))).trans finSumFinEquiv.symm
  obtain ⟨i,eq⟩ := g.symm.surjective k
  subst k
  change Sum.elim _ _ (Equiv.sumCongr e f (g (g.symm i)))=_
  rw [Equiv.apply_symm_apply]
  cases i with
  | inl i =>
    change left (e i)=(a++b)[i.val]'_
    rw [l,List.getElem_append_left i.isLt]; rfl
  | inr i =>
    change right (f i)=(a++b)[a.length+i.val]'_
    rw [r,List.getElem_append_right (by omega)]
    simp

end
end PolygonDissection.ExteriorPortWords
#print axioms PolygonDissection.ExteriorPortWords.present_disk
#print axioms PolygonDissection.ExteriorPortWords.joinIndices_read
