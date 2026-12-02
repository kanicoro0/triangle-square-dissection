import PolygonDissection.LeafTrueCycle
import PolygonDissection.LeafTrueCornerTurn
import PolygonDissection.LeafFieldAngleExclusion

/-! The relative directions of the true edges in one owner's actual
face belong to one common angle-field coset. -/
namespace PolygonDissection.LeafLengthMoment
open ProblemStatement LeafRawPlacement LeafProjectedArea LeafRawTargetProfile LeafRealAngleFiber
open LeafTrueRuns LeafCornerOccurrences LeafVDAngleBalance CellFieldPhase RigidRayAction DirectedAngle
open CommonEdgeOwners LeafAngleSupply
open scoped BigOperators Classical
noncomputable section
variable {A : Type*} [Fintype A] {Q : Option A → Set Plane} (t : Raw Q)

def chord (d : Corner t.data) : ℂ := displacement (t.edges.q d) (t.edges.p d)

theorem chord_sum (i : Option A) : (∑ d : FaceStops t i, chord t d.val) = 0 := by
  classical
  let n : Equiv.Perm (FaceStops t i) := (LeafTruePermutation.truePerm t.data).subtypeEquiv
    (fun d => by change d.val.1 = i ↔ (nextTrue t.data d).val.1 = i; rw [nextTrue_owner])
  let z (d : FaceStops t i) := displacement (t.edges.p d.val) (0,0)
  have eq (d : FaceStops t i) : chord t d.val = z (n d) - z d := by
    change displacement (t.edges.q d.val) (t.edges.p d.val) =
      displacement (t.edges.q d.val) (0,0) - displacement (t.edges.p d.val) (0,0)
    apply Complex.ext <;> simp [displacement]
  simp_rw [eq]
  rw [Finset.sum_sub_distrib,Equiv.sum_comp n z,sub_self]

theorem owner_frame (i : A) (K : Subfield ℝ)
    (angles : ∀ c : RealCorner (Q := Q), c.val.1 = i → realAngle t.data t.cornerEquivalence c ∈ angleUnits K) :
    ∃ α : ℝ, ∀ d : FaceStops t (some i),
      (((chord t d.val).arg - α : ℝ) : Real.Angle) ∈ phases K := by
  classical
  obtain ⟨k,hk⟩ := true_owner_hits t (some i)
  let seed : Corner t.data := ⟨⟨some i,k⟩,hk⟩
  let α := (chord t seed).arg
  let Good (d : Corner t.data) := d.val.1 = some i ∧ (((chord t d).arg - α : ℝ) : Real.Angle) ∈ phases K
  have step (d : Corner t.data) (h : Good d) : Good (nextTrue t.data d) := by
    let b := nextTrue t.data d
    have own : b.val.1 = some i := (nextTrue_owner t.data d).trans h.1
    obtain ⟨c,_,hc⟩ := raw_covers_kept t.data t.cornerEquivalence t.corner_coordinates _
      ⟨b.val,rfl⟩ ⟨by rw [own]; simp,b.property⟩
    have hi := (raw_coordinates t.data t.cornerEquivalence t.corner_coordinates c).1
    have turnMem := (unit_mem_iff K _).mp (angles c (Option.some.inj (hi.symm.trans (hc ▸ own))))
    simp only [realAngle,hc,div_mul_cancel₀ _ (by positivity : Real.pi/6 ≠ 0)] at turnMem
    have back : displacement (t.edges.p d) (t.edges.p b) = -chord t d := by
      change displacement (t.edges.p d) (t.edges.q d) = -displacement (t.edges.q d) (t.edges.p d)
      apply Complex.ext <;> dsimp [displacement] <;> ring
    have eq : rawAngle t.data b.val = turn (chord t b) (-chord t d) := by
      have H := corner_turn t d
      change rawAngle t.data b.val = turn (chord t b) (displacement (t.edges.p d) (t.edges.p b)) at H
      rwa [back] at H
    have nz : chord t d ≠ 0 := displacement_ne _ _ (t.edges.edge d).1
    rw [eq,turn_coe,Complex.arg_neg_coe_angle nz] at turnMem
    refine ⟨own,?_⟩
    have last := (phases K).sub_mem ((phases K).add_mem h.2 (pi_mem K)) turnMem
    rw [Real.Angle.coe_sub] at last ⊢
    convert last using 1 <;> abel
  have good : Good seed := ⟨rfl,by change (((α - α : ℝ) : Real.Angle)) ∈ phases K; rw [sub_self,Real.Angle.coe_zero]; exact (phases K).zero_mem⟩
  exact ⟨α,fun d => (LeafTrueCycle.owner_propagate t.data Good step seed d.val d.property.symm good).2⟩

end
end PolygonDissection.LeafLengthMoment
#print axioms PolygonDissection.LeafLengthMoment.owner_frame
