import PolygonDissection.ActualSixtyInventory
import PolygonDissection.LeafSharedExteriorFrame

/-! Local angular charges on the square's *actual* vertex fibers. Exterior
and flat sectors are omitted, including arbitrary straight subdivisions. -/
namespace PolygonDissection.SquareSixtyBudget
open Set ProblemStatement CommonEdgeOwners LeafRawPlacement LeafRawTargetProfile
open CellOwnerWitness CellKernelCount CellKernelMarking CellAngularFiber LeafFrameRows
open LeafSharedRawSurplus SharedFrameLayout
open scoped Classical BigOperators
noncomputable section

def trueScore (x : ℝ) : ℤ := if x=6 then 0 else score x

private theorem score_three : score 3 = -1 := by
  have r : rationalAngle 3 := ⟨3,by norm_num⟩
  simp [score,r]

private theorem true_pair (x y : ℝ) (pos : 0<x ∧ 0<y)
    (sum : x+y=3 ∨ x+y=6 ∨ x+y=12) : trueScore x + trueScore y ≤ 0 := by
  by_cases a : x=6
  · obtain _|_|e := sum <;> first | linarith [pos.2] | have b : y=6 := by linarith
    simp [trueScore,a,b]
  by_cases b : y=6
  · obtain _|_|e := sum <;> first | linarith [pos.1] | exfalso; apply a; linarith
  simp only [trueScore,if_neg a,if_neg b]
  apply pair
  · rcases sum with h|h|h <;> rw [h]
    exacts [⟨3,by norm_num⟩,⟨6,by norm_num⟩,⟨12,by norm_num⟩]
  · rcases sum with h|h|h <;> linarith

def baseCharge : Role → ℤ
  | .sole => -1
  | .triple | .doublePort | .reflex | .center => 1
  | _ => 0

variable {U : Fin 3 → Set Plane}
variable (w : Raw (withExterior (square 1) U))
def rawCharge (p : Plane) [Fintype (Fiber w.data p)] : ℤ :=
  ∑ d : Fiber w.data p, if d.val.1=none then 0 else trueScore (units w d)

def extraSite (p : ↥w.vertices) : Prop := role w squareCorners p=.doublePort ∧
  ∀ d : Fiber w.data p.val, d.val.1≠none → units w d=2

private theorem outside {p n} [Fintype (Fiber w.data p)] (e : Fin (n+1) ≃ Fiber w.data p)
    (he : (e 0).val.1=none) :
    rawCharge w p = ∑ i : Fin n, trueScore (units w (e i.succ)) := by
  rw [rawCharge,← e.sum_comp,Fin.sum_univ_succ,if_pos he,zero_add]
  apply Finset.sum_congr rfl
  intro i _
  apply if_neg
  intro h
  have same := same_start_owner w.data (e i.succ).val (e 0).val
    ((e _).property.trans (e _).property.symm) (h.trans he.symm)
  exact Fin.succ_ne_zero i (e.injective (Subtype.ext same))

private theorem inside {p n} [Fintype (Fiber w.data p)] (no : ¬ onExterior w.data p)
    (e : Fin n ≃ Fiber w.data p) :
    rawCharge w p = ∑ i, trueScore (units w (e i)) := by
  rw [rawCharge,← e.sum_comp]
  exact Finset.sum_congr rfl fun i _ => if_neg (fun h => no ⟨_,(e i).property,h⟩)

