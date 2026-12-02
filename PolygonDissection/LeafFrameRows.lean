import PolygonDissection.FramePointScores
import PolygonDissection.LeafFrameContact
import PolygonDissection.LeafSharedRawSurplus

namespace PolygonDissection.LeafFrameRows
open Set ProblemStatement LeafRawPlacement CellOwnerWitness CellKernelCount CellKernelMarking
open CellAngularFiber LeafAngleDemand LeafAngleSupply LeafSharedRawSurplus SharedFrameLayout
open LeafFrameInventory LeafUnorientedFrame FramePointScores SharedFrameSector
open scoped Classical BigOperators
noncomputable section
variable {A : Type*} [Fintype A] {Q : Option A → Set Plane}
variable (w : Raw Q) (side : Bool) (f : A → RigidMotion) (tri sq : Set (Bool × Frame))

def units {p} (d : Fiber w.data p) := sectorAngle w.data p d/(Real.pi/6)
def label {p} (d : Fiber w.data p) := marks f tri sq (side,frame w d.val)
def row (p : Plane) [Fintype (Fiber w.data p)] : Score :=
  ∑ d ∈ trueSectors w.data p, score (readSector w side f tri sq d.val)

theorem six {p} (d : Fiber w.data p) : units w d=6 ↔ sectorAngle w.data p d=Real.pi := by
  unfold units
  rw [div_eq_iff (by positivity : Real.pi/6≠0)]; ring_nf

theorem total {p} [Fintype (Fiber w.data p)] (hp : p∈w.vertices) (cw : ∀ i, IsClosed (Q i))
    (reg : ∀ i, closure (interior (Q i))=Q i)
    (dis : Pairwise (fun i j => Disjoint (interior (Q i)) (interior (Q j)))) :
    (∀ d : Fiber w.data p, 0<units w d) ∧ ∑ d : Fiber w.data p, units w d=12 := by
  refine ⟨fun d => div_pos (w.sector_positive cw reg dis p d) (by positivity),?_⟩
  simp only [units,← Finset.sum_div,w.sector_sum cw reg dis p hp]
  rw [div_eq_iff (by positivity : Real.pi/6≠0)]; ring

theorem all {p} [Fintype (Fiber w.data p)] : row w side f tri sq p = ∑ d : Fiber w.data p,
    if d.val.1=none then 0 else weight (units w d) (label w side f tri sq d) := by
  unfold row trueSectors
  rw [Finset.sum_filter]
  apply Finset.sum_congr rfl
  intro d _
  have h := true_iff w.data w.vertices w.size w.distinct w.boundary w.intersections w.exactParams w.vertex_mem d.val
  rw [d.property,angle_on_fiber] at h
  by_cases ext : d.val.1=none
  · simp [ext]
  · by_cases flat : units w d=6
    · have ang := (six w d).mp flat
      simp [ext,h,ang,weight,flat]
    · have ang : sectorAngle w.data p d≠Real.pi := fun e => flat ((six w d).mpr e)
      change sectorAngle w.data p d/(Real.pi/6)≠6 at flat
      simp [ext,h,ang,weight,flat,readSector,angle_on_fiber,units,label]

theorem inside_row {p n} [Fintype (Fiber w.data p)] (no : ¬ onExterior w.data p)
    (e : Fin n ≃ Fiber w.data p) : row w side f tri sq p =
    ∑ i, weight (units w (e i)) (label w side f tri sq (e i)) := by
  rw [all,← Equiv.sum_comp e]
  exact Finset.sum_congr rfl fun i _ => if_neg (fun h => no ⟨_,(e i).property,h⟩)

theorem outside_row {p n} [Fintype (Fiber w.data p)] (e : Fin (n+1) ≃ Fiber w.data p)
    (he : (e 0).val.1=none) : row w side f tri sq p =
    ∑ i : Fin n, weight (units w (e i.succ)) (label w side f tri sq (e i.succ)) := by
  rw [all,← Equiv.sum_comp e,Fin.sum_univ_succ,if_pos he,zero_add]
  apply Finset.sum_congr rfl
  intro i _
  apply if_neg
  intro eq
  have pt := same_start_owner w.data (e i.succ).val (e 0).val ((e _).property.trans (e _).property.symm) (eq.trans he.symm)
  exact Fin.succ_ne_zero i (e.injective (Subtype.ext pt))

