import PolygonDissection.LeafFieldAngleExclusion
import PolygonDissection.LeafRawDemand
import PolygonDissection.LeafAngleCut
import PolygonDissection.LeafOwnerAnglePeriod
import PolygonDissection.LeafColoredCirculation

/-! The positive-rank witness is a component of the actual VD graph,
and contains a specified nonintegral real corner of one of the pieces. -/
namespace PolygonDissection.LeafActualNonforest

open Set ProblemStatement CommonEdgeOwners LeafRawPlacement LeafRawTargetProfile
open LeafProjectedArea LeafRealPieces LeafVDAngleBalance LeafActualAngleBridge LeafRawVDProfile
open LeafRealAngleFiber CellAngularFiber LeafAngleDemand CellAngleAccounting
open scoped BigOperators
noncomputable section
set_option maxHeartbeats 1200000
set_option maxRecDepth 3000

variable {A : Type*} [Fintype A] {P : A → Set Plane} (f : A → RigidMotion)
variable (t : Raw (withExterior (triangle unitAreaSide) P)) (s : Raw (withExterior (square 1) (fun i => (f i).toEquiv '' P i)))

def Witness {B : Type*} [Fintype B] {pieces : B → Set Plane} (maps : B → RigidMotion)
    (tri : Raw (withExterior (triangle unitAreaSide) pieces))
    (sq : Raw (withExterior (square 1) (fun i => (maps i).toEquiv '' pieces i))) : Prop :=
  let et := piecesOnly tri.edges
  let es := piecesOnly sq.edges
  let src := LeafActualVD.src et es maps (fun _ => rfl)
  let dst := LeafActualVD.dst et es maps (fun _ => rfl)
  ∃ edge : LeafActualVD.Edge et es maps,
    (∀ k : ℤ, realAngle tri.data tri.cornerEquivalence
      (Tcorner et es maps (fun _ => rfl) tri.piece_start edge) ≠ (k : ℝ)) ∧
    0 < LeafVDComponent.rank src dst (src edge)