private theorem interior_bound (p : ↥w.vertices) [Fintype (Fiber w.data p.val)]
    (no : ¬ onExterior w.data p.val) (pos : ∀ d : Fiber w.data p.val, 0<units w d)
    (sum : ∑ d : Fiber w.data p.val, units w d=12) :
    rawCharge w p ≤ baseCharge (role w squareCorners p) := by
  letI := w.fiber_nonempty p.val p.property
  obtain ⟨v,_,largest⟩ := Finset.exists_max_image (Finset.univ : Finset (Fiber w.data p.val)) (units w) Finset.univ_nonempty
  have lo := degree_ge_two w.data _ v.val v.property
  have hi := inner_degree w _ no
  rcases (show degree w.data p.val=2 ∨ degree w.data p.val=3 by omega) with deg|deg
  · obtain ⟨e,_,_⟩ := LeafFrameContact.order w v deg (by decide)
    rw [inside w no e,Fin.sum_univ_two]
    simpa [role,no,deg,baseCharge] using true_pair _ _ ⟨pos _,pos _⟩
      (Or.inr (Or.inr (by simpa [Fin.sum_univ_two] using (e.sum_comp (units w)).trans sum)))
  obtain ⟨e,zero,_⟩ := LeafFrameContact.order w v deg (by decide)
  have ez : e 0=v := zero
  let x := units w (e 0); let y := units w (e 1); let z := units w (e 2)
  have eq : x+y+z=12 := by simpa [x,y,z,Fin.sum_univ_three,add_assoc] using (e.sum_comp (units w)).trans sum
  have ym : y≤x := by unfold x y; rw [ez]; exact largest _ (Finset.mem_univ _)
  have zm : z≤x := by unfold x z; rw [ez]; exact largest _ (Finset.mem_univ _)
  have yp : 0<y := pos _; have zp : 0<z := pos _
  have yn : y<6 := by linarith
  have zn : z<6 := by linarith
  have flat : (∃ d : Fiber w.data p.val, sectorAngle w.data _ d=Real.pi) ↔ x=6 := by
    constructor
    · rintro ⟨d,hd⟩
      obtain ⟨i,rfl⟩ := e.surjective d
      have h := (six w _).mpr hd
      fin_cases i
      exacts [h,(yn.ne h).elim,(zn.ne h).elim]
    · exact fun h => ⟨_,(six w _).mp h⟩
  rw [inside w no e,Fin.sum_univ_three]
  change trueScore x+trueScore y+trueScore z≤_
  simp only [role,no,if_false,deg,if_true,innerType,flat]
  by_cases h : x=6
  · simpa [h,trueScore,baseCharge,yn.ne,zn.ne] using
      true_pair y z ⟨yp,zp⟩ (Or.inr (Or.inl (by linarith)))
  · have bound := triple (x:=x) (y:=y) (z:=z) ⟨12,by norm_num; exact eq⟩
        (by rintro ⟨a,b,c⟩; linarith)
    simp only [if_neg h,trueScore,if_neg yn.ne,if_neg zn.ne,← add_assoc]
    split <;> exact bound

