import PolygonDissection.CommonApexExclusion
import PolygonDissection.RawSquareSixtyBudget
import PolygonDissection.LeafSoleCornerAngle

namespace PolygonDissection.SquareSixtyBudget
open Set ProblemStatement CommonEdgeOwners TargetCornerOwnership LeafRawPlacement
open ActualHarmonicSupply LeafRawTargetProfile ProblemNormalization
open CellOwnerWitness CellKernelCount CellKernelMarking CellAngularFiber LeafFrameRows
open LeafSharedRawSurplus SharedFrameLayout LeafAngleSupply LeafAngleDemand
open LeafRealAngleFiber LeafVDAngleBalance
open scoped Classical
noncomputable section
variable {U : Fin 3 → Set Plane} (w : Raw (withExterior (square 1) U))
local notation "θ" => realAngle w.data w.cornerEquivalence

/-- At an exceptional site each particular owner supplies its own true sixty. -/
private theorem extra_owner (p : ↥w.vertices) (hx : extraSite w p) (i : Fin 3) :
    ∃ c : RealCorner (Q:=withExterior (square 1) U), c.val.1=i ∧ c.val.2=p.val ∧ θ c=2 := by
  classical
  letI : Fintype (Fiber w.data p.val) := Fintype.ofFinite _
  have r := hx.1
  have outer : onExterior w.data p.val := by
    by_contra no
    simp only [role,no,if_false] at r
    unfold innerType at r; split_ifs at r
  obtain ⟨d,ds,de⟩ := outer
  have port := exterior_ports w.data _ d ds de
  have cap := portCap w p.val ⟨d,ds,de⟩
  have two : ports w.data p.val=2 := by
    by_contra no
    have cases : ports w.data p.val=0 ∨ ports w.data p.val=1 := by omega
    have ext : onExterior w.data p.val := ⟨d,ds,de⟩
    simp only [role,ext,if_true] at r
    rcases cases with e|e <;> rw [e] at r
    · exact (by decide : ∀ c, outerRole c 0 ≠ .doublePort) _ r
    · exact (by decide : ∀ c, outerRole c 1 ≠ .doublePort) _ r
  let key (a : Fiber w.data p.val) := a.val.1
  have inj : Function.Injective key := fun a b eq =>
    Subtype.ext (same_start_owner w.data _ _ (a.property.trans b.property.symm) eq)
  have count : Fintype.card (Fiber w.data p.val)=4 := by
    rw [← Nat.card_eq_fintype_card,← degree_eq_card]; omega
  have bij := (Fintype.bijective_iff_injective_and_card key).mpr ⟨inj,by simpa using count⟩
  obtain ⟨a,oa⟩ := bij.surjective (some i)
  change a.val.1=some i at oa
  have real : a.val.1≠none := by simp [oa]
  have val := hx.2 a real
  have tc := true_iff w.data w.vertices w.size w.distinct w.boundary w.intersections w.exactParams w.vertex_mem a.val
  rw [a.property,angle_on_fiber] at tc
  have nonflat : sectorAngle w.data p.val a≠Real.pi := fun eq => by linarith only [(six w a).mpr eq,val]
  obtain ⟨c,cp,ca⟩ := raw_covers_kept w.data w.cornerEquivalence w.corner_coordinates p.val a ⟨real,tc.mpr nonflat⟩
  have oc := (raw_coordinates w.data w.cornerEquivalence w.corner_coordinates c).1
  rw [ca,oa] at oc
  refine ⟨c,(Option.some.inj oc).symm,cp,?_⟩
  unfold realAngle; rw [ca,angle_on_fiber]; exact val

variable {P : Fin 3 → Set Plane} {f : Fin 3 → RigidMotion}
variable {t : Raw (withExterior (triangle unitAreaSide) P)}
variable {s : Raw (withExterior (square 1) (fun i => (f i).toEquiv '' P i))}
local notation "Cs" => RealCorner (Q:=withExterior (square 1) (fun i => RigidMotion.toEquiv (f i) '' P i))
local notation "φ" => realAngle s.data s.cornerEquivalence

