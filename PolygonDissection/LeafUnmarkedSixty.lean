import PolygonDissection.LeafFrameRows
import PolygonDissection.TripodAngleInventory

/-! When all real branches have at most two true sectors, the signed
60-degree count cancels at every interior vertex. -/
namespace PolygonDissection.LeafUnmarkedSixty
open Set ProblemStatement LeafRawPlacement CellOwnerWitness CellKernelCount CellKernelMarking
open CellAngularFiber LeafSharedRawSurplus SharedFrameLayout LeafFrameRows
open LeafFrameInventory FramePointScores SharedFrameSector TripodAngleInventory
open scoped Classical BigOperators
noncomputable section
variable {B : Option (Fin 3) → Set Plane}
variable (w : Raw B) (side : Bool) (f : Fin 3 → RigidMotion)
abbrev value (p : Plane) [Fintype (Fiber w.data p)] := (row w side f Set.univ ∅ p).2.2

private theorem at_angle (x : ℝ) {p : Plane} (d : Fiber w.data p) :
    (weight x (label w side f Set.univ ∅ d)).2.2 = sign60 x := by
  have m : label w side f Set.univ ∅ d=⟨true,false⟩ := by
    apply congrArg₂ Marks.mk
    · exact decide_eq_true ⟨_,Set.mem_univ _,Relation.EqvGen.refl _⟩
    · simp [mark]
  rw [m]
  by_cases nine : x=2 ∨ x=3 ∨ x=4 ∨ x=6 ∨ x=8 ∨ x=9 ∨ x=10
  · rcases nine with rfl|rfl|rfl|rfl|rfl|rfl|rfl <;> norm_num [weight,kind,score,D,SharedFrameSector.B,g,sign60]
  · push_neg at nine
    obtain ⟨a,b,c,d,e,j,k⟩ := nine
    by_cases lt : x<6 <;> simp [a,b,c,d,e,j,k,lt,weight,kind,score,D,SharedFrameSector.B,g,sign60]

private theorem cancel (k x y : ℝ) (grid : k=6 ∨ k=12) (sum : x+y=k) (xp : 0<x) (yp : 0<y) :
    sign60 x+sign60 y=0 := by
  rw [show y=k-x by linarith]; exact cancel60 k x grid ⟨xp,by linarith⟩

theorem inner (p : ↥w.vertices) [Fintype (Fiber w.data p.val)] (no : ¬onExterior w.data p.val)
    (pos : ∀ d : Fiber w.data p.val, 0<units w d) (sum : ∑ d : Fiber w.data p.val, units w d=12)
    (allFlat : degree w.data p.val=3 → ∃ d : Fiber w.data p.val, units w d=6) :
    value w side f p.val=0 := by
  obtain ⟨v⟩ := w.fiber_nonempty p.val p.property
  have lo := degree_ge_two w.data p.val v.val v.property
  have hi := inner_degree w p.val no
  rcases (show degree w.data p.val=2 ∨ degree w.data p.val=3 by omega) with h|h
  · obtain ⟨e,_,_⟩ := LeafFrameContact.order w v h (by decide)
    rw [value,inside_row _ _ _ _ _ no e,Fin.sum_univ_two]
    simp only [Prod.snd_add,at_angle]
    exact cancel 12 _ _ (Or.inr rfl) (by simpa [Fin.sum_univ_two] using (e.sum_comp (units w)).trans sum) (pos _) (pos _)
  · obtain ⟨a,flat⟩ := allFlat h
    obtain ⟨e,z,_⟩ := LeafFrameContact.order w a h (by decide)
    have ez : e 0=a := z
    rw [value,inside_row _ _ _ _ _ no e,Fin.sum_univ_three]
    simp only [Prod.snd_add,at_angle,ez,flat]
    have h6 : sign60 6=0 := by norm_num [sign60]
    have ang := (e.sum_comp (units w)).trans sum
    rw [Fin.sum_univ_three,ez,flat] at ang
    rw [h6,zero_add]
    exact cancel 6 _ _ (Or.inl rfl) (by linarith only [ang]) (pos _) (pos _)

