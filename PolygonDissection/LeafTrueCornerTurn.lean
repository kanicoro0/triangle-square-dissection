import PolygonDissection.LeafLengthTargets

/-! Read the existing raw angle at a genuine corner from its adjacent
genuine chords. Collinear subdivisions on either arm are unrestricted. -/
namespace PolygonDissection.LeafLengthMoment
open ProblemStatement LeafRawPlacement LeafCornerOccurrences LeafTrueRuns LeafAngleSupply
open RigidRayAction DirectedAngle LeafTrueRunSegments LeafTrueEdgeCoverage
noncomputable section

variable {A : Type*} [Fintype A] {Q : Option A → Set Plane} (w : Raw Q)

theorem corner_turn (a : Corner w.data) :
    let b := nextTrue w.data a
    rawAngle w.data b.val = turn (displacement (w.edges.q b) (w.edges.p b))
      (displacement (w.edges.p a) (w.edges.p b)) := by
  let b := nextTrue w.data a
  obtain ⟨c,hc,hx,hy,_,_⟩ := trueRun_chord w.data w.vertices w.size w.distinct w.boundary
    w.intersections w.exactParams w.vertex_mem _ (trueRun_spec w.data b).1 rfl
  obtain ⟨k,hk,ix,iy⟩ := run_last_ratio w.data w.vertices w.size w.distinct w.boundary
    w.intersections w.exactParams w.vertex_mem _ (trueRun_spec w.data a).1 rfl
  have hl : w.data.phi.symm b.val = trueLast w.data a := w.data.phi.symm_apply_apply _
  rw [← nextTrue_point w.data b] at hx hy
  rw [← nextTrue_point w.data a] at ix iy
  have fw : displacement (w.edges.q b) (w.edges.p b) =
      (c:ℂ)*displacement (w.data.finish b.val) (w.data.start b.val) := by
    apply Complex.ext <;> simpa [displacement,Complex.mul_re,Complex.mul_im] using (by first | exact hx | exact hy)
  have bw : displacement (w.edges.p a) (w.edges.p b) =
      (k:ℂ)*displacement (w.data.start (w.data.phi.symm b.val)) (w.data.start b.val) := by
    rw [hl]
    apply Complex.ext
    · change (w.data.start a.val).1-(w.data.start b.val).1 = _
      simp only [displacement,Complex.mul_re,Complex.ofReal_re,Complex.ofReal_im,zero_mul,sub_zero]
      linarith only [ix]
    · change (w.data.start a.val).2-(w.data.start b.val).2 = _
      simp only [displacement,Complex.mul_im,Complex.ofReal_re,Complex.ofReal_im,zero_mul,add_zero]
      linarith only [iy]
  change rawAngle w.data b.val = _
  rw [rawAngle_turn,fw,bw,turn_positive_scale _ _ _ _ hc hk]

end
end PolygonDissection.LeafLengthMoment
