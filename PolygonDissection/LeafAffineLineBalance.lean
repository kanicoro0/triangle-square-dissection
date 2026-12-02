import PolygonDissection.LeafActualAntipode

/-! Keep the position of each oriented supporting line. The origin can
slide only along that line. No equivalence of parallel distinct lines. -/
namespace PolygonDissection.LeafAffineLineBalance
open ProblemStatement LeafRigidOrientation LeafAntipodalRays LeafDirectionalBoundary
open scoped Classical
noncomputable section

abbrev Flag := Bool × Plane × Plane
variable {A : Type*} (f : A → RigidMotion) (used : A → Plane → Plane → Prop)
inductive Step : Flag → Flag → Prop
  | along (s : Bool) (p v : Plane) (c k : ℝ) (hk : 0 < k) :
      Step (s,p,v) (s,p+c • v,k • v)
  | move (i : A) (p q : Plane) (h : used i p q) (k : ℝ) :
      Step (false,p,k • (q-p)) (true,(f i).toEquiv p,k • imageDelta (f i) p q)

abbrev Connected := Relation.EqvGen (Step f used)
private def orbit (x : Flag) := {y | Connected f used x y}
private theorem same {x y : Flag} (h : Connected f used x y) : orbit f used x = orbit f used y := by
  ext z
  exact ⟨fun g => Relation.EqvGen.trans _ _ _ (Relation.EqvGen.symm _ _ h) g,
    fun g => Relation.EqvGen.trans _ _ _ h g⟩

def sign (s : Bool) (p v : Plane) := compareSign (orbit f used (s,p,v)) (orbit f used (s,p,-v))
private theorem flip (s : Bool) (p v : Plane) : sign f used s p (-v) = -sign f used s p v := by
  simp only [sign,neg_neg,swapSign (orbit f used (s,p,v)) (orbit f used (s,p,-v))]

private theorem shift (s : Bool) (p v : Plane) (c k : ℝ) (hk : 0 < k) :
    sign f used s (p+c • v) (k • v) = sign f used s p v := by
  have e (v : Plane) (c : ℝ) := same f used (Relation.EqvGen.rel _ _
      (Step.along (f := f) (used := used) s p v c k hk))
  have en := e (-v) (-c)
  simp only [neg_smul,smul_neg,neg_neg] at en
  simp only [sign,← e v c,← en]

def signed (s : Bool) (p v : Plane) := sign f used s p v * mag v
theorem affine_scale (s : Bool) (p v : Plane) (c k : ℝ) :
    signed f used s (p+c • v) (k • v) = k * signed f used s p v := by
  simp only [signed,scaled_mag]
  rcases lt_trichotomy 0 k with h|rfl|h
  · rw [shift _ _ _ _ _ _ _ h,abs_of_pos h]; ring
  · simp
  · have hs := shift f used s p (-v) (-c) (-k) (neg_pos.mpr h)
    rw [neg_smul,smul_neg,neg_neg,neg_smul,smul_neg,neg_neg,flip] at hs
    rw [hs,abs_of_neg h]; ring

def edgeValue (s : Bool) (p q : Plane) := signed f used s p (q-p)
theorem reverse (s : Bool) (p q : Plane) : edgeValue f used s q p = -edgeValue f used s p q := by
  have h := affine_scale f used s p (q-p) 1 (-1)
  simpa [edgeValue,add_comm] using h

theorem prune (s : Bool) (p q r : Plane) (k : ℝ)
    (hx : r.1-p.1=k*(q.1-p.1)) (hy : r.2-p.2=k*(q.2-p.2)) :
    edgeValue f used s p q = edgeValue f used s p r - edgeValue f used s q r := by
  have h : r-p = k • (q-p) := Prod.ext hx hy
  have h' : r-q = (k-1) • (q-p) := by
    apply Prod.ext <;> change _-_ = (k-1)*(_-_)
    · linarith only [hx]
    · linarith only [hy]
  have h0 := affine_scale f used s p (q-p) 0 k
  have h1 := affine_scale f used s p (q-p) 1 (k-1)
  simp only [zero_smul,add_zero] at h0
  simp [add_comm] at h1
  rw [edgeValue,edgeValue,edgeValue,h,h',h0,h1]; ring

private theorem move_sign (i : A) (p q : Plane) (h : used i p q) :
    sign f used true ((f i).toEquiv p) (imageDelta (f i) p q) = sign f used false p (q-p) := by
  have e (k : ℝ) := same f used (Relation.EqvGen.rel _ _ (Step.move (f := f) i p q h k))
  have ep := e 1
  have en := e (-1)
  simp only [one_smul] at ep
  simp only [neg_one_smul] at en
  simp only [sign,← ep,← en]

theorem transport_value (i : A) (p q : Plane) (h : used i p q) :
    (if orientation (f i) = 1 then edgeValue f used true ((f i).toEquiv p) ((f i).toEquiv q)
     else edgeValue f used true ((f i).toEquiv q) ((f i).toEquiv p)) = edgeValue f used false p q := by
  have e := move_sign f used i p q h
  have eq (a b : Plane) : mag ((f i).toEquiv a - (f i).toEquiv b) = mag (a-b) :=
    congrArg Real.sqrt ((f i).preserves a b)
  by_cases ho : orientation (f i) = 1
  · rw [if_pos ho]
    simp only [imageDelta,if_pos ho] at e
    exact congrArg₂ (· * ·) e (eq q p)
  · rw [if_neg ho,reverse]
    simp only [imageDelta,if_neg ho] at e
    have rev := flip f used true ((f i).toEquiv p) ((f i).toEquiv q - (f i).toEquiv p)
    rw [neg_sub] at rev
    simp only [edgeValue,signed,eq,← neg_mul,← rev,e]

theorem alternative (s : Bool) (p v : Plane) :
    sign f used s p v = 0 ∨ sign f used s p v = 1 ∨ sign f used s p v = -1 := by
  by_cases h : orbit f used (s,p,v) = orbit f used (s,p,-v)
  · left; unfold sign; rw [h]; have e := swapSign (orbit f used (s,p,-v)) (orbit f used (s,p,-v)); linarith
  · exact Or.inr (signValues _ _ h)

theorem nonzero_sign (s : Bool) (p v : Plane) (no : ¬ Connected f used (s,p,v) (s,p,-v)) :
    sign f used s p v = 1 ∨ sign f used s p v = -1 := by
  apply signValues
  intro eq
  apply no
  have self : (s,p,-v) ∈ orbit f used (s,p,-v) := Relation.EqvGen.refl _
  rwa [← eq] at self

end
end PolygonDissection.LeafAffineLineBalance
