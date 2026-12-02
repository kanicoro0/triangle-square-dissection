import PolygonDissection.LeafAntipodalRays

/-! Signed line coordinates under a change of base point and an actual
rigid motion; no group word or connected path is needed. -/
namespace PolygonDissection.LeafAffineLineBalance
open ProblemStatement LeafRigidOrientation
noncomputable section

def score (p v x : Plane) : ℝ := AffineSectorTransport.det v (x-p)

theorem score_shift (p v x : Plane) (c k : ℝ) :
    score (p+c • v) (k • v) x = k * score p v x := by
  dsimp [score,AffineSectorTransport.det]; ring

theorem score_move (g : RigidMotion) (p q x : Plane) (k : ℝ) :
    score (g.toEquiv p) (k • LeafAntipodalRays.imageDelta g p q) (g.toEquiv x) =
      score p (k • (q-p)) x := by
  have sc (a b z : Plane) (n : ℝ) :
      score a (n • (b-a)) z = n * CellOrientation.signedLine a b z := by
    dsimp [score,CellOrientation.signedLine,AffineSectorTransport.det]; ring
  rcases orientation_cases g with h|h
  · simp only [LeafAntipodalRays.imageDelta,if_pos h,if_true,sc,signedLine_image,h,one_mul]
  · have hn : orientation g ≠ 1 := by rw [h]; norm_num
    rw [LeafAntipodalRays.imageDelta,if_neg hn,← neg_sub (g.toEquiv q) (g.toEquiv p),← neg_smul_neg k,neg_neg,sc,sc,signedLine_image,h]; ring

end
end PolygonDissection.LeafAffineLineBalance