/-- The noncoincidence obstruction supplies one additional intrinsic
sixty-degree corner at each actual triple-sixty site. -/
theorem marked_sixties (h : Supply f t s) [Fintype Cs] :
    3+(Finset.univ.filter (extraSite s)).card ≤ (Finset.univ.filter (fun c : Cs => φ c=2)).card := by
  classical
  let H := Finset.univ.filter (fun c : Cs => φ c=2)
  let D := Finset.univ.filter (extraSite s)
  have placed (i) := simplePolygon_image (f i).toEquiv 1 one_ne_zero
    (fun x y => by simpa using (f i).preserves x y) (h.simple i)
  obtain ⟨tc,tr,_,_⟩ := withExterior_data _ _ (TargetSimpleTriangle.simple_triangle _ unit_side_pos) h.simple h.triangleCover h.triangleDisjoint
  obtain ⟨sc,sr,_,_⟩ := withExterior_data _ _ TargetSimpleSquare.simple_unit_square placed h.squareCover h.squareDisjoint
  choose c own apex ang using LeafLengthMoment.has_sixty_at t f h.simple h.triangleCover h.squareCover h.triangleDisjoint
  let apexMark (i : Fin 3) : H := ⟨intrinsicCongr f (fun _ => rfl) (c i),
    Finset.mem_filter.mpr ⟨Finset.mem_univ _,(t.angles_congruent s tc tr sc sr f (fun _ => rfl) (c i)).trans (ang i)⟩⟩
  have apexOwn (i) : (apexMark i).val.val.1=i := own i
  have separated (p : D) : ∃ i, (apexMark i).val.val.2≠p.val.val := by
    by_contra! all
    apply CommonApexClipping.no_shared_apex h p.val.val
    intro i
    obtain ⟨j,loc⟩ := apex i
    have inP := (h.simple (c i).val.1).1.isClosed.frontier_subset (c i).property.1
    have atP := all i
    change (f (c i).val.1).toEquiv (c i).val.2=p.val.val at atP
    rw [loc,own] at inP atP
    exact ⟨j,inP,atP⟩
  choose missed outside using separated
  choose other otherOwn otherPt otherAngle using fun p : D =>
    extra_owner s p.val (Finset.mem_filter.mp p.property).2 (missed p)
  let fresh (p : D) : H := ⟨other p,Finset.mem_filter.mpr ⟨Finset.mem_univ _,otherAngle p⟩⟩
  have apart (i) (p : D) (eq : apexMark i=fresh p) : False := by
    have same : i=missed p := (apexOwn i).symm.trans
      ((congrArg (fun x : H => x.val.val.1) eq).trans (otherOwn p))
    subst i
    exact outside p ((congrArg (fun x : H => x.val.val.2) eq).trans (otherPt p))
  let tag : Fin 3 ⊕ D → H := Sum.elim apexMark fresh
  have inj : Function.Injective tag := by
    rintro (i|p) (j|q) eq
    · exact congrArg Sum.inl ((apexOwn i).symm.trans ((congrArg (fun x : H => x.val.val.1) eq).trans (apexOwn j)))
    · exact (apart i q eq).elim
    · exact (apart j p eq.symm).elim
    · exact congrArg Sum.inr (Subtype.ext (Subtype.ext ((otherPt p).symm.trans
        ((congrArg (fun x : H => x.val.val.2) eq).trans (otherPt q)))))
  simpa only [Fintype.card_sum,Fintype.card_fin,Fintype.card_coe] using Fintype.card_le_of_injective tag inj

theorem actual_rational_budget (h : Supply f t s) [Fintype Cs] :
    let n := count (role s squareCorners)
    6+n .port+n .doublePort+n .flat ≤ (Finset.univ.filter (fun c : Cs => rationalAngle (φ c))).card := by
  have placed (i) := simplePolygon_image (f i).toEquiv 1 one_ne_zero
    (fun x y => by simpa using (f i).preserves x y) (h.simple i)
  have budget := actual_square_bound s placed h.squareCover h.squareDisjoint
  have extra := marked_sixties h
  dsimp only at budget ⊢
  omega

/-- Count on the very same square placement used for the apex obstruction. -/
theorem corner_floor (h : Supply f t s) :
    let n := count (role s squareCorners)
    12+n .port+n .doublePort+n .flat ≤ Nat.card Cs := by
  classical
  letI : Fintype Cs := Fintype.ofInjective _ (raw_injective s.data s.cornerEquivalence)
  letI : Fintype (RealCorner (Q:=withExterior (triangle unitAreaSide) P)) :=
    Fintype.ofInjective _ (raw_injective t.data t.cornerEquivalence)
  have placed (i) := simplePolygon_image (f i).toEquiv 1 one_ne_zero
    (fun x y => by simpa using (f i).preserves x y) (h.simple i)
  obtain ⟨tc,tr,_,_⟩ := withExterior_data _ _ (TargetSimpleTriangle.simple_triangle _ unit_side_pos) h.simple h.triangleCover h.triangleDisjoint
  obtain ⟨sc,sr,_,_⟩ := withExterior_data _ _ TargetSimpleSquare.simple_unit_square placed h.squareCover h.squareDisjoint
  let e : RealCorner (Q:=withExterior (triangle unitAreaSide) P) ≃ Cs := intrinsicCongr f (fun _ => rfl)
  have same := Finset.card_equiv e (s:=Finset.univ.filter (fun c => rationalAngle (realAngle t.data t.cornerEquivalence c)))
    (t:=Finset.univ.filter (fun c : Cs => rationalAngle (φ c))) (by
      intro c; simp only [Finset.mem_filter,Finset.mem_univ,true_and]
      rw [show φ (e c)=_ from t.angles_congruent s tc tr sc sr f (fun _ => rfl) c])
  have irr := (actual_inventory h).2
  rw [same,Fintype.card_congr e] at irr
  have rb := actual_rational_budget h
  dsimp only at rb ⊢
  rw [Nat.card_eq_fintype_card]
  omega

end
end PolygonDissection.SquareSixtyBudget

#print axioms PolygonDissection.SquareSixtyBudget.marked_sixties
#print axioms PolygonDissection.SquareSixtyBudget.actual_rational_budget

#print axioms PolygonDissection.SquareSixtyBudget.corner_floor
