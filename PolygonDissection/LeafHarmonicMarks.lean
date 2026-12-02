import PolygonDissection.ActualHarmonicSupply

/-! The one rational flow detects, simultaneously for every subfield
missing sqrt(3), two corners of each owner outside every shifted
harmonic test in that field. The six marks may depend on the field. -/
namespace PolygonDissection.LeafHarmonicMarks
open Set ProblemStatement CommonEdgeOwners LeafRawPlacement ActualHarmonicSupply
open LeafVDAngleBalance LeafActualAngleBridge LeafRawVDProfile LeafRealAngleFiber
open LeafRealPieces LeafProjectedArea LeafActualNonforest LeafLengthMoment LeafAngleDemand
noncomputable section
open scoped Classical
variable {P : Fin 3 → Set Plane} (f : Fin 3 → RigidMotion)
variable (t : Raw (withExterior (triangle unitAreaSide) P))
variable (s : Raw (withExterior (square 1) (fun i => (f i).toEquiv '' P i)))
local notation "Corners" => RealCorner (Q := withExterior (triangle unitAreaSide) P)

def Unreadable (K : Subfield ℝ) (c : Corners) := ¬Reads K (realAngle t.data t.cornerEquivalence c*(Real.pi/6))

def OutsideHull (K : Subfield ℝ) (c : Corners) :=
  realAngle t.data t.cornerEquivalence c ∉ angleUnits (RealNormalScale.hull K).toSubfield

theorem unreadable_of_outside {K : Subfield ℝ} {c : Corners} (out : OutsideHull t K c) :
    Unreadable t K c := by
  rintro ⟨n,ne,q,read⟩
  exact out (RealHarmonicDescent.shifted K n ne q _ read)

theorem outside_pair (h : Supply f t s) (K : Subfield ℝ) (miss : Real.sqrt 3∉K) (i : Fin 3) :
    ∃ a b : Corners, a≠b ∧ a.val.1=i ∧ b.val.1=i ∧ OutsideHull t K a ∧ OutsideHull t K b := by
  obtain ⟨seed,_,_⟩ := has_sixty t f h.simple h.triangleCover h.squareCover h.triangleDisjoint i
  have next (c : Corners) : ∃ d : Corners, d.val.1=i ∧ d≠c ∧ OutsideHull t K d := by
    by_contra! none
    apply miss (RealNormalScale.scale K (a:=unitAreaSide) (by linarith only [unit_wedge]) _)
    apply h.angles i (RealNormalScale.hull K).toSubfield c
    intro d own ne
    exact Classical.not_not.mp (none d own ne)
  obtain ⟨a,oa,_,ha⟩ := next seed
  obtain ⟨b,ob,ne,hb⟩ := next a
  exact ⟨a,b,ne.symm,oa,ob,ha,hb⟩

theorem pair (h : Supply f t s) (K : Subfield ℝ) (miss : Real.sqrt 3∉K) (i : Fin 3) :
    ∃ a b : Corners, a≠b ∧ a.val.1=i ∧ b.val.1=i ∧ Unreadable t K a ∧ Unreadable t K b := by
  obtain ⟨a,b,ne,oa,ob,ha,hb⟩ := outside_pair f t s h K miss i
  exact ⟨a,b,ne,oa,ob,unreadable_of_outside t ha,unreadable_of_outside t hb⟩

theorem on_flow (h : Supply f t s) :
    let et := piecesOnly t.edges
    let es := piecesOnly s.edges
    let c := Tcorner et es f (fun _ => rfl) t.piece_start
    letI : Fintype (LeafActualVD.Edge et es f) := Fintype.ofFinite _
    letI : DecidableEq (Fin 3) := fun a b => Classical.propDecidable (a=b)
    ∃ y, LeafColoredCirculation.Balanced (LeafActualVD.src et es f (fun _ => rfl))
      (LeafActualVD.dst et es f (fun _ => rfl)) (fun j => (c j).val.1) y ∧
      ∀ (K : Subfield ℝ), Real.sqrt 3∉K → ∀ i : Fin 3, ∃ u v, u≠v ∧
        (c u).val.1=i ∧ (c v).val.1=i ∧ OutsideHull t K (c u) ∧ OutsideHull t K (c v) ∧ y u≠0 ∧ y v≠0 := by
  classical
  let et := piecesOnly t.edges
  let es := piecesOnly s.edges
  let c := Tcorner et es f (fun _ => rfl) t.piece_start
  obtain ⟨y,bal,irr⟩ := h.flow
  refine ⟨y,bal,?_⟩
  intro K miss i
  obtain ⟨a,b,ne,oa,ob,ha,hb⟩ := outside_pair f t s h K miss i
  have visible (u : Corners) (bad : OutsideHull t K u) : y (c.symm u)≠0 := by
    apply (irr _).mpr
    intro q eq
    change realAngle t.data t.cornerEquivalence (c (c.symm u)) = (q:ℝ) at eq
    rw [c.apply_symm_apply] at eq
    apply unreadable_of_outside t bad
    refine ⟨1,by decide,-q/6,?_⟩
    rw [eq,show ((1:ℤ):ℝ)*((q:ℝ)*(Real.pi/6))+((-q/6:ℚ):ℝ)*Real.pi=0 by push_cast; ring,
      Real.cos_zero]
    exact K.one_mem
  refine ⟨c.symm a,c.symm b,fun e => ne (c.symm.injective e),?_,?_,?_,?_,visible a ha,visible b hb⟩
  all_goals rwa [c.apply_symm_apply]

end
end PolygonDissection.LeafHarmonicMarks
#print axioms PolygonDissection.LeafHarmonicMarks.on_flow