private theorem small (x y : ℝ) (sx : 0<x) (sy : 0<y) (sum : x+y=3) : sign60 x+sign60 y≤1 := by
  have eq (v : ℝ) (h : v<3) : sign60 v=if v=2 then 1 else 0 := by
    simp [sign60,show v≠8 by linarith,show v≠4 by linarith,show v≠10 by linarith]
  rw [eq x (by linarith),eq y (by linarith)]
  split_ifs <;> (first | decide | exfalso; linarith)

theorem outer (C : Finset Plane) (p : ↥w.vertices) [Fintype (Fiber w.data p.val)]
    (a : Fiber w.data p.val) (ext : a.val.1=none) (pos : ∀ d : Fiber w.data p.val, 0<units w d)
    (sum : ∑ d : Fiber w.data p.val, units w d=12) (cap : degree w.data p.val≤3)
    (grid : units w a=if p.val∈C then if side then 9 else 10 else 6)
    (corner : p.val∈C → side=true ∨ degree w.data p.val=2) :
    if side then value w side f p.val≤(if role w C p=.split then 1 else 0)
    else value w side f p.val=(if role w C p=.sole then 1 else 0) := by
  have o : onExterior w.data p.val := ⟨a.val,a.property,ext⟩
  have lo := degree_ge_two w.data p.val a.val a.property
  have r := exterior_ports w.data p.val a.val a.property ext
  rcases (show degree w.data p.val=2 ∨ degree w.data p.val=3 by omega) with h|h
  · obtain ⟨e,z,_⟩ := LeafFrameContact.order w a h (by decide)
    have ez : e 0=a := z
    have he : (e 0).val.1=none := ez ▸ ext
    have ang := (e.sum_comp (units w)).trans sum
    rw [Fin.sum_univ_two,ez,grid] at ang
    have v : value w side f p.val=sign60 (units w (e 1)) := by
      rw [value,outside_row w side f _ _ (n:=1) e he,Fin.sum_univ_one,at_angle]; rfl
    rw [v]
    cases side <;> by_cases hm : p.val∈C <;> simp [hm] at ang
    · rw [show units w (e 1)=2 by linarith only [ang]]
      norm_num [role,o,r,h,outerRole,hm,sign60] <;> decide
    · rw [show units w (e 1)=6 by linarith only [ang]]
      norm_num [role,o,r,h,outerRole,hm,sign60] <;> decide
    · rw [show units w (e 1)=3 by linarith only [ang]]
      norm_num [role,o,r,h,outerRole,hm,sign60] <;> decide
    · rw [show units w (e 1)=6 by linarith only [ang]]
      norm_num [role,o,r,h,outerRole,hm,sign60] <;> decide
  · obtain ⟨e,z,_⟩ := LeafFrameContact.order w a h (by decide)
    have ez : e 0=a := z
    have he : (e 0).val.1=none := ez ▸ ext
    have ang := (e.sum_comp (units w)).trans sum
    rw [Fin.sum_univ_three,ez,grid] at ang
    have v : value w side f p.val=sign60 (units w (e 1))+sign60 (units w (e 2)) := by
      rw [value,outside_row w side f _ _ (n:=2) e he,Fin.sum_univ_two]
      simp only [Prod.snd_add,at_angle]; rfl
    rw [v]; by_cases hm : p.val∈C
    · have ht := (corner hm).resolve_right (by omega); subst side; simp [hm] at ang
      simpa [role,o,r,h,hm,outerRole] using small _ _ (pos (e 1)) (pos (e 2)) (by linarith only [ang])
    · simp [hm] at ang
      rw [cancel 6 _ _ (Or.inl rfl) (by linarith only [ang]) (pos _) (pos _)]
      cases side <;> simp [role,o,r,h,hm,outerRole]

end
end PolygonDissection.LeafUnmarkedSixty
#print axioms PolygonDissection.LeafUnmarkedSixty.inner
#print axioms PolygonDissection.LeafUnmarkedSixty.outer
