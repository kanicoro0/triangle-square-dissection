import PolygonDissection.ExteriorActualChord
import PolygonDissection.ExteriorChartStep

namespace PolygonDissection.ExteriorChordWinding
open Set ProblemStatement LeafRawPlacement LeafRigidOrientation LeafActualCongruence LeafRealPieces
open LeafActualPairing LeafActualVD LeafVertexProjection LeafGeometricPairing LeafSlotPairing
open ExteriorBlockPhase ExteriorAlternatingPath LeafPairTransport
open scoped Classical
noncomputable section

variable {X Y : Type*} {P U : Fin 3 → Set Plane}
variable (E : EdgeSystem P X) (F : EdgeSystem U Y)
variable (f : Fin 3 → RigidMotion) (hf : ∀ i, (f i).toEquiv '' P i=U i)

def placed (c : Charts) (d : Slot X Y) :=
  chartAngle c (placement d.1) (slotArg E F d)

private theorem forward_point (x : X) (b : Bool) :
    slotPoint E F (Cs E F f hf (.inl x,b)) =
      (f (E.owner x)).toEquiv (slotPoint E F (.inl x,b)) := by
  have h := congrEquiv_endpoints E F f hf x
  cases hr : congrReverse E F f hf x <;> simp [hr] at h <;> cases b <;>
    first | exact h.1.symm | exact h.2.symm |
      simpa [slotPoint,slotVertex,Cs,lift,C,revC,across,acrossReverse,
        p,q,starts,hr] using h.1.symm |
      simpa [slotPoint,slotVertex,Cs,lift,C,revC,across,acrossReverse,
        p,q,starts,hr] using h.2.symm

theorem forward_slot (mirror : Bool) (mixed : Mixed f mirror)
    (orient : ∀ x, congrReverse E F f hf x=decide (orientation (f (E.owner x)) ≠ 1))
    (x : X) (b : Bool) :
    let d : Slot X Y := (.inl x,b)
    ∃ n : ℤ, placed E F (charts f mirror) (Cs E F f hf d) =
      signed (slotKey mirror d == slotKey mirror (Cs E F f hf d))
        (placed E F (charts f mirror) d) + phase ((n:ℝ)*(charts f mirror).delta) := by
  let d : Slot X Y := (.inl x,b)
  let c := charts f mirror
  let i := E.owner x
  let g := Cs E F f hf
  have p₀ := forward_point E F f hf x b
  have p₁ := forward_point E F f hf x (!b)
  change slotPoint E F (g (flip d)) = _ at p₁
  have comm : g (flip d) = flip (g d) := (lift_flip _ _ d).symm
  rw [comm] at p₁
  have ne : slotPoint E F d ≠ slotPoint E F (flip d) := by
    cases b <;> first | exact (E.edge x).1 | exact (E.edge x).1.symm
  have sign : (slotKey mirror d == slotKey mirror (g d)) = decide (i=2) := by
    have e := (orient x).trans (mixed i)
    change ((b ^^ (false && !mirror)) == ((b ^^ congrReverse E F f hf x) ^^ (true && !mirror))) = _
    rw [e]
    cases mirror <;> cases b <;> cases decide (i=2) <;> rfl
  refine ⟨if i=1 then 1 else 0,?_⟩
  change chartAngle c true (chordArg (slotPoint E F (g d)) (slotPoint E F (flip (g d)))) =
    signed (slotKey mirror d == slotKey mirror (g d)) (chartAngle c false _) + _
  rw [p₀,p₁,sign]
  exact chart_forward f mirror mixed i ne

private theorem inverse_step {a b : Real.Angle} {s : Bool} {δ : ℝ}
    (eq : ∃ n : ℤ, b=signed s a+phase ((n:ℝ)*δ)) :
    ∃ n : ℤ, a=signed s b+phase ((n:ℝ)*δ) := by
  obtain ⟨n,rfl⟩ := eq
  cases s
  · exact ⟨-n,by simp [signed,phase,Real.Angle.coe_neg]⟩
  · exact ⟨n,by simp [signed]⟩

theorem congr_slot (mirror : Bool) (mixed : Mixed f mirror)
    (orient : ∀ x, congrReverse E F f hf x=decide (orientation (f (E.owner x)) ≠ 1))
    (d : Slot X Y) :
    ∃ n : ℤ, placed E F (charts f mirror) (Cs E F f hf d) =
      signed (slotKey mirror d == slotKey mirror (Cs E F f hf d))
        (placed E F (charts f mirror) d) + phase ((n:ℝ)*(charts f mirror).delta) := by
  rcases d with ⟨x|y,b⟩
  · exact forward_slot E F f hf mirror mixed orient x b
  · let d : Slot X Y := (.inr y,b)
    let g := Cs E F f hf
    have inv : g (g d)=d := Cs_involutive E F f hf d
    have h := forward_slot E F f hf mirror mixed orient
      ((congrEquiv E F f hf).symm y) (b ^^ congrReverse E F f hf ((congrEquiv E F f hf).symm y))
    change ∃ n : ℤ, placed E F _ (g (g d)) = signed (slotKey mirror (g d) == slotKey mirror (g (g d)))
      (placed E F _ (g d))+phase ((n:ℝ)*(charts f mirror).delta) at h
    rw [inv] at h
    have comm (a b : Bool) : (a == b) = (b == a) := by cases a <;> cases b <;> rfl
    rw [comm (slotKey mirror (g d))] at h
    exact inverse_step h

theorem placed_overlap (c : Charts) (d : Slot X Y) (hn : Is E F d ≠ d) :
    placed E F c (Is E F d)=placed E F c d ∧ slotKey c.flip (Is E F d)= !slotKey c.flip d := by
  obtain ⟨same,key⟩ := overlap_read E F c.flip d hn
  have disk := congrArg Prod.fst (overlap_slot_vertex E F d)
  exact ⟨congrArg₂ (chartAngle c) disk same,key⟩

/-- The two endpoint bits here are those of the actual slot path. -/
theorem reach_winding (mirror : Bool) (mixed : Mixed f mirror)
    (orient : ∀ x, congrReverse E F f hf x=decide (orientation (f (E.owner x)) ≠ 1))
    (inv : Function.Involutive (Is E F)) {a b : Slot X Y}
    (ha : Is E F a=a) (hb : Is E F b=b) (ne : b≠a)
    (path : Reach (Cs E F f hf) (Is E F) a b) {u v : ℝ}
    (src : placed E F (charts f mirror) a=phase u)
    (dst : placed E F (charts f mirror) b=phase v) :
    ∃ n k : ℤ, v=Signed (slotKey mirror a == slotKey mirror b) u +
      (n:ℝ)*(charts f mirror).delta+2*(k:ℝ) := by
  have alt := odd_of_leaf_reach (Cs_involutive E F f hf) inv ha hb ne path
  simpa using lifted (slotKey mirror) (placed E F (charts f mirror)) _ u v false
    (congr_slot E F f hf mirror mixed orient) (placed_overlap E F (charts f mirror))
    alt src (by simpa using dst)

end
end PolygonDissection.ExteriorChordWinding
#print axioms PolygonDissection.ExteriorChordWinding.forward_slot
