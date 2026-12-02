import PolygonDissection.LeafTraceSites
import PolygonDissection.LeafRawPair
import PolygonDissection.LeafTwoPassBound

/-! Original normalized dissection -> an intrinsic trace-component
inequality. All objects, including the leaf pairing, are obtained from
the same actual placements. The definition of a trace class has no
reference to a leaf numbering, virtual turn, target family or solver. -/
namespace PolygonDissection.ActualTraceBound
open Set ProblemStatement CommonEdgeOwners LeafRawPlacement LeafRealPieces
open LeafActualVD LeafActualComponent LeafVDComponent LeafPairTransport
open LeafActualPairing LeafGeometricPairing LeafTrueEdges LeafSlotPairing
open LeafRawTargetProfile

noncomputable section
variable {P : Fin 3 → Set Plane} (f : Fin 3 → RigidMotion)
variable (t : Raw (withExterior (triangle unitAreaSide) P))
variable (s : Raw (withExterior (square 1) (fun i => (f i).toEquiv '' P i)))
local notation "T" => piecesOnly t.edges
local notation "S" => piecesOnly s.edges
local notation "C" => Cs T S f (fun _ => rfl)
local notation "I" => Is T S
local notation "u" => LeafActualVD.src T S f (fun _ => rfl)
local notation "v" => LeafActualVD.dst T S f (fun _ => rfl)

def Step (p q : Leaf I) : Prop :=
  vertex T S p.val = vertex T S q.val ∨ Reach C I p.val q.val

abbrev Tag := Quot (Step f t s)
def tag (p : Leaf I) : Tag f t s := Quot.mk _ p