set_option maxHeartbeats 500000 in
private theorem exterior_bound (p : ↥w.vertices) [Fintype (Fiber w.data p.val)]
    (a : Fiber w.data p.val) (ext : a.val.1=none)
    (pos : ∀ d : Fiber w.data p.val, 0<units w d)
    (sum : ∑ d : Fiber w.data p.val, units w d=12) :
    rawCharge w p ≤ baseCharge (role w squareCorners p)+(if extraSite w p then 2 else 0) := by
  have ho : onExterior w.data p.val := ⟨a.val,a.property,ext⟩
  have lo := degree_ge_two w.data p.val a.val a.property
  have cap := portCap w p.val ho
  have ports := exterior_ports w.data p.val a.val a.property ext
  let corner := decide (p.val∈squareCorners)
  have value : units w a=if corner then 9 else 6 := by
    simp only [units,square_exterior_angle w p.val a ext,corner,decide_eq_true_eq]
    split <;> exact mul_div_cancel_right₀ _ (by positivity)
  have roleEq : role w squareCorners p=outerRole corner (degree w.data p.val-2) := by
    simp [role,ho,corner,ports]
  have bonus : (0:ℤ)≤(if extraSite w p then 2 else 0) := by split <;> decide
  rcases (show degree w.data p.val=2 ∨ degree w.data p.val=3 ∨ degree w.data p.val=4 by omega) with h|h|h
  · obtain ⟨e,zero,_⟩ := LeafFrameContact.order w a h (by decide)
    have ez : e 0=a := zero
    have eq := (e.sum_comp (units w)).trans sum
    rw [Fin.sum_univ_two,ez,value] at eq
    rw [outside w (n:=1) e (ez ▸ ext),Fin.sum_univ_one,roleEq,h]
    apply le_add_of_le_of_nonneg _ bonus
    change trueScore (units w (e 1)) ≤ baseCharge (outerRole corner 0)
    cases hc : corner <;> simp only [hc,Bool.false_eq_true,if_false,if_true] at eq
    · rw [show units w (e 1)=6 by linarith]; simp [trueScore,outerRole,baseCharge]
    · rw [show units w (e 1)=3 by linarith]; simp [trueScore,outerRole,baseCharge,score_three]
  · obtain ⟨e,zero,_⟩ := LeafFrameContact.order w a h (by decide)
    have ez : e 0=a := zero
    have eq := (e.sum_comp (units w)).trans sum
    rw [Fin.sum_univ_three,ez,value] at eq
    rw [outside w (n:=2) e (ez ▸ ext),Fin.sum_univ_two,roleEq,h]
    apply le_add_of_le_of_nonneg _ bonus
    change trueScore (units w (e 1))+trueScore (units w (e 2)) ≤ baseCharge (outerRole corner 1)
    cases hc : corner <;> simp only [hc,Bool.false_eq_true,if_false,if_true] at eq
    · exact true_pair _ _ ⟨pos _,pos _⟩ (Or.inr (Or.inl (by linarith)))
    · exact true_pair _ _ ⟨pos _,pos _⟩ (Or.inl (by linarith))
  · obtain ⟨e,zero,_⟩ := LeafFrameContact.order w a h (by decide)
    have ez : e 0=a := zero
    have eq := (e.sum_comp (units w)).trans sum
    rw [Fin.sum_univ_four,ez,value] at eq
    let x := units w (e 1); let y := units w (e 2); let z := units w (e 3)
    have total : x+y+z=if corner then 3 else 6 := by
      cases hc : corner <;> simp [hc,x,y,z] at eq ⊢ <;> linarith
    have xp : 0<x := pos _; have yp : 0<y := pos _; have zp : 0<z := pos _
    have cap3 : x+y+z≤6 := by split at total <;> linarith
    rw [outside w (n:=3) e (ez ▸ ext),Fin.sum_univ_three]
    change trueScore x+trueScore y+trueScore z ≤ _
    simp only [trueScore,if_neg (by linarith : x≠6),if_neg (by linarith : y≠6),if_neg (by linarith : z≠6)]
    by_cases all : x=2 ∧ y=2 ∧ z=2
    · obtain ⟨hx,hy,hz⟩ := all
      have cf : corner=false := by
        cases hc : corner
        · rfl
        · rw [hc,if_pos rfl] at total; linarith only [hx,hy,hz,total]
      have r : role w squareCorners p=.doublePort := by simp [roleEq,h,cf,outerRole]
      have extra : extraSite w p := by
        refine ⟨r,?_⟩
        intro d nd
        obtain ⟨j,rfl⟩ := e.surjective d
        fin_cases j
        exacts [(nd (ez ▸ ext)).elim,hx,hy,hz]
      simp [r,extra,hx,hy,hz,score,baseCharge]
    · have rat : rationalAngle (x+y+z) := by rw [total]; split; exact ⟨3,by norm_num⟩; exact ⟨6,by norm_num⟩
      have b := triple rat all
      have one : baseCharge (role w squareCorners p)=1 := by rw [roleEq,h]; cases corner <;> rfl
      rw [one]; omega

/-- Every geometric square vertex supplies its actual integer score bound. -/
theorem site_bound (hp : ∀ i, SimplePolygon (U i)) (cover : (⋃ i, U i)=square 1)
    (disj : Pairwise (fun i j => Disjoint (interior (U i)) (interior (U j))))
    (p : ↥w.vertices) [Fintype (Fiber w.data p.val)] :
    rawCharge w p ≤ baseCharge (role w squareCorners p)+(if extraSite w p then 2 else 0) := by
  obtain ⟨closed,reg,_,dis⟩ := withExterior_data _ _ TargetSimpleSquare.simple_unit_square hp cover disj
  obtain ⟨pos,sum⟩ := total w p.property closed reg dis
  by_cases outer : onExterior w.data p.val
  · obtain ⟨d,hd,ext⟩ := outer
    exact exterior_bound w p ⟨d,hd⟩ ext pos sum
  · exact le_add_of_le_of_nonneg (interior_bound w p outer pos sum) (by split <;> decide)

