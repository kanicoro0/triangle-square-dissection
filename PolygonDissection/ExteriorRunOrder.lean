import PolygonDissection.ExteriorJoinedForward
import PolygonDissection.ExteriorJoinedOpposed
import PolygonDissection.ExteriorLeafRead

namespace PolygonDissection.ExteriorZeroLeaves
open Set ProblemStatement CommonEdgeOwners LeafRawPlacement LeafRawTargetProfile
open CellKernelIntervals CellBoundaryTrueReadout CellBoundaryChain LeafSingleFlatLine LeafProjectedArea
open LeafRealPieces LeafLengthAdditivity
noncomputable section
open scoped Classical

def Forward (a b c : Plane) : Prop :=
  ∃ k : ℝ, 0<k ∧ c.1-b.1=k*(b.1-a.1) ∧ c.2-b.2=k*(b.2-a.2)

theorem Forward.reverse {a b c : Plane} (h : Forward a b c) : Forward c b a := by
  obtain ⟨k,pos,x,y⟩ := h
  refine ⟨k⁻¹,inv_pos.mpr pos,?_,?_⟩
  · rw [show b.1-c.1= -(c.1-b.1) by ring,x]; field_simp; ring
  · rw [show b.2-c.2= -(c.2-b.2) by ring,y]; field_simp; ring

theorem Forward.lengths {a b c : Plane} (h : Forward a b c) :
    length a c=length a b+length b c := by
  obtain ⟨k,pos,x,y⟩ := h
  exact length_add a b c k pos x y

theorem Forward.join {a b c d : Plane} (h : Forward a b c) (g : Forward b c d) :
    Forward a c d := by
  obtain ⟨k,pos,x,y⟩ := h
  obtain ⟨l,good,z,t⟩ := g
  refine ⟨l*k/(1+k),by positivity,?_,?_⟩
  · rw [z,x,show c.1-a.1=(c.1-b.1)+(b.1-a.1) by ring,x]
    field_simp [ne_of_gt (show 0<1+k by linarith)]; ring
  · rw [t,y,show c.2-a.2=(c.2-b.2)+(b.2-a.2) by ring,y]
    field_simp [ne_of_gt (show 0<1+k by linarith)]; ring

/-- All three cuts on a common four-point carrier have consistent
positive lengths. This also rules out the forbidden equal outer ends. -/
theorem four_lengths {a b c d : Plane} (first : Forward a b c) (second : Forward b c d) (ne : a≠b) :
    a≠d ∧ length a d=length a b+length b c+length c d ∧
    length a c+length c d=length a b+length b d := by
  have one := first.lengths
  have two := second.lengths
  have three := (first.join second).lengths
  have pos : 0<length a b := by
    apply Real.sqrt_pos.mpr
    by_contra! bad
    have z : sqDist a b=0 := le_antisymm bad (by unfold sqDist; positivity)
    exact ne (ProblemNormalization.eq_of_sqDist_eq_zero z)
  have n₁ : 0≤length b c := Real.sqrt_nonneg _
  have n₂ : 0≤length c d := Real.sqrt_nonneg _
  refine ⟨?_,by linarith,by linarith⟩
  intro eq
  have zero : length a d=0 := by rw [←eq]; simp [length,sqDist]
  linarith

variable {X : Set Plane} {P : Fin 3 → Set Plane} (w : Raw (withExterior X P)) (C : Finset Plane)
variable (ext : Covers w C)
local notation "D" => w.data
local notation "K" => augmented D C
local notation "hit" => augmentedHits w C ext
local notation "N" => facePerm D K hit (augmented_degree_two D C)
local notation "T" => kernelTwin D K hit
local notation "pt" => passPoint w C

theorem opposed_order (before : Bool) (f g : Pass w C)
    (shared : (if before then (N).symm f.val else f.val)=T (if before then (N).symm g.val else g.val)) :
    let left := if before then pt (N f.val) else pt ((N).symm f.val)
    let right := if before then pt (N g.val) else pt ((N).symm g.val)
    Forward left (pt f.val) (pt g.val) ∧ Forward (pt f.val) (pt g.val) right := by
  have a : Forward (pt ((N).symm f.val)) (pt f.val) (pt (N f.val)) := pass_forward w C ext f
  have b : Forward (pt ((N).symm g.val)) (pt g.val) (pt (N g.val)) := pass_forward w C ext g
  have rev := twin_points w C ext
  cases before
  · change f.val=T g.val at shared
    have l := (congrArg (fun d => pt (N d)) shared).trans (rev _).2
    have r := (congrArg (pt) shared).trans (rev _).1
    exact ⟨l ▸ a,r.symm ▸ b.reverse⟩
  · change (N).symm f.val=T ((N).symm g.val) at shared
    have l := (congrArg (pt) shared).trans (rev _).1
    have r := (congrArg (fun d => pt (N d)) shared).trans (rev _).2
    rw [(N).apply_symm_apply] at l r
    exact ⟨l ▸ a.reverse,r.symm ▸ b⟩

end
end PolygonDissection.ExteriorZeroLeaves
#print axioms PolygonDissection.ExteriorZeroLeaves.four_lengths
#print axioms PolygonDissection.ExteriorZeroLeaves.opposed_order