/-- Connected components of the paired endpoint traces which meet r's
VD component, after identifying all unmatched endpoints at a site. -/
def Classes (r : LeafActualVD.V T S) :=
  {b : Tag f t s // ∃ p : Leaf I, Connected u v r (vertex T S p.val) ∧ tag f t s p = b}

theorem outside {X : Set Plane} {Q : Fin 3 → Set Plane}
    (w : Raw (withExterior X Q)) (hX : SimplePolygon X) (hp : ∀ i, SimplePolygon (Q i))
    (cover : (⋃ i,Q i) = X) (dis : Pairwise (fun i j => Disjoint (interior (Q i)) (interior (Q j)))) :
    ∃ V : Finset Plane, ∀ x ∉ V, ∀ i j k, i ≠ j → x ∈ Q i → x ∈ Q j → x ∈ Q k → k=i ∨ k=j := by
  classical
  refine ⟨Finset.univ.biUnion (fun i => Finset.univ.image (w.v i)),?_⟩
  have unique := CellIncidence.original_at_most_two X Q hX hp cover dis w.n w.v
    w.size w.distinct w.boundary w.intersections
  intro x hx i j k ne hi hj hk
  exact (unique x hx (some i) (some j) (some k) (fun eq => ne (Option.some.inj eq))
    hi hj hk).imp Option.some.inj Option.some.inj

theorem actual_slot_involutive
    (hp : ∀ i, SimplePolygon (P i)) (ct : (⋃ i,P i) = triangle unitAreaSide)
    (cs : (⋃ i,(f i).toEquiv '' P i) = square 1)
    (dt : Pairwise (fun i j => Disjoint (interior (P i)) (interior (P j))))
    (ds : Pairwise (fun i j => Disjoint (interior ((f i).toEquiv '' P i)) (interior ((f j).toEquiv '' P j)))) :
    Function.Involutive I := by
  classical
  have hq (i : Fin 3) : SimplePolygon ((f i).toEquiv '' P i) := by
    apply ProblemNormalization.simplePolygon_image (f i).toEquiv 1 one_ne_zero _ (hp i)
    intro a b; rw [one_mul]; exact (f i).preserves a b
  obtain ⟨vt,ht⟩ := outside t (TargetSimpleTriangle.simple_triangle _ unit_side_pos) hp ct dt
  obtain ⟨vs,hs⟩ := outside s TargetSimpleSquare.simple_unit_square hq cs ds
  have hI := overlap_involutive (LeafActualPairing.p T S) (LeafActualPairing.q T S) placement
    (combined_opposite_unique T S vt vs (fun i => (hp i).1.isClosed) (fun i => (hq i).1.isClosed) ht hs)
  exact lift_involutive _ _ hI (exactReverse_invariant _ hI)

theorem unique_slot_partner (hi : Function.Involutive I) : UniqueOther C I := by
  classical
  letI : Fintype (LeafActualVD.Slot (RealEdges t.edges Option.some) (RealEdges s.edges Option.some)) := Fintype.ofFinite _
  exact LeafComponentCount.uniqueOther_of_involutions C I (Cs_involutive T S f (fun _ => rfl)) hi
    (fun d eq => across_free (LeafActualCongruence.congrEquiv T S f (fun _ => rfl)) d.1 (congrArg Prod.fst eq))

set_option maxHeartbeats 550000 in
theorem actual
    (hp : ∀ i, SimplePolygon (P i)) (ct : (⋃ i,P i) = triangle unitAreaSide)
    (cs : (⋃ i,(f i).toEquiv '' P i) = square 1)
    (dt : Pairwise (fun i j => Disjoint (interior (P i)) (interior (P j))))
    (ds : Pairwise (fun i j => Disjoint (interior ((f i).toEquiv '' P i)) (interior ((f j).toEquiv '' P j))))
    (r : LeafActualVD.V T S) : Nat.card (Classes f t s r) ≤ rankAt T S f (fun _ => rfl) r + 1 := by
  classical
  have hq (i : Fin 3) : SimplePolygon ((f i).toEquiv '' P i) := by
    apply ProblemNormalization.simplePolygon_image (f i).toEquiv 1 one_ne_zero _ (hp i)
    intro a b; rw [one_mul]; exact (f i).preserves a b
  obtain ⟨tc,tr,_,td⟩ := withExterior_data _ _ (TargetSimpleTriangle.simple_triangle _ unit_side_pos) hp ct dt
  obtain ⟨sc,sr,_,sd⟩ := withExterior_data _ _ TargetSimpleSquare.simple_unit_square hq cs ds
  have hi := actual_slot_involutive f t s hp ct cs dt ds
  have two := unique_slot_partner f t s hi
  letI ft : Finite (Tag f t s) := Finite.of_surjective (tag f t s) (by intro c; exact Quot.exists_rep c)
  letI : Finite (Classes f t s r) := by unfold Classes; infer_instance
  letI : Fintype (Classes f t s r) := Fintype.ofFinite _
  rw [Nat.card_eq_fintype_card]
  by_cases any : Nonempty (Classes f t s r)
  swap
  · letI : IsEmpty (Classes f t s r) := not_nonempty_iff.mp any
    simp
  let b := any.some
  let restrict (x : Tag f t s) : Classes f t s r :=
    if h : ∃ p, Connected u v r (vertex T S p.val) ∧ tag f t s p = x then ⟨x,h⟩ else b
  apply LeafTraceSites.bound t s f (fun _ => rfl) r b tc tr td sc sr sd hi two
    (fun p => restrict (tag f t s p))
  · intro p
    apply congrArg restrict
    exact (Quot.sound (r := Step f t s) (Or.inr (partner_spec C I two p).2)).symm
  · intro p q eq
    exact congrArg restrict (Quot.sound (r := Step f t s) (Or.inl eq))
  · rintro ⟨c,p,hm,pc⟩
    refine ⟨p,hm,Subtype.ext ?_⟩
    change (restrict (tag f t s p)).val = c
    dsimp only [restrict]
    rw [dif_pos (show ∃ q, Connected u v r (vertex T S q.val) ∧
      tag f t s q = tag f t s p from ⟨p,hm,rfl⟩)]
    exact pc

/-- One witness simultaneously supplies the two-pass bound and every
trace count. -/
theorem of_normalized (h : AtMostThree SimplePolygon (triangle unitAreaSide) (square 1)) :
    ∃ (P : Fin 3 → Set Plane) (f : Fin 3 → RigidMotion)
      (t : Raw (withExterior (triangle unitAreaSide) P))
      (s : Raw (withExterior (square 1) (fun i => (f i).toEquiv '' P i))),
      (∀ i, SimplePolygon (P i)) ∧ (⋃ i,P i) = triangle unitAreaSide ∧
      (⋃ i,(f i).toEquiv '' P i) = square 1 ∧
      Pairwise (fun i j => Disjoint (interior (P i)) (interior (P j))) ∧
      Pairwise (fun i j => Disjoint (interior ((f i).toEquiv '' P i)) (interior ((f j).toEquiv '' P j))) ∧
      Nat.card (LeafSingleFlatLine.Pass t triangleCorners ⊕ LeafSingleFlatLine.Pass s squareCorners) ≤ 2 ∧
      ∀ r, Nat.card (Classes f t s r) ≤ rankAt (piecesOnly t.edges) (piecesOnly s.edges) f (fun _ => rfl) r + 1 := by
  obtain ⟨P,f,t,s,hp,ct,cs,dt,ds,_⟩ := LeafRawPair.exists_of_normalized h
  exact ⟨P,f,t,s,hp,ct,cs,dt,ds,LeafTwoPassBound.actual_bound f t s hp ct cs dt ds,
    actual f t s hp ct cs dt ds⟩

end
end PolygonDissection.ActualTraceBound
#print axioms PolygonDissection.ActualTraceBound.actual
#print axioms PolygonDissection.ActualTraceBound.of_normalized