open LeafAngleSupply LeafAngleDemand LeafRealAngleFiber LeafVDAngleBalance

private theorem raw_sum (p : Plane) [Fintype (Fiber w.data p)] :
    rawCharge w p = ∑ d ∈ trueSectors w.data p, score (rawAngle w.data d.val/(Real.pi/6)) := by
  classical
  unfold rawCharge trueSectors
  rw [Finset.sum_filter]
  apply Finset.sum_congr rfl
  intro d _
  have h := true_iff w.data w.vertices w.size w.distinct w.boundary w.intersections w.exactParams w.vertex_mem d.val
  rw [d.property,angle_on_fiber] at h
  by_cases exterior : d.val.1=none
  · simp [exterior]
  by_cases fl : units w d=6
  · simp [exterior,h,(six w d).mp fl,trueScore,fl]
  · have ne := mt (six w d).mpr fl
    unfold units at fl
    simp [exterior,h,ne,trueScore,units,fl,angle_on_fiber]

private theorem sum_score {X : Type*} [Fintype X] (v : X → ℝ) :
    ∑ x, score (v x) = 2*((Finset.univ.filter (fun x => v x=2)).card : ℤ)
      - (Finset.univ.filter (fun x => rationalAngle (v x))).card := by
  classical
  have eq (x : X) : score (v x)=2*(if v x=2 then 1 else 0)-(if rationalAngle (v x) then 1 else 0) := by
    by_cases e : v x=2
    · have rat : rationalAngle (v x) := ⟨2,by simpa using e⟩
      simp [score,e,rat,e ▸ rat]
    · by_cases rat : rationalAngle (v x) <;> simp [score,e,rat]
  simp_rw [eq]; rw [Finset.sum_sub_distrib,← Finset.mul_sum]; simp

/-- The complete square inequality uses its real true angles, its own
role counts, and the actual sites where all three sectors are sixty. -/
theorem actual_square_bound (hp : ∀ i, SimplePolygon (U i)) (cover : (⋃ i, U i)=square 1)
    (disj : Pairwise (fun i j => Disjoint (interior (U i)) (interior (U j))))
    [Fintype (RealCorner (Q:=withExterior (square 1) U))] :
    let θ := realAngle w.data w.cornerEquivalence
    let n := count (role w squareCorners)
    2*(Finset.univ.filter (fun c => θ c=2)).card+n .port+n .doublePort+n .flat ≤
      (Finset.univ.filter (fun c => rationalAngle (θ c))).card+
      2*(Finset.univ.filter (extraSite w)).card := by
  classical
  letI (p : Plane) : Fintype (Fiber w.data p) := Fintype.ofFinite _
  let n := count (role w squareCorners)
  have bound := Finset.sum_le_sum (s:=Finset.univ) (fun p _ => site_bound w hp cover disj p)
  rw [Finset.sum_add_distrib,SharedFrameLayout.weighted] at bound
  have extra : (∑ p, if extraSite w p then (2:ℤ) else 0) =
      2*(Finset.univ.filter (extraSite w)).card := by rw [← Finset.sum_filter]; simp [mul_comm]
  rw [extra] at bound
  simp only [baseCharge,mul_one,mul_zero,mul_neg,add_zero,zero_add] at bound
  have eq : (∑ p : ↥w.vertices, rawCharge w p.val) =
      ∑ c, score (realAngle w.data w.cornerEquivalence c) := by
    rw [Finset.sum_coe_sort_eq_attach,Finset.sum_attach w.vertices (fun p => rawCharge w p)]
    simp_rw [raw_sum]
    exact LeafActualAngleInventory.sum_raw w (fun d => score (rawAngle w.data d/(Real.pi/6)))
  rw [eq,sum_score] at bound
  obtain ⟨ep,iq,co,_⟩ := counts w squareCorners (square_corner_raw w)
  rw [squareCorners_card] at co
  have k := w.kernel_count (by simp)
  dsimp only
  omega

end
end PolygonDissection.SquareSixtyBudget

#print axioms PolygonDissection.SquareSixtyBudget.site_bound

#print axioms PolygonDissection.SquareSixtyBudget.actual_square_bound
