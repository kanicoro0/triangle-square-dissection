import PolygonDissection.TargetDiagonalClosure
import PolygonDissection.ProblemNormalizationTransport
import PolygonDissection.TargetSimpleSquare

/-! A local coincidence with convex containers pins down an entire tiling
if all the germs are saturated at the same point. -/
namespace PolygonDissection.CommonApexClipping
open Set ProblemStatement ProblemNormalization TargetCornerOwnership
noncomputable section

private theorem full_separation {A B C D : Set Plane} {p : Plane}
    (ca : Convex ℝ A) (cb : Convex ℝ B) (pa : p∈A) (pb : p∈B)
    (ha : ∃ U, IsOpen U ∧ p∈U ∧ U∩A⊆C) (hb : ∃ V, IsOpen V ∧ p∈V ∧ V∩B⊆D)
    (dis : Disjoint (interior C) (interior D)) : Disjoint (interior A) (interior B) := by
  rw [Set.disjoint_left]
  intro x hx hy
  obtain ⟨U,ou,pu,uc⟩ := ha
  obtain ⟨V,ov,pv,vd⟩ := hb
  have nonempty : (interior (A∩B)).Nonempty := ⟨x,by rw [interior_inter]; exact ⟨hx,hy⟩⟩
  have cl : p∈closure (interior (A∩B)) := by
    rw [(ca.inter cb).closure_interior_eq_closure_of_nonempty_interior nonempty]
    exact subset_closure ⟨pa,pb⟩
  obtain ⟨z,hz,h⟩ := mem_closure_iff.mp cl (U∩V) (ou.inter ov) ⟨pu,pv⟩
  rw [interior_inter] at h
  have inC : z∈interior (U∩A) := by rw [interior_inter,ou.interior_eq]; exact ⟨hz.1,h.1⟩
  have inD : z∈interior (V∩B) := by rw [interior_inter,ov.interior_eq]; exact ⟨hz.2,h.2⟩
  exact Set.disjoint_left.mp dis (interior_mono uc inC) (interior_mono vd inD)

/-- Each original piece is exactly the corresponding convex container
clipped to the target; a boundary point assigned to two tiles causes no problem. -/
theorem clipping {ι : Type*} (C Q : ι → Set Plane) {S : Set Plane} (p : Plane)
    (conv : ∀ i, Convex ℝ (C i)) (convS : Convex ℝ S)
    (fits : ∀ i, Q i⊆C i) (cover : (⋃ i, Q i)=S)
    (closed : ∀ i, IsClosed (Q i)) (positive : ∀ i, (interior (Q i)).Nonempty)
    (dis : Pairwise (fun i j => Disjoint (interior (Q i)) (interior (Q j))))
    (localCover : ∀ i, p∈C i ∧ ∃ U, IsOpen U ∧ p∈U ∧ U∩C i⊆Q i) :
    ∀ i, Q i=S∩C i := by
  have sep : Pairwise (fun i j => Disjoint (interior (C i)) (interior (C j))) :=
    fun i j ne => full_separation (conv i) (conv j) (localCover i).1 (localCover j).1
      (localCover i).2 (localCover j).2 (dis ne)
  have incl (i) : Q i⊆S∩C i := fun x hx => ⟨cover ▸ mem_iUnion.mpr ⟨i,hx⟩,fits i hx⟩
  intro i
  apply Subset.antisymm (incl i)
  have n := (positive i).mono (interior_mono (incl i))
  have dense := (convS.inter (conv i)).closure_interior_eq_closure_of_nonempty_interior n
  suffices interior (S∩C i)⊆Q i by
    exact subset_closure.trans (dense ▸ closure_minimal this (closed i))
  intro x hx
  rw [interior_inter] at hx
  obtain ⟨j,hj⟩ := mem_iUnion.mp (cover.symm ▸ interior_subset hx.1)
  by_cases same : i=j
  · exact same ▸ hj
  have reg := (conv j).closure_interior_eq_closure_of_nonempty_interior
    ((positive j).mono (interior_mono (fits j)))
  have avoid := (sep same).closure_right isOpen_interior
  rw [reg] at avoid
  exact (Set.disjoint_left.mp avoid hx.2 (subset_closure (fits j hj))).elim

