import PolygonDissection.ExteriorLeafRead

namespace PolygonDissection.ExteriorChordWinding
open Set ProblemStatement LeafRawPlacement LeafProjectedArea LeafSingleFlatLine
open ExteriorBlockPhase LeafAntipodalRays LeafActualCongruence LeafActualPairing
open LeafGeometricPairing LeafPairTransport ExteriorPortWords ExteriorPortWords.Search
noncomputable section

private theorem chart_phase (c : Charts) (d : Bool) (a : ℝ) :
    chartAngle c d (phase a)=phase (chartRead c d a) := by
  cases d <;> cases hf : c.flip <;>
    simp [chartAngle,chartRead,Signed,signed,phase,hf,add_mul,Real.Angle.coe_add,Real.Angle.coe_neg]

variable {X Y : Type*} {P U : Fin 3 → Set Plane}
variable (E : EdgeSystem P X) (F : EdgeSystem U Y)
variable (c : Charts) (m : Model) (name : Nat → LeafPairTransport.Leaf (I E F))
variable (x : Nat → ℝ) (offset : Nat → ℚ)
variable (read : ∀ j : Nat, j < m.leaves.length → placed E F c ((name j).val,false)=
  phase (x m.leaves[j]!.group + offset j))

private theorem phase_of_slot (j : Nat) :
    placed E F c ((name j).val,false) = chartAngle c (placement (name j).val) (chordArg (p E F (name j).val) (q E F (name j).val)) := by
  cases eq : (name j).val <;> rfl

include read in
private theorem read_lift (j : Nat) (hj : j < m.leaves.length) (d : Bool)
    (disk : placement (name j).val=d) (α : ℝ) (arg : chordArg (p E F (name j).val) (q E F (name j).val)=phase α) :
    ∃ q : ℚ, x m.leaves[j]!.group=chartRead c d α + q := by
  have h := (read j hj).symm.trans (phase_of_slot E F c name j)
  rw [disk,arg,chart_phase] at h
  obtain ⟨k,hk⟩ := phase_winding h
  exact ⟨2*(k:ℚ)-offset j,by push_cast; linarith⟩

include read in
/-- The same lifted phase used in PathRead supplies the two real
coordinate equations for every pass parallel to one named leaf. -/
theorem passRead_of_parallel {A : Type*} [Fintype A] {Q : Option A → Set Plane}
    (w : Raw Q) (C : Finset Plane) (disk : Bool)
    (parallel : ∀ a : Pass w C, ∃ j : Nat, j < m.leaves.length ∧ m.leaves[j]!.group < m.groups ∧
      placement (name j).val=disk ∧ ∃ l : ℝ,
      (w.data.finish a.val.val).1-(w.data.start a.val.val).1=l*((q E F (name j).val).1-(p E F (name j).val).1) ∧
      (w.data.finish a.val.val).2-(w.data.start a.val.val).2=l*((q E F (name j).val).2-(p E F (name j).val).2)) :
    passRead w C disk c (fun i : Fin m.groups => x i.val) := by
  intro a
  obtain ⟨j,hj,hg,side,l,h₁,h₂⟩ := parallel a
  let z := complexVector (q E F (name j).val - p E F (name j).val)
  let α := z.arg/Real.pi
  have normArg : α*Real.pi=z.arg := div_mul_cancel₀ _ Real.pi_ne_zero
  have arg : chordArg (p E F (name j).val) (q E F (name j).val)=phase α := by rw [phase,normArg]; rfl
  obtain ⟨b,eq⟩ := read_lift E F c m name x offset read j hj disk side α arg
  refine ⟨⟨_,hg⟩,b,α,l*‖z‖,eq,?_,?_⟩
  · rw [h₁]; change l*z.re=Real.cos (α*Real.pi)*_
    rw [normArg,← Complex.norm_mul_cos_arg z]; ring
  · rw [h₂]; change l*z.im=Real.sin (α*Real.pi)*_
    rw [normArg,← Complex.norm_mul_sin_arg z]; ring

include read in
/-- A named rational direction locates its chart origin in the same
group phases, including a reflected square chart. -/
theorem frame_of_rational (disk : Bool)
    (one : ∃ j : Nat, j < m.leaves.length ∧ m.leaves[j]!.group < m.groups ∧ placement (name j).val=disk ∧
      ∃ a : ℚ, chordArg (p E F (name j).val) (q E F (name j).val)=phase a) :
    ∃ (g : Fin m.groups) (b : ℚ), x g.val=(if disk then c.sq else c.tri)+b := by
  obtain ⟨j,hj,hg,side,a,arg⟩ := one
  obtain ⟨b,eq⟩ := read_lift E F c m name x offset read j hj disk side a arg
  refine ⟨⟨_,hg⟩,(if disk && c.flip then -a else a)+b,?_⟩
  cases disk <;> cases hf : c.flip <;> simp [chartRead,Signed,hf] at eq ⊢ <;> linarith

end
end PolygonDissection.ExteriorChordWinding
#print axioms PolygonDissection.ExteriorChordWinding.passRead_of_parallel
#print axioms PolygonDissection.ExteriorChordWinding.frame_of_rational
