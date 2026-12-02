import PolygonDissection.LeafRibbonCoordinates
import PolygonDissection.LeafDoubleContact

/-! Identify the two occupied arms in the actual raw placement, then
apply the complementary-angle law to two exact overlaps. -/
namespace PolygonDissection.LeafRibbonArms
open Set ProblemStatement LeafRawPlacement LeafRealPieces LeafRibbonCoordinates
open LeafActualVD LeafTrueEdges LeafGeometricPairing LeafTruePermutation
open LeafTrueRuns LeafRawBridge LeafSlotPairing
noncomputable section

variable {A : Type*} [Fintype A] {Q : Option A → Set Plane} (w : Raw Q)
local notation "X" => RealEdges w.edges Option.some

def perm : Equiv.Perm X := Equiv.ofBijective (nextPiece w) (nextPiece_bijective w)

theorem next_owner (x : X) : (piecesOnly w.edges).owner (perm w x) = (piecesOnly w.edges).owner x := by
  apply Option.some.inj
  exact ((realOwner_spec w.edges Option.some (perm w x)).symm.trans
    (nextTrue_owner w.data x.val)).trans (realOwner_spec w.edges Option.some x)

theorem raw_previous (a : X) : ((perm w).symm a).val = LeafDoubleContact.prev w a.val := by
  apply (truePerm w.data).injective
  exact (congrArg Subtype.val ((perm w).apply_symm_apply a)).trans
    ((truePerm w.data).apply_symm_apply a.val).symm

theorem start_unique {a b : X} (ho : (piecesOnly w.edges).owner a = (piecesOnly w.edges).owner b)
    (hp : w.edges.p a.val = w.edges.p b.val) : a = b := by
  have hs := ((realOwner_spec w.edges Option.some a).trans (congrArg Option.some ho)).trans
    (realOwner_spec w.edges Option.some b).symm
  exact Subtype.ext (Subtype.ext (raw_owner_start_injective w.data _ _ hs hp))

theorem two_in_placement
    (hc : ∀ i, IsClosed (Q i)) (hr : ∀ i, closure (interior (Q i)) = Q i)
    (dis : Pairwise (fun i j => Disjoint (interior (Q i)) (interior (Q j))))
    (a b c : X) (ne : a ≠ b) (hb : w.edges.p a.val = w.edges.p b.val)
    (hz : w.edges.p c.val = w.edges.p a.val)
    (ho : w.edges.q a.val = w.edges.p ((perm w).symm b).val)
    (hi : w.edges.p ((perm w).symm a).val = w.edges.q b.val) : c = a ∨ c = b := by
  rw [raw_previous] at ho hi
  have alt := LeafDoubleContact.only_two w hc hr dis a.val b.val (fun h => ne (Subtype.ext h))
    hb ho hi ⟨c.val.val,hz⟩
  exact alt.imp (fun h => Subtype.ext (Subtype.ext h)) (fun h => Subtype.ext (Subtype.ext h))

variable {QT QS : Option A → Set Plane} (t : Raw QT) (s : Raw QS)
variable (f : A → RigidMotion) (hf : ∀ i, (f i).toEquiv '' QT (some i) = QS (some i))
local notation "T" => piecesOnly t.edges
local notation "S" => piecesOnly s.edges
local notation "G" => RealEdges t.edges Option.some ⊕ RealEdges s.edges Option.some
local notation "D" => Slot (RealEdges t.edges Option.some) (RealEdges s.edges Option.some)
local notation "P" => LeafActualPairing.p T S
local notation "Qe" => LeafActualPairing.q T S
local notation "M" => LeafActualPairing.I T S
local notation "I" => Is T S

def next : Equiv.Perm G := Equiv.sumCongr (perm t) (perm s)
def occ (d : D) : G := if d.2 then next t s d.1 else d.1
def owner : G → A := Sum.elim (piecesOnly t.edges).owner (piecesOnly s.edges).owner

theorem readSite (d : D) : (vertex T S d).val = (placement (occ t s d),P (occ t s d)) := by
  rcases d with ⟨x,k⟩; cases x <;> cases k <;> rfl

theorem readOwner (d : D) : (edge T S f d).val.1 = owner t s (occ t s d) := by
  rcases d with ⟨x,k⟩; cases x <;> cases k <;> first | rfl | exact (next_owner _ _).symm

