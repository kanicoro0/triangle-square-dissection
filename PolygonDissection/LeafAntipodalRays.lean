import PolygonDissection.LeafDirectionalTargets

/-! A ray graph on two placements. Each transport edge comes from one
actual true polygon edge. Positive multiples denote the same ray. -/
namespace PolygonDissection.LeafAntipodalRays
open ProblemStatement LeafDirectionalBoundary LeafRigidOrientation
open scoped Classical
noncomputable section

abbrev Ray := Bool × Plane
variable {A : Type*} (f : A → RigidMotion) (used : A → Plane → Plane → Prop)

def imageDelta (g : RigidMotion) (p q : Plane) : Plane :=
  if orientation g = 1 then g.toEquiv q - g.toEquiv p else g.toEquiv p - g.toEquiv q

inductive Step : Ray → Ray → Prop
  | scale (s : Bool) (v : Plane) (k : ℝ) (hk : 0 < k) : Step (s,v) (s,k • v)
  | move (i : A) (p q : Plane) (h : used i p q) (k : ℝ) :
      Step (false,k • (q-p)) (true,k • imageDelta (f i) p q)

abbrev Connected := Relation.EqvGen (Step f used)
def orbit (r : Ray) := {s | Connected f used r s}

private theorem same {r s : Ray} (h : Connected f used r s) :
    orbit f used r = orbit f used s := by
  ext x
  exact ⟨fun g => Relation.EqvGen.trans _ _ _ (Relation.EqvGen.symm _ _ h) g,fun g => Relation.EqvGen.trans _ _ _ h g⟩

private theorem of_same {r s : Ray} (h : orbit f used r = orbit f used s) : Connected f used r s := by
  have self : s ∈ orbit f used s := Relation.EqvGen.refl _
  rwa [← h] at self

def compareSign {X : Type*} (a b : X) : ℝ := by
  classical
  letI := linearOrderOfSTO (WellOrderingRel : X → X → Prop)
  exact if a < b then 1 else if b < a then -1 else 0

theorem swapSign {X : Type*} (a b : X) : compareSign b a = -compareSign a b := by
  classical
  letI := linearOrderOfSTO (WellOrderingRel : X → X → Prop)
  rcases lt_trichotomy a b with h|rfl|h <;> simp_all [compareSign,lt_asymm]

theorem signValues {X : Type*} (a b : X) (hn : a ≠ b) :
    compareSign a b = 1 ∨ compareSign a b = -1 := by
  classical
  letI := linearOrderOfSTO (WellOrderingRel : X → X → Prop)
  rcases lt_or_gt_of_ne hn with h|h <;> simp_all [compareSign,lt_asymm]

def mag (v : Plane) : ℝ := Real.sqrt (v.1^2+v.2^2)
theorem scaled_mag (k : ℝ) (v : Plane) : mag (k • v) = |k| * mag v := by
  change Real.sqrt ((k*v.1)^2+(k*v.2)^2) = _
  rw [show (k*v.1)^2+(k*v.2)^2 = k^2*(v.1^2+v.2^2) by ring, Real.sqrt_mul (sq_nonneg _), Real.sqrt_sq_eq_abs]
  rfl

def raySign (s : Bool) (v : Plane) : ℝ := compareSign (orbit f used (s,v)) (orbit f used (s,-v))

private theorem odd_sign (s : Bool) (v : Plane) : raySign f used s (-v) = -raySign f used s v := by
  simp only [raySign,neg_neg,swapSign (orbit f used (s,v)) (orbit f used (s,-v))]

private theorem pos_sign (s : Bool) (v : Plane) (k : ℝ) (hk : 0 < k) :
    raySign f used s (k • v) = raySign f used s v := by
  have h (x : Plane) := same f used (Relation.EqvGen.rel _ _ (Step.scale (f := f) (used := used) s x k hk))
  simp only [raySign,← smul_neg,← h]

def valuation (s : Bool) : Valuation where
  val v := raySign f used s v * mag v
  scale k v := by
    rw [scaled_mag]
    rcases lt_trichotomy 0 k with h|rfl|h
    · rw [pos_sign f used _ _ _ h,abs_of_pos h]; ring
    · simp
    · have hs := pos_sign f used s (-v) (-k) (neg_pos.mpr h)
      rw [neg_smul,smul_neg,neg_neg,odd_sign] at hs
      rw [hs,abs_of_neg h]; ring

private theorem move_sign (i : A) (p q : Plane) (h : used i p q) :
    raySign f used true (imageDelta (f i) p q) = raySign f used false (q-p) := by
  have e (k : ℝ) := same f used (Relation.EqvGen.rel _ _ (Step.move (f := f) i p q h k))
  have e1 := e 1
  have e2 := e (-1)
  simp only [one_smul] at e1
  simp only [neg_one_smul] at e2
  simp only [raySign,← e1,← e2]

theorem transport_edge (i : A) (p q : Plane) (h : used i p q) :
    (if orientation (f i) = 1 then chord (valuation f used true) ((f i).toEquiv p) ((f i).toEquiv q)
     else chord (valuation f used true) ((f i).toEquiv q) ((f i).toEquiv p)) =
      chord (valuation f used false) p q := by
  have eq := move_sign f used i p q h
  have mm (a b : Plane) : mag ((f i).toEquiv a-(f i).toEquiv b) = mag (a-b) :=
    congrArg Real.sqrt ((f i).preserves a b)
  by_cases ho : orientation (f i) = 1
  · simp only [imageDelta,ho,if_true] at eq ⊢
    exact congrArg₂ (· * ·) eq (mm q p)
  · simp only [imageDelta,ho,if_false] at eq ⊢
    have ms : mag (p-q) = mag (q-p) := by
      have h := scaled_mag (-1) (q-p)
      simpa using h
    exact congrArg₂ (· * ·) eq ((mm p q).trans ms)

theorem values {s : Bool} {v : Plane} (h : ¬ Connected f used (s,v) (s,-v)) :
    raySign f used s v = 1 ∨ raySign f used s v = -1 :=
  signValues _ _ (fun eq => h (of_same _ _ eq))

end
end PolygonDissection.LeafAntipodalRays
