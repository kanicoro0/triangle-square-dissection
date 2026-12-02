import PolygonDissection.ExteriorRigidChord

namespace PolygonDissection.ExteriorChordWinding
open ProblemStatement LeafRigidOrientation ExteriorBlockPhase
noncomputable section
open scoped Classical

def chartAngle (c : Charts) (disk : Bool) (u : Real.Angle) : Real.Angle :=
  if disk then signed c.flip u + phase c.sq else u + phase c.tri

abbrev Mixed (f : Fin 3 → RigidMotion) (mirror : Bool) :=
  ∀ i, decide (orientation (f i) ≠ 1) = (mirror ^^ decide (i=2))

theorem chart_forward (f : Fin 3 → RigidMotion) (mirror : Bool) (mixed : Mixed f mirror)
    (i : Fin 3) {p q : Plane} (ne : p≠q) :
    chartAngle (charts f mirror) true (chordArg ((f i).toEquiv p) ((f i).toEquiv q)) =
      signed (decide (i=2)) (chartAngle (charts f mirror) false (chordArg p q)) +
      phase (((if i=1 then 1 else 0 : ℤ):ℝ)*(charts f mirror).delta) := by
  rw [rigid_chord _ ne,mixed]
  let c := charts f mirror
  obtain ⟨e₀,e₁,e₂⟩ := chart_columns f mirror
  change columnAngle (f 0)=Signed mirror (c.tri-c.sq) at e₀
  change columnAngle (f 1)=Signed mirror (c.tri-c.sq+c.delta) at e₁
  change columnAngle (f 2)=Signed mirror (-c.tri-c.sq) at e₂
  have fl : c.flip = mirror := rfl
  change chartAngle c true _ = signed _ (chartAngle c false _) + phase (_*c.delta)
  have col (j : Fin 3) : columnAngle (f j) = Signed mirror
      (if j=2 then -c.tri-c.sq else if j=1 then c.tri-c.sq+c.delta else c.tri-c.sq) := by
    fin_cases j <;> first | exact e₀ | exact e₁ | exact e₂
  rw [col]
  fin_cases i
  all_goals
    cases hm : mirror <;> simp [chartAngle,fl,hm,Signed,signed,phase,sub_mul,add_mul,
      Real.Angle.coe_add,Real.Angle.coe_sub,Real.Angle.coe_neg] <;> abel

end
end PolygonDissection.ExteriorChordWinding
#print axioms PolygonDissection.ExteriorChordWinding.chart_forward
