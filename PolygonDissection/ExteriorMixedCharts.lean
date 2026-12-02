import PolygonDissection.ExteriorBlockArea

/-! Recover the three actual first columns and every actual pass direction
from two chart shifts. The two chart origins are read from actual exterior
blocks, so they are not extra unbounded direction variables. -/
namespace PolygonDissection.ExteriorBlockPhase
open Set ProblemStatement CommonEdgeOwners LeafRawPlacement LeafProjectedArea
open LeafSingleFlatLine LeafRawTargetProfile LeafRigidOrientation CellOwnerWitness
noncomputable section

def columnAngle (f : RigidMotion) : ℝ :=
  (⟨(colX f).1,(colX f).2⟩ : ℂ).arg/Real.pi

theorem column_read (f : RigidMotion) : colX f = unitRay (columnAngle f) := by
  let z : ℂ := ⟨(colX f).1,(colX f).2⟩
  have hn : ‖z‖=1 := by
    rw [Complex.norm_def,Complex.normSq_apply]
    change Real.sqrt ((colX f).1*(colX f).1+(colX f).2*(colX f).2)=1
    rw [show _+_=(1:ℝ) by nlinarith only [(orthonormal f).1],Real.sqrt_one]
  change colX f = (Real.cos ((z.arg/Real.pi)*Real.pi),Real.sin ((z.arg/Real.pi)*Real.pi))
  rw [div_mul_cancel₀ _ Real.pi_ne_zero]
  exact Prod.ext (by simpa [hn] using (Complex.norm_mul_cos_arg z).symm)
    (by simpa [hn] using (Complex.norm_mul_sin_arg z).symm)

structure Charts where
  flip : Bool
  tri : ℝ
  sq : ℝ
  delta : ℝ

/-- Reference owner 0 and owner 1 have the same determinant, owner 2
the opposite one. Choosing lifts of their angles introduces no constraint. -/
def charts (f : Fin 3 → RigidMotion) (flip : Bool) : Charts :=
  let b := Signed flip (columnAngle (f 0))
  let r := Signed flip (columnAngle (f 1))
  let h := Signed flip (columnAngle (f 2))
  let t := (b-h)/2
  ⟨flip,t,t-b,r-b⟩

theorem chart_columns (f : Fin 3 → RigidMotion) (flip : Bool) :
    let c := charts f flip
    columnAngle (f 0) = Signed flip (c.tri-c.sq) ∧
    columnAngle (f 1) = Signed flip (c.tri-c.sq+c.delta) ∧
    columnAngle (f 2) = Signed flip (-c.tri-c.sq) := by
  cases flip <;> dsimp [charts,Signed] <;> refine ⟨?_,?_,?_⟩ <;> ring

def chartRead (c : Charts) (square : Bool) (α : ℝ) :=
  if square then Signed c.flip α + c.sq else α+c.tri

private theorem signed_mem (W : Submodule ℚ ℝ) (s : Bool) {x : ℝ} :
    Signed s x ∈ W ↔ x ∈ W := by cases s <;> simp [Signed]

private theorem const_mem {G : Type*} (x : G → ℝ) (δ : ℝ) (q : ℚ) :
    (q:ℝ) ∈ phaseSpace x δ := by
  have one : (1:ℝ) ∈ phaseSpace x δ := Submodule.subset_span (by simp)
  simpa [Rat.smul_def] using (phaseSpace x δ).smul_mem q one

private theorem base_mem {G : Type*} (x : G → ℝ) (δ : ℝ) (g : G) :
    x g ∈ phaseSpace x δ := Submodule.subset_span (Set.mem_insert_of_mem _
      (Set.mem_insert_of_mem _ ⟨g,rfl⟩))

def passRead {A G : Type*} [Fintype A] {Q : Option A → Set Plane}
    (w : Raw Q) (C : Finset Plane) (square : Bool) (c : Charts) (x : G → ℝ) : Prop :=
  ∀ p : Pass w C, ∃ (g : G) (q : ℚ) (α l : ℝ), x g=chartRead c square α+q ∧
    (w.data.finish p.val.val).1-(w.data.start p.val.val).1=(unitRay α).1*l ∧
    (w.data.finish p.val.val).2-(w.data.start p.val.val).2=(unitRay α).2*l

