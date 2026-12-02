import PolygonDissection.ExteriorPlacedTransport

namespace PolygonDissection.ExteriorChordWinding
open Set ProblemStatement LeafRigidOrientation LeafActualCongruence LeafActualPairing LeafActualVD
open LeafVertexProjection LeafGeometricPairing LeafSlotPairing LeafPairTransport
open ExteriorBlockPhase ExteriorAlternatingPath ExteriorPortWords ExteriorPortWords.Search
open scoped Classical
noncomputable section

variable {X Y : Type*} {P U : Fin 3 → Set Plane} (E : EdgeSystem P X) (F : EdgeSystem U Y)
variable (f : Fin 3 → RigidMotion) (hf : ∀ i, (f i).toEquiv '' P i=U i)

private theorem chord_reverse (p q : Plane) (ne : p≠q) :
    chordArg q p=chordArg p q+(Real.pi : Real.Angle) := by
  have nz : LeafAntipodalRays.complexVector (q-p) ≠ 0 := by
    intro h
    apply ne
    apply Prod.ext
    · have e := congrArg Complex.re h
      change q.1-p.1=0 at e; linarith
    · have e := congrArg Complex.im h
      change q.2-p.2=0 at e; linarith
  change ((LeafAntipodalRays.complexVector (p-q)).arg : Real.Angle) = _
  rw [← neg_sub q p]
  exact Complex.arg_neg_coe_angle nz

theorem slot_end (c : Charts) (e : X ⊕ Y) (rev : Bool) :
    placed E F c (e,rev) = placed E F c (e,false)+phase (if rev then 1 else 0) := by
  cases rev
  · simp [phase]
  · have ne : p E F e ≠ q E F e := by
      cases e with
      | inl x => exact (E.edge x).1
      | inr y => exact (F.edge y).1
    change chartAngle c (placement e) (chordArg (q E F e) (p E F e)) = _
    rw [chord_reverse _ _ ne]
    change chartAngle c (placement e) _ = chartAngle c (placement e) (chordArg (p E F e) (q E F e)) + phase 1
    cases placement e <;> cases h : c.flip <;>
      simp [chartAngle,signed,h,phase,Real.Angle.neg_coe_pi] <;> abel

/-- The finite leaf readout needs a true directed edge, its block offset,
and the original paired-slot path. Orientation signs and integer windings
are conclusions, not data required from a profile producer. -/
def pathRead_of_leaves (mirror : Bool) (mixed : Mixed f mirror)
    (orient : ∀ x, congrReverse E F f hf x = decide (orientation (f (E.owner x)) ≠ 1))
    (inv : Function.Involutive (Is E F)) (m : Model) (ps : List Pick)
    (name : Nat → Leaf (I E F)) (x : Nat → ℝ) (offset : Nat → ℚ)
    (side : ∀ p ∈ ps, event m .half p=true → offset p.first=offset p.second)
    (read : ∀ j, j < m.leaves.length → placed E F (charts f mirror) ((name j).val,false) =
      phase (x m.leaves[j]!.group + offset j))
    (disk : ∀ p ∈ ps, m.leaves[p.first]!.group < 2 →
      m.leaves[p.first]!.group=m.leaves[p.second]!.group →
      placement (name p.first).val=placement (name p.second).val)
    (pairs : ∀ p ∈ ps, p.first < m.leaves.length ∧ p.second < m.leaves.length ∧
      (name p.second).val ≠ (name p.first).val ∧
      Reach (Cs E F f hf) (Is E F) ((name p.first).val,false) ((name p.second).val,p.reverse)) :
    PathRead m ps x (charts f mirror).delta := by
  refine ⟨offset,side,?_⟩
  intro p hp
  obtain ⟨l,r,ne,path⟩ := pairs p hp
  have src := read p.first l
  have dst := (slot_end E F (charts f mirror) (name p.second).val p.reverse).trans
    (congrArg (·+phase (if p.reverse then 1 else 0)) (read p.second r))
  have sum (u v : ℝ) : phase u+phase v=phase (u+v) := by simp [phase,add_mul,Real.Angle.coe_add]
  obtain ⟨n,k,eq⟩ := reach_winding E F f hf mirror mixed orient inv
    ((exactLift_fixed _ _).mpr (name p.first).property)
    ((exactLift_fixed _ _).mpr (name p.second).property)
    (fun h => ne (congrArg Prod.fst h)) path src (dst.trans (sum ..))
  refine ⟨_,n,k,?_,eq⟩
  intro small same
  simp only [slotKey,disk p hp small same]
  cases placement (name p.second).val <;> cases p.reverse <;> cases mirror <;> rfl

end
end PolygonDissection.ExteriorChordWinding
#print axioms PolygonDissection.ExteriorChordWinding.pathRead_of_leaves