theorem occ_eq_iff (d g : D) : occ t s d = occ t s g ↔
    vertex T S d = vertex T S g ∧ (edge T S f d).val.1 = (edge T S f g).val.1 := by
  constructor
  · intro h; exact ⟨Subtype.ext (by rw [readSite,readSite,h]),by rw [readOwner,readOwner,h]⟩
  · rintro ⟨hs,ho⟩
    have h := congrArg Subtype.val hs
    rw [readSite,readSite] at h
    rw [readOwner,readOwner] at ho
    generalize hd : occ t s d = x at h ho ⊢
    generalize hg : occ t s g = y at h ho ⊢
    have tag := congrArg Prod.fst h
    rcases x with a|a <;> rcases y with b|b
    · exact congrArg Sum.inl (start_unique t ho (congrArg Prod.snd h))
    · exact Bool.noConfusion tag
    · exact Bool.noConfusion tag
    · exact congrArg Sum.inr (start_unique s ho (congrArg Prod.snd h))

private theorem opposite_at (e : G) (ne : M e ≠ e) : opposite P Qe placement e (M e) := by
  classical
  by_cases h : ∃ z, opposite P Qe placement e z
  · unfold LeafActualPairing.I overlap
    rw [dif_pos h]
    exact h.choose_spec
  · exact False.elim (ne (by unfold LeafActualPairing.I overlap; rw [dif_neg h]))

/-- Both arms of the corner a jump to the corner b. Their reversed
chords determine the two neighbours of b even on a reflected piece. -/
theorem reversed (a b : G) (ne : a ≠ b)
    (both : ∀ d : D, occ t s d = a → occ t s (I d) = b) :
    Qe a = P ((next t s).symm b) ∧ P ((next t s).symm a) = Qe b := by
  classical
  let prev := (next t s).symm a
  have atPrev : occ t s (prev,true) = a := (next t s).apply_symm_apply a
  have out := both (a,false) rfl
  have inc := both (prev,true) atPrev
  have nonfix (d : D) (h : occ t s d = a) : M d.1 ≠ d.1 := by
    intro eq
    have fix := (exactLift_fixed M d).mpr eq
    have bb := both d h
    rw [show I d = d from fix,h] at bb
    exact ne bb
  have na := nonfix (a,false) rfl
  have np := nonfix (prev,true) atPrev
  change M a ≠ a at na
  change M prev ≠ prev at np
  have h₁ : next t s (M a) = b := by simpa [Is,lift,occ,exactReverse,na] using out
  have h₂ : M prev = b := by simpa [Is,lift,occ,exactReverse,np] using inc
  have e₁ := opposite_at t s a na
  have e₂ := opposite_at t s prev np
  rw [← h₁,Equiv.symm_apply_apply]
  exact ⟨e₁.2.2,(e₂.2.1.trans (congrArg Qe h₂)).trans (congrArg Qe h₁.symm)⟩

theorem only_two
    (tc : ∀ i, IsClosed (QT i)) (tr : ∀ i, closure (interior (QT i)) = QT i)
    (td : Pairwise (fun i j => Disjoint (interior (QT i)) (interior (QT j))))
    (sc : ∀ i, IsClosed (QS i)) (sr : ∀ i, closure (interior (QS i)) = QS i)
    (sd : Pairwise (fun i j => Disjoint (interior (QS i)) (interior (QS j))))
    (a b c : G) (ne : a ≠ b)
    (hb : (placement a,P a) = (placement b,P b))
    (hz : (placement c,P c) = (placement a,P a))
    (both : ∀ d : D, occ t s d = a → occ t s (I d) = b) : c = a ∨ c = b := by
  obtain ⟨ho,hi⟩ := reversed t s a b ne both
  have ab := congrArg Prod.fst hb
  have ca := congrArg Prod.fst hz
  cases a <;> cases b <;> cases c <;> simp only [placement,Prod.fst] at ab ca
  all_goals try contradiction
  · exact (two_in_placement t tc tr td _ _ _ (fun h => ne (congrArg Sum.inl h))
      (congrArg Prod.snd hb) (congrArg Prod.snd hz) ho hi).imp (congrArg Sum.inl) (congrArg Sum.inl)
  · exact (two_in_placement s sc sr sd _ _ _ (fun h => ne (congrArg Sum.inr h))
      (congrArg Prod.snd hb) (congrArg Prod.snd hz) ho hi).imp (congrArg Sum.inr) (congrArg Sum.inr)

end
end PolygonDissection.LeafRibbonArms
#print axioms PolygonDissection.LeafRibbonArms.only_two
