import PolygonDissection.LeafAreaParameters
import PolygonDissection.CellFieldPhase
import PolygonDissection.CyclicAngleField

/-! A single corresponding true edge per piece determines its linear part
over the grid field, independently of subdivisions and reflection. -/
namespace PolygonDissection.LeafProjectedArea

open Set ProblemStatement OrientedArea LeafRawPlacement LeafRigidCorners LeafRawTargetProfile
open CellOwnerWitness CellAngularFiber CellGridPropagation LeafCornerOccurrences LeafTrueRuns
open RigidRayAction LeafRigidOrientation CommonEdgeOwners
open CellFieldPhase
open scoped ComplexConjugate
noncomputable section

variable {A : Type*} [Fintype A] {Q U : Option A → Set Plane} (w : Raw Q) (s : Raw U)

def RawGrid := ∀ d : Occurrence w.n w.s, Grid (ray w.data d)

private theorem true_phase (K : Subfield ℝ) (all : ∀ d, RayOver K (ray w.data d)) (x : Corner w.data) :
    RayOver K (displacement (w.edges.q x) (w.edges.p x)) := by
  obtain ⟨c,hc,hx,hy,_,_⟩ := LeafTrueRunSegments.trueRun_chord w.data w.vertices w.size
    w.distinct w.boundary w.intersections w.exactParams w.vertex_mem _ (trueRun_spec w.data x).1 rfl
  have he : displacement (w.edges.q x) (w.edges.p x) = (c : ℂ)*ray w.data x.val := by
    change displacement (w.data.start (nextTrue w.data x).val) _ = _
    rw [nextTrue_point,ray_displacement]
    apply Complex.ext <;> simpa [displacement,Complex.mul_re,Complex.mul_im] using (by first | exact hx | exact hy)
  rw [he]
  unfold RayOver
  rw [TargetExteriorAngles.phase_scale _ _ hc]
  exact all x.val

def GridField (K : Subfield ℝ) : Prop :=
  (∀ k : ℤ, Real.cos ((k:ℝ)*(Real.pi/6)) ∈ K) ∧
  (∀ k : ℤ, Real.sin ((k:ℝ)*(Real.pi/6)) ∈ K)

theorem grid_dart_direction (K : Subfield ℝ) (hK : GridField K) (hw : RawGrid w)
    (d : Occurrence w.n w.s) : DartDirection w K d := by
  obtain ⟨u,v,hu,hv⟩ := grid_direction K _ (hw d) hK.1 hK.2
  exact ⟨(u,v),‖ray w.data d‖,hu.trans (mul_comm _ _),hv.trans (mul_comm _ _)⟩