variable {B : Option (Fin 3) → Set Plane}
theorem inner_degree (w : Raw B) (p : Plane) [Fintype (Fiber w.data p)] (no : ¬ onExterior w.data p) :
    degree w.data p ≤ 3 := by
  have real (d : Fiber w.data p) : d.val.1≠none := fun h => no ⟨_,d.property,h⟩
  let owner (d : Fiber w.data p) : Fin 3 := d.val.1.get (Option.isSome_iff_ne_none.mpr (real d))
  have own (d : Fiber w.data p) : some (owner d)=d.val.1 := by simp [owner]
  have inj : Function.Injective owner := fun x y h => Subtype.ext
    (same_start_owner w.data _ _ (x.property.trans y.property.symm) ((own x).symm.trans ((congrArg some h).trans (own y))))
  rw [degree_eq_card,Nat.card_eq_fintype_card]; simpa using Fintype.card_le_of_injective _ inj

theorem interior (w : Raw B) (C : Finset Plane) (side : Bool) (f : Fin 3 → RigidMotion)
    (tri sq : Set (Bool × Frame)) (p : ↥w.vertices) [Fintype (Fiber w.data p.val)]
    (no : ¬ onExterior w.data p.val) (pos : ∀ d : Fiber w.data p.val, 0<units w d)
    (sum : ∑ d : Fiber w.data p.val, units w d=12) :
    Bounded side (role w C p) (row w side f tri sq p.val) := by
  letI := w.fiber_nonempty p.val p.property
  obtain ⟨v,_,large⟩ := Finset.exists_max_image (Finset.univ : Finset (Fiber w.data p.val)) (units w) Finset.univ_nonempty
  have lo := degree_ge_two w.data p.val v.val v.property
  have hi := inner_degree w p.val no
  rcases (show degree w.data p.val=2 ∨ degree w.data p.val=3 by omega) with h|h
  · obtain ⟨e,_,_⟩ := LeafFrameContact.order w v h (by decide)
    have same := across_two w p.val h (e 0) (e 1)
    have marksEq : label w side f tri sq (e 0)=label w side f tri sq (e 1) :=
      congrArg (fun q => marks f tri sq (side,q)) same
    rw [inside_row _ _ _ _ _ no e,Fin.sum_univ_two,marksEq]
    simp [role,no,h]
    exact ordinary_point side _ _ _ (by simpa [Fin.sum_univ_two] using (e.sum_comp (units w)).trans sum)
  · obtain ⟨e,zero,_⟩ := LeafFrameContact.order w v h (by decide)
    have ez : e 0=v := zero
    let x := units w (e 0); let y := units w (e 1); let z := units w (e 2)
    have yy : y≤x := by unfold x y; rw [ez]; exact large _ (Finset.mem_univ _)
    have zz : z≤x := by unfold x z; rw [ez]; exact large _ (Finset.mem_univ _)
    have eq : x+y+z=12 := by simpa [x,y,z,Fin.sum_univ_three,add_assoc] using (e.sum_comp (units w)).trans sum
    have xp : 0<x := pos _; have yp : 0<y := pos _; have zp : 0<z := pos _
    have ys : y<6 := by linarith
    have zs : z<6 := by linarith
    have fv : (∃ d : Fiber w.data p.val, sectorAngle w.data p.val d=Real.pi) ↔ x=6 := by
      constructor
      · rintro ⟨d,hd⟩
        obtain ⟨i,rfl⟩ := e.surjective d
        have hh := (six w (e i)).mpr hd
        fin_cases i
        · exact hh
        · exact (ys.ne hh).elim
        · exact (zs.ne hh).elim
      · exact fun hh => ⟨e 0,(six _ _).mp hh⟩
    have gt (d : Fiber w.data p.val) : Real.pi<sectorAngle w.data p.val d ↔ 6<units w d := by
      rw [units,lt_div_iff₀ (by positivity : 0<Real.pi/6)]; ring_nf
    have rv : (∃ d : Fiber w.data p.val, Real.pi<sectorAngle w.data p.val d) ↔ 6<x := by
      constructor
      · rintro ⟨d,hd⟩
        exact lt_of_lt_of_le ((gt d).mp hd) (show units w d ≤ x by unfold x; rw [ez]; exact large _ (Finset.mem_univ _))
      · exact fun hh => ⟨e 0,(gt _).mpr hh⟩
    have labels (hh : x=6) : label w side f tri sq (e 1)=label w side f tri sq (e 2) := by
      apply congrArg (fun q => marks f tri sq (side,q))
      exact across_flat w _ h (e 0) (e 1) (e 2) ((six _ _).mp hh)
        (e.injective.ne (by decide)) (e.injective.ne (by decide))
    rw [inside_row _ _ _ _ _ no e,Fin.sum_univ_three]
    simpa [role,no,h,innerType,fv,rv,x,y,z,add_assoc] using
      interior_three side x y z _ _ _ xp yp zp ys zs eq labels

end
end PolygonDissection.LeafFrameRows
#print axioms PolygonDissection.LeafFrameRows.interior