private theorem pass_mem {A G : Type*} [Fintype A] {Q : Option A → Set Plane}
    (w : Raw Q) (C : Finset Plane) (s : Bool) (c : Charts) (x : G → ℝ)
    (ht : c.tri ∈ phaseSpace x c.delta) (hs : c.sq ∈ phaseSpace x c.delta)
    (h : passRead w C s c x) : passRay w C (phaseSpace x c.delta) := by
  let W := phaseSpace x c.delta
  intro p
  obtain ⟨g,q,α,l,eq,hx,hy⟩ := h p
  refine ⟨α,?_,l,hx,hy⟩
  have mem := W.sub_mem (base_mem x c.delta g) (const_mem x c.delta q)
  rw [eq,add_sub_cancel_right] at mem
  cases s
  · exact (W.add_mem_iff_left ht).mp mem
  · exact (signed_mem W c.flip).mp ((W.add_mem_iff_left hs).mp mem)

theorem chart_exit {G : Type*} {P : Fin 3 → Set Plane}
    (f : Fin 3 → RigidMotion) (t : Raw (withExterior (triangle unitAreaSide) P))
    (s : Raw (withExterior (square 1) (fun i => (f i).toEquiv '' P i)))
    (hp : ∀ i, SimplePolygon (P i)) (ct : (⋃ i,P i)=triangle unitAreaSide)
    (cs : (⋃ i,(f i).toEquiv '' P i)=square 1)
    (dt : Pairwise (fun i j => Disjoint (interior (P i)) (interior (P j))))
    (ds : Pairwise (fun i j => Disjoint (interior ((f i).toEquiv '' P i)) (interior ((f j).toEquiv '' P j))))
    (flip : Bool) (x : G → ℝ) (E : G → G → Prop)
    (row : ∀ u v, E u v → ∃ (sg : Bool) (n : ℤ) (c : ℚ),
      x v=Signed sg (x u)+(n:ℝ)*(charts f flip).delta+c)
    (half : ∃ n k : ℤ, (n:ℝ)*(charts f flip).delta=2*(k:ℝ)+1)
    (anchor : ∃ (g : G) (n : ℤ) (q : ℚ), x g= -x g+(n:ℝ)*(charts f flip).delta+q)
    (connected : ∀ u v, Relation.EqvGen E u v)
    (tri : ∃ (g : G) (q : ℚ), x g=(charts f flip).tri+q)
    (sq : ∃ (g : G) (q : ℚ), x g=(charts f flip).sq+q)
    (pt : passRead t triangleCorners false (charts f flip) x)
    (ps : passRead s squareCorners true (charts f flip) x) : False := by
  let c := charts f flip
  let W := phaseSpace x c.delta
  have shift (v : ℝ) (h : ∃ (g : G) (q : ℚ), x g=v+q) : v∈W := by
    obtain ⟨g,q,eq⟩ := h
    have a := base_mem x c.delta g
    rw [eq] at a
    exact (W.add_mem_iff_left (const_mem x c.delta q)).mp a
  have ht := shift c.tri tri
  have hs := shift c.sq sq
  have hd : c.delta∈W := Submodule.subset_span (Set.mem_insert_of_mem _ (Set.mem_insert ..))
  apply impossible f t s hp ct cs dt ds x c.delta E row half anchor connected _
    (pass_mem _ _ _ c x ht hs pt) (pass_mem _ _ _ c x ht hs ps)
  intro i
  refine ⟨columnAngle (f i),?_,column_read _⟩
  obtain ⟨e₀,e₁,e₂⟩ := chart_columns f flip
  fin_cases i
  · change columnAngle (f 0) ∈ W
    rw [e₀]; exact (signed_mem W _).mpr (W.sub_mem ht hs)
  · change columnAngle (f 1) ∈ W
    rw [e₁]; exact (signed_mem W _).mpr (W.add_mem (W.sub_mem ht hs) hd)
  · change columnAngle (f 2) ∈ W
    rw [e₂]; exact (signed_mem W _).mpr (W.sub_mem (W.neg_mem ht) hs)

end
end PolygonDissection.ExteriorBlockPhase
#print axioms PolygonDissection.ExteriorBlockPhase.chart_exit