theorem field_motion (K : Subfield ℝ)
    (hw : ∀ d, RayOver K (ray w.data d)) (hs : ∀ d, RayOver K (ray s.data d))
    (i j : Option A) (f : RigidMotion) (hf : f.toEquiv '' Q i = U j) : MatrixOver K f := by
  classical
  obtain ⟨d,hd⟩ := true_owner_hits w i
  let x : Corner w.data := ⟨⟨i,d⟩,hd⟩
  let p := w.edges.p x
  let b := w.edges.q x
  let z := displacement b p
  have edge : LeafTrueEdges.trueEdge (Q i) p b := w.edges.edge x
  have hi := (LeafTrueEdges.trueEdge_image_iff f (Q i) p b).mpr edge
  rw [hf] at hi
  obtain ⟨y,_,he⟩ := s.edges.covers j _ _ hi
  have gz : RayOver K z := true_phase w K hw x
  have nz : z ≠ 0 := LeafAngleSupply.displacement_ne p b edge.1
  have img : RayOver K (displacement (f.toEquiv b) (f.toEquiv p)) := by
    have gy := true_phase s K hs y
    rcases he with ⟨hp,hb⟩ | ⟨hb,hp⟩
    · rwa [hp,hb] at gy
    · rw [hb,hp] at gy
      have hneg : displacement (f.toEquiv b) (f.toEquiv p) =
          -displacement (f.toEquiv p) (f.toEquiv b) := by
        apply Complex.ext <;> simp [displacement] <;> ring
      rw [hneg]
      exact ray_neg (LeafAngleSupply.displacement_ne _ _ (f.toEquiv.injective.ne edge.1.symm)) gy
  obtain ⟨q,hq,act⟩ := action_at f p
  have nq : q ≠ 0 := fun h => by rw [h,norm_zero] at hq; norm_num at hq
  have gq := multiplier nq nz gz (by
    rcases act with h|h
    · exact Or.inl (h b ▸ img)
    · exact Or.inr (h b ▸ img))
  let e : Plane := (p.1+1,p.2)
  have h1 : displacement e p = 1 := by apply Complex.ext <;> simp [displacement,e]
  have hqcol : displacement (f.toEquiv e) (f.toEquiv p) = q := by
    rcases act with h|h <;> simpa only [h1,map_one,mul_one] using h e
  have hx : (colX f).1 = q.re := by
    rw [← hqcol,coordinate_affine f e,coordinate_affine f p]
    dsimp [displacement,AffineSectorTransport.affine,e]; ring
  have hy : (colX f).2 = q.im := by
    rw [← hqcol,coordinate_affine f e,coordinate_affine f p]
    dsimp [displacement,AffineSectorTransport.affine,e]; ring
  change Real.cos q.arg ∈ K ∧ Real.sin q.arg ∈ K at gq
  have hr := Complex.norm_mul_cos_arg q
  have hi := Complex.norm_mul_sin_arg q
  rw [hq,one_mul] at hr hi
  apply matrixOver_of_parameter
  rw [motionParameter,hx,hy,← hr,← hi]
  exact K.div_mem gq.2 (K.add_mem K.one_mem gq.1)

theorem field_of_grid {K : Subfield ℝ} (hK : GridField K) (z : ℂ) (h : Grid z) :
    RayOver K z := by
  obtain ⟨k,hk⟩ := h
  unfold RayOver
  rw [hk]
  exact ⟨hK.1 k,hK.2 k⟩

theorem grid_motion (K : Subfield ℝ) (hK : GridField K) (hw : RawGrid w) (hs : RawGrid s)
    (i j : Option A) (f : RigidMotion) (hf : f.toEquiv '' Q i = U j) : MatrixOver K f :=
  field_motion w s K (fun d => field_of_grid hK _ (hw d)) (fun d => field_of_grid hK _ (hs d)) i j f hf

theorem unit_side_fourth : 3*unitAreaSide^4 = 16 := by
  have hroot := Real.sq_sqrt (Real.sqrt_nonneg (3 : ℝ))
  have hthree := Real.sq_sqrt (by norm_num : (0 : ℝ) ≤ 3)
  have hd : Real.sqrt (Real.sqrt 3) ≠ 0 := by positivity
  unfold unitAreaSide
  field_simp [hd]
  nlinarith only [hroot,hthree,congrArg (fun x : ℝ => x^2) hroot]

theorem grid_field_exists : ∃ K : Subfield ℝ, GridField K ∧ Real.sqrt 3 ∈ K ∧ unitAreaSide ∉ K := by
  let K := PolynomialEigenvalue.evalField (Real.cos (CyclicAngleField.angle 12))
  have ha : CyclicAngleField.angle 12 = Real.pi/6 := by unfold CyclicAngleField.angle; push_cast; ring
  have half : ((3 : ℤ) : ℝ)*CyclicAngleField.angle 12 = Real.pi/2 := by rw [ha]; norm_num <;> ring
  have six : ((1 : ℤ) : ℝ)*CyclicAngleField.angle 12 = Real.pi/6 := by rw [ha]; norm_num
  exact ⟨K,⟨fun k => ha ▸ CyclicAngleField.grid_cos_mem 12 k,
    fun k => ha ▸ CyclicAngleField.grid_sin_mem 12 k 3 half⟩,
    CyclicAngleField.sqrt_three_mem 12 1 six,
    CyclicAngleField.side_not_mem 12 _ unit_side_pos unit_side_fourth⟩

end
end PolygonDissection.LeafProjectedArea

#print axioms PolygonDissection.LeafProjectedArea.grid_motion
#print axioms PolygonDissection.LeafProjectedArea.grid_field_exists