/-- An actual angle outside the integer grid has an alternative path between
its endpoints, consisting entirely of other off-grid corners. -/
def CircuitOutside (H : AddSubgroup ℝ) : Prop :=
  let et := piecesOnly t.edges
  let es := piecesOnly s.edges
  let u := LeafActualVD.src et es f (fun _ => rfl)
  let v := LeafActualVD.dst et es f (fun _ => rfl)
  let a := fun e => realAngle t.data t.cornerEquivalence
    (Tcorner et es f (fun _ => rfl) t.piece_start e)
  ∃ e, a e ∉ H ∧
    LeafVDComponent.Connected (fun j : {i // i ≠ e ∧ a i ∉ H} => u j)
      (fun j => v j) (u e) (v e)

abbrev OffGridCircuit := CircuitOutside f t s (Int.castAddHom ℝ).range
abbrev ExceptionalCircuit := CircuitOutside f t s (angleUnits RationalDirectionField.field)

theorem circuit_mono {H J : AddSubgroup ℝ} (sub : H ≤ J)
    (h : CircuitOutside f t s J) : CircuitOutside f t s H := by
  obtain ⟨e,he,hp⟩ := h
  refine ⟨e,fun h => he (sub h),Relation.ReflTransGen.mono ?_ hp⟩
  rintro x y ⟨j,hj⟩
  exact ⟨⟨j.val,j.property.1,fun h => j.property.2 (sub h)⟩,hj⟩

private theorem int_units (k : ℤ) : (k:ℝ) ∈ angleUnits RationalDirectionField.field := by
  exact_mod_cast rational_units (k:ℚ)

/-- A nonzero rational circulation annihilated also by each owner sum.
Every rational-angle corner can be deleted before this rank test. -/
def ColoredKernel : Prop := by
  classical
  let et := piecesOnly t.edges
  let es := piecesOnly s.edges
  let u := LeafActualVD.src et es f (fun _ => rfl)
  let v := LeafActualVD.dst et es f (fun _ => rfl)
  let c := Tcorner et es f (fun _ => rfl) t.piece_start
  letI : Fintype (LeafActualVD.Edge et es f) := Fintype.ofFinite _
  exact ∃ (y : LeafActualVD.Edge et es f → ℚ) (e : LeafActualVD.Edge et es f), y e = 1 ∧
    LeafColoredCirculation.Balanced u v (fun j => (c j).val.1) y ∧
    ∀ j, (∃ q : ℚ, realAngle t.data t.cornerEquivalence (c j) = q) → y j = 0

def ColoredKernelAt (mark : RealCorner (Q := withExterior (triangle unitAreaSide) P)) : Prop := by
  classical
  let et := piecesOnly t.edges
  let es := piecesOnly s.edges
  let u := LeafActualVD.src et es f (fun _ => rfl)
  let v := LeafActualVD.dst et es f (fun _ => rfl)
  let c := Tcorner et es f (fun _ => rfl) t.piece_start
  letI : Fintype (LeafActualVD.Edge et es f) := Fintype.ofFinite _
  exact ∃ (y : LeafActualVD.Edge et es f → ℚ), y (c.symm mark) = 1 ∧
    LeafColoredCirculation.Balanced u v (fun j => (c j).val.1) y ∧
    ∀ j, (∃ q : ℚ, realAngle t.data t.cornerEquivalence (c j) = q) → y j = 0

theorem selected_flow
    (hp : ∀ i, SimplePolygon (P i))
    (ct : (⋃ i, P i) = triangle unitAreaSide) (cs : (⋃ i, (f i).toEquiv '' P i) = square 1)
    (dt : Pairwise (fun i j => Disjoint (interior (P i)) (interior (P j))))
    (ds : Pairwise (fun i j => Disjoint (interior ((f i).toEquiv '' P i)) (interior ((f j).toEquiv '' P j))))
    (hang : ∀ c : RealCorner (Q := withExterior (triangle unitAreaSide) P),
      realAngle s.data s.cornerEquivalence (intrinsicCongr f (fun _ => rfl) c) = (realAngle t.data t.cornerEquivalence) c)
    (mark : RealCorner (Q := withExterior (triangle unitAreaSide) P))
    (irr : ∀ q : ℚ, realAngle t.data t.cornerEquivalence mark ≠ q) :
    ColoredKernelAt f t s mark := by
  classical
  let triEdges := piecesOnly t.edges
  let sqEdges := piecesOnly s.edges
  let src := LeafActualVD.src triEdges sqEdges f (fun _ => rfl)
  let dst := LeafActualVD.dst triEdges sqEdges f (fun _ => rfl)
  let corner := Tcorner triEdges sqEdges f (fun _ => rfl) t.piece_start
  letI (p : Plane) : Fintype (Fiber t.data p) := Fintype.ofFinite _
  letI (p : Plane) : Fintype (Fiber s.data p) := Fintype.ofFinite _
  letI : Fintype (RealCorner (Q := withExterior (triangle unitAreaSide) P)) :=
    Fintype.ofInjective (raw t.data t.cornerEquivalence) (raw_injective t.data t.cornerEquivalence)
  letI : Fintype (RealCorner (Q := withExterior (square 1) (fun i => (f i).toEquiv '' P i))) :=
    Fintype.ofInjective (raw s.data s.cornerEquivalence) (raw_injective s.data s.cornerEquivalence)
  letI : Fintype (LeafActualVD.Edge triEdges sqEdges f) := Fintype.ofFinite _
  letI : Fintype (LeafActualVD.V triEdges sqEdges) := Fintype.ofFinite _
  let b := LeafRawDemand.actualBudget t s
  have hb := LeafRawDemand.realize f t s hp ct cs dt ds hang
  let e := corner.symm mark
  let w := fun j => realAngle t.data t.cornerEquivalence (corner j) - 6
  have irrational (q : ℚ) : w e ≠ q := by
    intro eq
    change realAngle t.data t.cornerEquivalence (corner (corner.symm mark))-6 = q at eq
    rw [corner.apply_symm_apply] at eq
    apply irr (q+6); push_cast; linarith
  have owners (i : A) : ∃ k : ℤ, (∑ j, if (corner j).val.1 = i then w j else 0) = k := by
    obtain ⟨k,hk⟩ := LeafOwnerAnglePeriod.intrinsic_period t i
    refine ⟨k,?_⟩
    rw [← hk,← corner.sum_comp]
  obtain ⟨y,hy,bal,zero⟩ := LeafColoredCirculation.descend src dst (fun j => (corner j).val.1)
    w e irrational (fun x => ⟨b x,hb x⟩) owners
  refine ⟨y,hy,bal,?_⟩
  rintro j ⟨q,hq⟩
  apply zero j
  refine ⟨q-6,?_⟩
  change realAngle t.data t.cornerEquivalence (corner j) - 6 = _
  rw [hq]; push_cast; rfl


theorem actual_obstructions
    (hp : ∀ i, SimplePolygon (P i))
    (ct : (⋃ i, P i) = triangle unitAreaSide) (cs : (⋃ i, (f i).toEquiv '' P i) = square 1)
    (dt : Pairwise (fun i j => Disjoint (interior (P i)) (interior (P j))))
    (ds : Pairwise (fun i j => Disjoint (interior ((f i).toEquiv '' P i)) (interior ((f j).toEquiv '' P j))))
    (hang : ∀ c : RealCorner (Q := withExterior (triangle unitAreaSide) P),
      realAngle s.data s.cornerEquivalence (intrinsicCongr f (fun _ => rfl) c) = (realAngle t.data t.cornerEquivalence) c) :
    Witness f t s ∧ ExceptionalCircuit f t s ∧ ColoredKernel f t s := by
  classical
  let triEdges := piecesOnly t.edges
  let sqEdges := piecesOnly s.edges
  let src := LeafActualVD.src triEdges sqEdges f (fun _ => rfl)
  let dst := LeafActualVD.dst triEdges sqEdges f (fun _ => rfl)
  let corner := Tcorner triEdges sqEdges f (fun _ => rfl) t.piece_start
  letI (p : Plane) : Fintype (Fiber t.data p) := Fintype.ofFinite _
  letI (p : Plane) : Fintype (Fiber s.data p) := Fintype.ofFinite _
  letI : Fintype (RealCorner (Q := withExterior (triangle unitAreaSide) P)) :=
    Fintype.ofInjective (raw t.data t.cornerEquivalence) (raw_injective t.data t.cornerEquivalence)
  letI : Fintype (RealCorner (Q := withExterior (square 1) (fun i => (f i).toEquiv '' P i))) :=
    Fintype.ofInjective (raw s.data s.cornerEquivalence) (raw_injective s.data s.cornerEquivalence)
  letI : Fintype (LeafActualVD.Edge triEdges sqEdges f) := Fintype.ofFinite _
  letI : Fintype (LeafActualVD.V triEdges sqEdges) := Fintype.ofFinite _
  let b := LeafRawDemand.actualBudget t s
  have hb := LeafRawDemand.realize f t s hp ct cs dt ds hang
  let K := RationalDirectionField.field
  let H := angleUnits K
  obtain ⟨c,exceptional⟩ := exceptional_corner f t s hp ct cs dt ds hang K rational_grid_field
    RationalDirectionField.sqrt_three (RationalDirectionField.side_not_mem _ unit_side_pos unit_side_fourth)
  have hc (k : ℤ) : realAngle t.data t.cornerEquivalence c ≠ k :=
    fun eq => exceptional (eq ▸ int_units k)
  let e := corner.symm c
  have he : corner e = c := corner.apply_symm_apply c
  refine ⟨?_,?_,?_⟩
  · refine ⟨e,he ▸ hc,?_⟩
    by_contra! zero
    let r := src e
    letI : Fintype (LeafVDComponent.CV src dst r) := Fintype.ofFinite _
    letI : Fintype (LeafVDComponent.CE src dst r) := Fintype.ofFinite _
    have hs := component_angle_supply src dst r (fun x => (realAngle t.data t.cornerEquivalence) (corner x)) b hb
    obtain ⟨k,hk⟩ := hs.2.2 (Nat.eq_zero_of_le_zero zero) ⟨e,Relation.ReflTransGen.refl⟩
    exact hc k (he ▸ hk)
  · refine ⟨e,?_,?_⟩
    · change realAngle t.data t.cornerEquivalence (corner e) ∉ H
      rwa [he]
    let a := fun e => realAngle t.data t.cornerEquivalence (corner e)
    let w := fun e => a e - 6
    have six : (6:ℝ) ∈ H := by simpa using int_units 6
    have mem (j) : w j ∈ H ↔ a j ∈ H := by
      constructor
      · intro h
        simpa [w] using H.add_mem h six
      · intro h
        exact H.sub_mem h six
    have hflow (x) : LeafComponentBalance.demand src dst w x ∈ H :=
      (hb x) ▸ int_units (b x)
    have ne : w e ∉ H := fun h => exceptional (he ▸ (mem e).mp h)
    have path := LeafAngleCut.detour src dst w H hflow e ne
    apply Relation.ReflTransGen.mono _ path
    rintro x y ⟨j,hj⟩
    exact ⟨⟨j.val,j.property.1,fun h => j.property.2 ((mem _).mpr h)⟩,hj⟩

  · obtain ⟨y,hy,bal,zero⟩ := selected_flow f t s hp ct cs dt ds hang c
      (fun q eq => exceptional (eq ▸ rational_units q))
    exact ⟨y,e,hy,bal,zero⟩

theorem with_exceptional_circuit
    (hp : ∀ i, SimplePolygon (P i))
    (ct : (⋃ i, P i) = triangle unitAreaSide) (cs : (⋃ i, (f i).toEquiv '' P i) = square 1)
    (dt : Pairwise (fun i j => Disjoint (interior (P i)) (interior (P j))))
    (ds : Pairwise (fun i j => Disjoint (interior ((f i).toEquiv '' P i)) (interior ((f j).toEquiv '' P j))))
    (hang : ∀ c : RealCorner (Q := withExterior (triangle unitAreaSide) P),
      realAngle s.data s.cornerEquivalence (intrinsicCongr f (fun _ => rfl) c) = (realAngle t.data t.cornerEquivalence) c) :
    Witness f t s ∧ ExceptionalCircuit f t s := by
  obtain ⟨hn,hc,_⟩ := actual_obstructions f t s hp ct cs dt ds hang
  exact ⟨hn,hc⟩

theorem with_circuit
    (hp : ∀ i, SimplePolygon (P i))
    (ct : (⋃ i, P i) = triangle unitAreaSide) (cs : (⋃ i, (f i).toEquiv '' P i) = square 1)
    (dt : Pairwise (fun i j => Disjoint (interior (P i)) (interior (P j))))
    (ds : Pairwise (fun i j => Disjoint (interior ((f i).toEquiv '' P i)) (interior ((f j).toEquiv '' P j))))
    (hang : ∀ c : RealCorner (Q := withExterior (triangle unitAreaSide) P),
      realAngle s.data s.cornerEquivalence (intrinsicCongr f (fun _ => rfl) c) = (realAngle t.data t.cornerEquivalence) c) :
    Witness f t s ∧ OffGridCircuit f t s := by
  obtain ⟨hn,h⟩ := with_exceptional_circuit f t s hp ct cs dt ds hang
  exact ⟨hn,circuit_mono f t s (by rintro _ ⟨k,rfl⟩; exact int_units k) h⟩

theorem of_placements
    (hp : ∀ i, SimplePolygon (P i))
    (ct : (⋃ i, P i) = triangle unitAreaSide) (cs : (⋃ i, (f i).toEquiv '' P i) = square 1)
    (dt : Pairwise (fun i j => Disjoint (interior (P i)) (interior (P j))))
    (ds : Pairwise (fun i j => Disjoint (interior ((f i).toEquiv '' P i)) (interior ((f j).toEquiv '' P j))))
    (hang : ∀ c : RealCorner (Q := withExterior (triangle unitAreaSide) P),
      realAngle s.data s.cornerEquivalence (intrinsicCongr f (fun _ => rfl) c) = (realAngle t.data t.cornerEquivalence) c) :
    Witness f t s :=
  (with_circuit f t s hp ct cs dt ds hang).1

/-- An actual normalized dissection supplies all ordinary placement laws
and a positive component on exactly those placements, before classification. -/
theorem of_normalized (h : AtMostThree SimplePolygon (triangle unitAreaSide) (square 1)) :
    ∃ (P : Fin 3 → Set Plane) (f : Fin 3 → RigidMotion),
      ∃ t : Raw (withExterior (triangle unitAreaSide) P),
      ∃ s : Raw (withExterior (square 1) (fun i => (f i).toEquiv '' P i)),
      (∀ i, SimplePolygon (P i)) ∧ (⋃ i, P i) = triangle unitAreaSide ∧
      (⋃ i, (f i).toEquiv '' P i) = square 1 ∧
      Pairwise (fun i j => Disjoint (interior (P i)) (interior (P j))) ∧
      Pairwise (fun i j => Disjoint (interior ((f i).toEquiv '' P i)) (interior ((f j).toEquiv '' P j))) ∧
      Witness f t s := by
  obtain ⟨P,f,t,s,hp,ct,cs,dt,ds,hang⟩ := LeafRawPair.exists_of_normalized h
  exact ⟨P,f,t,s,hp,ct,cs,dt,ds,of_placements f t s hp ct cs dt ds hang⟩

end
end PolygonDissection.LeafActualNonforest

#print axioms PolygonDissection.LeafActualNonforest.of_normalized

#print axioms PolygonDissection.LeafActualNonforest.with_circuit

#print axioms PolygonDissection.LeafActualNonforest.actual_obstructions
