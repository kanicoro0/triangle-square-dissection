import PolygonDissection.ActualHarmonicSupply
import PolygonDissection.LeafOwnerDirections

/-! An owner whose frontier is covered by finitely many prescribed lines
inherits their field of directions, regardless of subdivisions or clipping. -/
namespace PolygonDissection.OwnerBoundaryDirections
open Set ProblemStatement CommonEdgeOwners LeafRawPlacement LeafLengthMoment LeafProjectedArea
open RigidRayAction DirectedAngle LeafAngleSupply LeafRealAngleFiber LeafVDAngleBalance
open LeafTrueRuns LeafTruePermutation CellFieldPhase GeometricSubdivision

noncomputable section

def aligned (K : Subfield ℝ) (S : Set Plane) : Prop :=
  ∀ x∈S, ∀ y∈S, x≠y → RayOver K (displacement y x)

/-- Two different interior parameters must hit the same member of a finite
cover. No intersection enumeration or general position is needed. -/
theorem covered_chord {ι : Type*} [Finite ι] (K : Subfield ℝ) (B : ι → Set Plane)
    (good : ∀ j, aligned K (B j)) (a b : Plane) (ne : a≠b)
    (covered : segment ℝ a b ⊆ ⋃ j, B j) : RayOver K (displacement b a) := by
  classical
  letI : Fintype ι := Fintype.ofFinite _
  have hit (t : Ioo (0:ℝ) 1) : ∃ j, edgePoint a b t∈B j := by
    apply mem_iUnion.mp (covered _)
    rw [← SimplePolygonLocal.edgeSet_eq_segment]
    exact ⟨t,⟨t.property.1.le,t.property.2.le⟩,rfl⟩
  choose chooseBlock memBlock using hit
  let j (x : ℝ) := if h : x∈Ioo (0:ℝ) 1 then some (chooseBlock ⟨x,h⟩) else none
  obtain ⟨t,ht,u,hu,lt,same⟩ := (Set.Ioo_infinite (by norm_num : (0:ℝ)<1)).exists_lt_map_eq_of_mapsTo
    (f:=j) (mapsTo_univ _ _) Set.finite_univ
  change (if h : t∈Ioo (0:ℝ) 1 then some (chooseBlock ⟨t,h⟩) else none) = _ at same
  have jt : j t=some (chooseBlock ⟨t,ht⟩) := dif_pos ht
  have ju : j u=some (chooseBlock ⟨u,hu⟩) := dif_pos hu
  have ab := Option.some.inj (jt.symm.trans (same.trans ju))
  have diff : edgePoint a b t≠edgePoint a b u := (CellOwnerWitness.edgePoint_injective a b ne).ne lt.ne
  have line := good _ _ (memBlock ⟨t,ht⟩) _ (ab ▸ memBlock ⟨u,hu⟩) diff
  have eq : displacement (edgePoint a b u) (edgePoint a b t) =
      ((u-t:ℝ):ℂ)*displacement b a := by
    apply Complex.ext <;> dsimp [displacement,edgePoint] <;> ring
  unfold RayOver at *
  rwa [eq,Complex.arg_real_mul _ (sub_pos.mpr lt)] at line

open scoped ComplexConjugate

private theorem sub_displacement (a b o : Plane) :
    displacement b o-displacement a o=displacement b a := by
  apply Complex.ext <;> dsimp [displacement] <;> ring

/-- One aligned pair fixes the orthogonal linear part over the direction
field, including when the motion reverses orientation. -/
theorem aligned_image (K : Subfield ℝ) (f : RigidMotion) (a b : Plane) (ne : a≠b)
    (src : RayOver K (displacement b a)) (dst : RayOver K (displacement (f.toEquiv b) (f.toEquiv a)))
    {B : Set Plane} (g : aligned K B) : aligned K (f.toEquiv '' B) := by
  obtain ⟨q,unit,act⟩ := action_at f a
  have nq : q≠0 := fun e => by simp [e] at unit
  have qb := multiplier nq (displacement_ne _ _ ne) src (by
    rcases act with h|h
    · exact Or.inl (h b ▸ dst)
    · exact Or.inr (h b ▸ dst))
  rintro _ ⟨x,hx,rfl⟩ _ ⟨y,hy,rfl⟩ diff
  have xy : x≠y := fun eq => diff (eq ▸ rfl)
  have nz := displacement_ne _ _ xy
  have ray := g x hx y hy xy
  rw [← sub_displacement _ _ (f.toEquiv a)]
  rcases act with h|h
  · rw [h x,h y,← mul_sub,sub_displacement]
    unfold RayOver at *
    rw [Complex.arg_mul_coe_angle nq nz]
    exact (phases K).add_mem qb ray
  · rw [h x,h y,← mul_sub,← map_sub,sub_displacement]
    unfold RayOver at *
    rw [Complex.arg_mul_coe_angle nq (by simpa using nz),Complex.arg_conj_coe_angle]
    exact (phases K).sub_mem qb ray

variable {Q : Option (Fin 3) → Set Plane} (w : Raw Q)

theorem owner_angles {ι : Type*} [Finite ι] (i : Fin 3) (K : Subfield ℝ) (B : ι → Set Plane)
    (good : ∀ j, aligned K (B j)) (covered : frontier (Q (some i))⊆⋃ j, B j)
    (c : RealCorner (Q:=Q)) (own : c.val.1=i) :
    realAngle w.data w.cornerEquivalence c∈angleUnits K := by
  let d := raw w.data w.cornerEquivalence c
  let a := (truePerm w.data).symm d
  have succ : nextTrue w.data a=d := (truePerm w.data).apply_symm_apply d
  have di : d.val.1=some i := (raw_coordinates w.data w.cornerEquivalence w.corner_coordinates c).1.trans (congrArg some own)
  have ai : a.val.1=some i := (nextTrue_owner w.data a).symm.trans (succ ▸ di)
  have dir (v : LeafCornerOccurrences.Corner w.data) (o : v.val.1=some i) :
      RayOver K (chord w v) := by
    have edge := w.edges.edge v
    change LeafTrueEdges.trueEdge (Q v.val.1) _ _ at edge
    rw [o] at edge
    exact covered_chord K B good _ _ edge.1 (edge.2.2.2.1.trans covered)
  have θ := corner_turn w a
  dsimp only at θ
  rw [succ] at θ
  have rev : displacement (w.edges.p a) (w.edges.p d) = -chord w a := by
    rw [← succ]
    change displacement (w.edges.p a) (w.edges.q a) = -displacement (w.edges.q a) (w.edges.p a)
    apply Complex.ext <;> simp [displacement]
  rw [unit_mem_iff]
  simp only [realAngle,div_mul_cancel₀ _ (by positivity : Real.pi/6≠0)]
  change (rawAngle w.data d.val : Real.Angle) ∈ _
  rw [θ,rev,turn_coe]
  exact (phases K).sub_mem (ray_neg (displacement_ne _ _ (w.edges.edge a).1) (dir a ai)) (dir d di)

end
end PolygonDissection.OwnerBoundaryDirections
#print axioms PolygonDissection.OwnerBoundaryDirections.owner_angles
