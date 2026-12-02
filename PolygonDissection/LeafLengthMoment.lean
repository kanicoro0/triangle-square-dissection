import PolygonDissection.LeafRigidLineScore

/-! A directed edge contributes its projected length times the signed
distance to a chosen point. The scalar projection need only be additive. -/
namespace PolygonDissection.LeafLengthMoment
open ProblemStatement LeafAffineLineBalance LeafAntipodalRays LeafRigidOrientation
noncomputable section
variable (L : ℝ →+ ℝ)

def moment (z p v : Plane) : ℝ := L (mag v) * (score p v z / mag v)

theorem along (z p v : Plane) (c k : ℝ) :
    moment L z (p+c • v) (k • v) = L (k * mag v) * (score p v z / mag v) := by
  simp only [moment,scaled_mag,score_shift]
  by_cases hm : mag v = 0
  · simp [hm]
  rcases lt_trichotomy 0 k with h|rfl|h
  · rw [abs_of_pos h]; field_simp; ring
  · simp
  · rw [abs_of_neg h,neg_mul,map_neg]; field_simp [ne_of_lt h,hm] <;> ring

def edge (z p q : Plane) := moment L z p (q-p)

theorem reverse (z p q : Plane) : edge L z q p = -edge L z p q := by
  simpa [edge,moment,add_comm] using along L z p (q-p) 1 (-1)

theorem prune (z p q r : Plane) (k : ℝ)
    (hx : r.1-p.1 = k*(q.1-p.1)) (hy : r.2-p.2 = k*(q.2-p.2)) :
    edge L z p q = edge L z p r - edge L z q r := by
  have h : r-p = k • (q-p) := Prod.ext hx hy
  have h' : r-q = (k-1) • (q-p) := by
    apply Prod.ext <;> change _-_ = (k-1)*(_-_)
    · linarith only [hx]
    · linarith only [hy]
  have h0 := along L z p (q-p) 0 k
  have h1 := along L z p (q-p) 1 (k-1)
  simp only [zero_smul,add_zero] at h0
  simp [add_comm] at h1
  rw [edge,edge,edge,h,h',h0,h1,sub_mul,one_mul,map_sub,moment]; ring

private theorem delta_mag (g : RigidMotion) (p q : Plane) : mag (imageDelta g p q) = mag (q-p) := by
  have e (p q : Plane) : mag (g.toEquiv q-g.toEquiv p) = mag (q-p) := congrArg Real.sqrt (g.preserves q p)
  unfold imageDelta
  split_ifs
  · exact e _ _
  · rw [e]; simpa using scaled_mag (-1) (q-p)

theorem transport (g : RigidMotion) (z w p q : Plane)
    (h : g.toEquiv z = w ∨ L (mag (q-p)) = 0) :
    (if orientation g = 1 then edge L w (g.toEquiv p) (g.toEquiv q)
     else edge L w (g.toEquiv q) (g.toEquiv p)) = edge L z p q := by
  have e : moment L w (g.toEquiv p) (imageDelta g p q) = edge L z p q := by
    rw [moment,delta_mag,edge,moment]
    rcases h with rfl|h
    · rw [show score (g.toEquiv p) (imageDelta g p q) (g.toEquiv z) = score p (q-p) z by
        simpa using score_move g p q z 1]
    · rw [h,zero_mul,zero_mul]
  by_cases ho : orientation g = 1
  · simpa only [if_pos ho,imageDelta,edge] using e
  · rw [if_neg ho,reverse]
    have neg : moment L w (g.toEquiv p) (g.toEquiv p-g.toEquiv q) =
        -edge L w (g.toEquiv p) (g.toEquiv q) := by
      simpa [edge,moment] using along L w (g.toEquiv p) (g.toEquiv q-g.toEquiv p) 0 (-1)
    simpa only [imageDelta,if_neg ho,neg] using e

end
end PolygonDissection.LeafLengthMoment