private theorem rigid_convex (f : RigidMotion) {X : Set Plane} (conv : Convex ℝ X) :
    Convex ℝ (f.toEquiv '' X) := by
  apply convex_iff_segment_subset.mpr
  rintro _ ⟨x,hx,rfl⟩ _ ⟨y,hy,rfl⟩
  rw [← image_segment_of_scaleLaw _ 1 (fun u v => by simpa using f.preserves u v)]
  exact image_mono (conv.segment_subset hx hy)

theorem actual_germs (P : Fin 3 → Set Plane) (f : Fin 3 → RigidMotion)
    (simple : ∀ i, SimplePolygon (P i)) (tri : (⋃ i, P i)=triangle unitAreaSide)
    (sq : (⋃ i, (f i).toEquiv '' P i)=square 1)
    (p : Plane)
    (apex : ∀ i, ∃ v : Fin 3, corner unitAreaSide v∈P i ∧ (f i).toEquiv (corner unitAreaSide v)=p) :
    ∀ i, p∈(f i).toEquiv '' triangle unitAreaSide ∧ ∃ U, IsOpen U ∧ p∈U ∧
      U∩((f i).toEquiv '' triangle unitAreaSide)⊆(f i).toEquiv '' P i := by
  have law (i : Fin 3) : ScaleLaw (f i).toEquiv 1 := fun a b => by simpa using (f i).preserves a b
  obtain ⟨_,e,own⟩ := corner_owners (by decide : 3≤3) P f tri sq
  intro i
  obtain ⟨v,hv,img⟩ := apex i
  have owner := (own v i).mp hv
  obtain ⟨U,openU,pt,same⟩ := CellKernelCornerBridge.unique_owner_germ
    (triangle unitAreaSide) P (fun i => (simple i).1.isClosed) tri (corner unitAreaSide v) i
    (fun j => by rw [own,owner,eq_comm])
  let H := scaleHomeomorph (f i).toEquiv 1 one_ne_zero (law i)
  refine ⟨⟨_,corner_mem unitAreaSide v,img⟩,H '' U,H.isOpenMap _ openU,⟨_,pt,img⟩,?_⟩
  rintro _ ⟨⟨x,hx,rfl⟩,⟨y,hy,eq⟩⟩
  have e : y=x := (f i).toEquiv.injective eq
  exact ⟨x,(same x hx).mpr (e ▸ hy),rfl⟩

/-- When the three actual apex images coincide, no boundary of an owner is
free: its square image is the whole intersection with its triangle image. -/
theorem actual_clipping (P : Fin 3 → Set Plane) (f : Fin 3 → RigidMotion)
    (simple : ∀ i, SimplePolygon (P i)) (tri : (⋃ i, P i)=triangle unitAreaSide)
    (sq : (⋃ i, (f i).toEquiv '' P i)=square 1)
    (dis : Pairwise (fun i j => Disjoint (interior ((f i).toEquiv '' P i))
      (interior ((f j).toEquiv '' P j)))) (p : Plane)
    (apex : ∀ i, ∃ v : Fin 3, corner unitAreaSide v∈P i ∧ (f i).toEquiv (corner unitAreaSide v)=p) :
    ∀ i, (f i).toEquiv '' P i=square 1 ∩ (f i).toEquiv '' triangle unitAreaSide := by
  have law (i : Fin 3) : ScaleLaw (f i).toEquiv 1 := fun a b => by simpa using (f i).preserves a b
  have placed (i : Fin 3) := simplePolygon_image (f i).toEquiv 1 one_ne_zero (law i) (simple i)
  refine clipping (fun i => (f i).toEquiv '' triangle unitAreaSide)
    (fun i => (f i).toEquiv '' P i) p (fun i => rigid_convex _ (convex_convexHull ℝ _)) ?_
    (fun i => image_mono (fun _ h => tri ▸ mem_iUnion.mpr ⟨i,h⟩)) sq
    (fun i => (placed i).1.isClosed) (fun i => (placed i).2.1) dis ?_
  · rw [TargetSimpleSquare.square_eq_prod]
    exact (convex_Icc (𝕜:=ℝ) 0 1).prod (convex_Icc 0 1)
  · exact actual_germs P f simple tri sq p apex

end
end PolygonDissection.CommonApexClipping
#print axioms PolygonDissection.CommonApexClipping.clipping

#print axioms PolygonDissection.CommonApexClipping.actual_clipping
