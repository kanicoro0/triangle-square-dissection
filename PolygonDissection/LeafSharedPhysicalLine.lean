import PolygonDissection.LeafSharedExteriorFrame
import PolygonDissection.LeafAffineSideGroup

namespace PolygonDissection.LeafSharedExteriorFrame
open Set ProblemStatement CommonEdgeOwners LeafRawPlacement CellOwnerWitness
open LeafUnorientedFrame LeafSingleFlatLine LeafAffineLineParity LeafAffineLineBalance
open scoped Classical
noncomputable section
variable {A : Type*}

def readLine (f : A → RigidMotion) (b : A) (r : Bool × Set Plane) :=
  if r.1 then ((f b).toEquiv.symm '' r.2) else r.2

theorem word (f : A → RigidMotion) (b : A) {x y} (e : Reaches f x y) :
    ∃ g ∈ physicalGroup f b, g '' readLine f b x = readLine f b y := by
  induction e with
  | rel x y st =>
    obtain ⟨i,hx,hy,eq⟩ := st
    refine ⟨_,Subgroup.subset_closure (Set.mem_range_self i),?_⟩
    simp only [readLine,hx,hy,Bool.false_eq_true,if_false,if_true,eq,Set.image_image]
    rfl
  | refl x => exact ⟨1,(physicalGroup f b).one_mem,by ext; simp⟩
  | symm x y _ ih =>
    obtain ⟨g,hg,eq⟩ := ih
    refine ⟨g⁻¹,(physicalGroup f b).inv_mem hg,?_⟩
    rw [← eq]; exact g.symm_image_image _
  | trans x y z _ _ ih jh =>
    obtain ⟨g,hg,eq⟩ := ih
    obtain ⟨h,hh,more⟩ := jh
    exact ⟨h*g,(physicalGroup f b).mul_mem hh hg,
      (Set.image_image h g _).symm.trans ((congrArg (fun L => h '' L) eq).trans more)⟩

theorem one_edge [Fintype A] {Q : Option A → Set Plane} (w : Raw Q)
    (d : Occurrence w.n w.s) (ext : d.1=none) (L : Set Plane) (hl : L ∈ (frame w d).lines) :
    ∃ e : Occurrence w.n w.s, e.1=none ∧ L=support w e := by
  simp only [frame,LeafMarkedGerm.tips,Set.image_insert_eq,Set.image_singleton,line_tip,
    Set.mem_insert_iff,Set.mem_singleton_iff] at hl
  rcases hl with h|h
  · exact ⟨d,ext,h⟩
  · refine ⟨w.data.phi.symm d,?_,?_⟩
    · exact ext
    · have hp := w.data.phi_endpoint (w.data.phi.symm d)
      rw [w.data.phi.apply_symm_apply] at hp
      rw [h,support,← hp,line_swap]

variable {P : Fin 3 → Set Plane} (f : Fin 3 → RigidMotion)
variable (t : Raw (withExterior (triangle unitAreaSide) P))
variable (s : Raw (withExterior (square 1) (fun i => (f i).toEquiv '' P i)))
variable (hp : ∀ i, SimplePolygon (P i)) (ct : (⋃ i, P i)=triangle unitAreaSide)
variable (cs : (⋃ i, (f i).toEquiv '' P i)=square 1)
variable (dt : Pairwise (fun i j => Disjoint (interior (P i)) (interior (P j))))
variable (ds : Pairwise (fun i j => Disjoint (interior ((f i).toEquiv '' P i)) (interior ((f j).toEquiv '' P j))))

include hp ct cs dt ds in
theorem physical (b : Fin 3) : ∃ (d : Occurrence t.n t.s) (e : Occurrence s.n s.s),
    d.1=none ∧ e.1=none ∧ ∃ g ∈ physicalGroup f b,
      g '' support t d=(f b).toEquiv.symm '' support s e := by
  obtain ⟨x,y,hx,hy,L,hl,M,hm,path⟩ := shared_line f t s hp ct cs dt ds
  obtain ⟨d,hd,rfl⟩ := one_edge t x hx L hl
  obtain ⟨e,he,rfl⟩ := one_edge s y hy M hm
  exact ⟨d,e,hd,he,word f b path⟩

end
end PolygonDissection.LeafSharedExteriorFrame
#print axioms PolygonDissection.LeafSharedExteriorFrame.physical
