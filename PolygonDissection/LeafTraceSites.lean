import PolygonDissection.LeafRibbonArms
import PolygonDissection.LeafRibbonReadout
import PolygonDissection.RibbonSiteCount

/-! Every site/partner coloring on the actual unmatched leaves has
at most rank+1 colors in a VD component. No leaf turn is an input. -/
namespace PolygonDissection.LeafTraceSites
open Set ProblemStatement LeafRawPlacement LeafRealPieces LeafActualVD
open LeafActualComponent LeafVDComponent LeafPairTransport
open LeafRibbonColors LeafRibbonReadout LeafRibbonArms
noncomputable section

variable {QT QS : Option (Fin 3) → Set Plane} (t : Raw QT) (s : Raw QS)
variable (f : Fin 3 → RigidMotion)
variable (hf : ∀ i, (f i).toEquiv '' QT (some i) = QS (some i))
local notation "T" => piecesOnly t.edges
local notation "S" => piecesOnly s.edges
local notation "C" => Cs T S f hf
local notation "I" => Is T S
local notation "D" => Slot (RealEdges t.edges Option.some) (RealEdges s.edges Option.some)
local notation "u" => LeafActualVD.src T S f hf
local notation "v" => LeafActualVD.dst T S f hf
variable (r : LeafActualVD.V (piecesOnly t.edges) (piecesOnly s.edges))
local notation "E" => CE u v r
local notation "F" => RibbonThreeOwners.Flag E
local notation "site" => LeafActualRibbon.site T S f hf r
local notation "real" => realSlot t s f hf r
local notation "localize" => localFlag t s f hf r

theorem read_edge (x : F) : edge T S f (real x) = x.1.1.val :=
  congrArg (fun z => z.1.1) (decode t s f hf r x)

theorem end_iff (x y : F) : occ t s (real x) = occ t s (real y) ↔ x.1 = y.1 := by
  rw [occ_eq_iff t s f,at_site,at_site,read_edge,read_edge]
  constructor
  · rintro ⟨hp,ho⟩
    exact LeafActualRibbon.owner_distinguishes T S f hf r (Subtype.ext hp) ho
  · intro h; rw [h]; exact ⟨rfl,rfl⟩

def overlap (x : F) : F :=
  localize (I (real x)) (by rw [I_vertex,at_site]; exact (site x.1).property)

theorem transport (x : F) : real (overlap t s f hf r x) = I (real x) := local_decode t s f hf r _ _

theorem at_overlap (x : F) : site (overlap t s f hf r x).1 = site x.1 := by
  apply Subtype.ext
  rw [← at_site,← at_site,transport,I_vertex]

theorem distinct_end (x : F) (moving : overlap t s f hf r x ≠ x) : (overlap t s f hf r x).1 ≠ x.1 := by
  intro h
  have hn : I (real x) ≠ real x := fun fixed =>
    moving (real_injective t s f hf r ((transport t s f hf r x).trans fixed))
  apply I_edge_ne T S f _ hn
  rw [← transport,read_edge,read_edge,h]

theorem double
    (tc : ∀ i, IsClosed (QT i)) (tr : ∀ i, closure (interior (QT i)) = QT i)
    (td : Pairwise (fun i j => Disjoint (interior (QT i)) (interior (QT j))))
    (sc : ∀ i, IsClosed (QS i)) (sr : ∀ i, closure (interior (QS i)) = QS i)
    (sd : Pairwise (fun i j => Disjoint (interior (QS i)) (interior (QS j))))
    (a b : E × Bool) (ne : a ≠ b)
    (both : ∀ k, (overlap t s f hf r (a,k)).1 = b) (d : E × Bool) (hd : site d = site a) :
    d = a ∨ d = b := by
  let o (z : E × Bool) := occ t s (real (z,false))
  have inj : Function.Injective o := fun _ _ h => (end_iff t s f hf r _ _).mp h
  have read (z : E × Bool) : (LeafGeometricPairing.placement (o z),LeafActualPairing.p T S (o z)) =
      (site z).val.val := (readSite t s (real (z,false))).symm.trans
        (congrArg Subtype.val (at_site t s f hf r _))
  have hb : site a = site b := ((at_overlap t s f hf r (a,false)).symm.trans
    (congrArg site (both false)))
  apply (LeafRibbonArms.only_two t s tc tr td sc sr sd (o a) (o b) (o d)
    (fun eq => ne (inj eq)) ((read a).trans ((congrArg (fun z : CV u v r => z.val.val) hb).trans (read b).symm))
    ((read d).trans ((congrArg (fun z : CV u v r => z.val.val) hd).trans (read a).symm)) ?_).imp (fun h => inj h) (fun h => inj h)
  intro p hp
  have atSite := ((occ_eq_iff t s f _ _).mp hp).1
  have hm : Connected u v r (vertex T S p) := by rw [atSite,at_site]; exact (site a).property
  let x := localize p hm
  have wx : real x = p := local_decode t s f hf r _ _
  have en : x.1 = a := (end_iff t s f hf r x (a,false)).mp (wx ▸ hp)
  have w' : x = (a,x.2) := Prod.ext en rfl
  rw [← wx,← transport]
  apply (end_iff t s f hf r _ (b,false)).mpr
  exact (congrArg (fun y => (overlap t s f hf r y).1) w').trans (both _)

theorem bound {B : Type*} [Fintype B] [DecidableEq B] (b : B)
    (tc : ∀ i, IsClosed (QT i)) (tr : ∀ i, closure (interior (QT i)) = QT i)
    (td : Pairwise (fun i j => Disjoint (interior (QT i)) (interior (QT j))))
    (sc : ∀ i, IsClosed (QS i)) (sr : ∀ i, closure (interior (QS i)) = QS i)
    (sd : Pairwise (fun i j => Disjoint (interior (QS i)) (interior (QS j))))
    (hi : Function.Involutive I) (two : UniqueOther C I)
    (col : Leaf I → B) (mate : ∀ p, col (partner C I two p) = col p)
    (fixed : ∀ p q : Leaf I, vertex T S p.val = vertex T S q.val → col p = col q)
    (seen : ∀ c : B, ∃ p : Leaf I, Connected u v r (vertex T S p.val) ∧ col p = c) :
    Fintype.card B ≤ rankAt T S f hf r + 1 := by
  classical
  letI : Fintype E := Fintype.ofFinite _
  letI : Fintype (CV u v r) := Fintype.ofFinite _
  letI : DecidableEq E := Classical.decEq _
  letI : DecidableEq (CV u v r) := Classical.decEq _
  let j := overlap t s f hf r
  have inv : Function.Involutive j := by
    intro x
    apply real_injective t s f hf r
    rw [show j = overlap t s f hf r from rfl,transport,transport,hi]
  let paintSlot := paint C I col b
  let colors (e : E) (k : Bool) := paintSlot (real ((e,false),k))
  have dye (x : F) : paintSlot (real x) = colors x.1.1 x.2 := by
    rcases x with ⟨⟨e,k⟩,h⟩
    cases k with
    | false => rfl
    | true => exact (invariant C I (Cs_involutive T S f hf) hi two col b mate
        (.single (Or.inl (rfl : C _ = C _)))).symm
  have follow (x : F) : colors (j x).1.1 (j x).2 = colors x.1.1 x.2 :=
    ((dye _).symm.trans (congrArg paintSlot (transport t s f hf r x))).trans
      ((invariant C I (Cs_involutive T S f hf) hi two col b mate
        (.single (Or.inr (rfl : I _ = I _)))).symm.trans (dye x))
  have atLeaf (x : F) (hx : j x = x) : I (real x) = real x :=
    (transport t s f hf r x).symm.trans (congrArg real hx)
  have equals (x y : F) (hx : j x = x) (hy : j y = y) (eq : site x.1 = site y.1) :
      colors x.1.1 x.2 = colors y.1.1 y.2 := by
    let p : Leaf I := ⟨real x,atLeaf x hx⟩
    let q : Leaf I := ⟨real y,atLeaf y hy⟩
    have hp := at_leaf_of_reach C I (Cs_involutive T S f hf) hi two col b mate _ p .refl
    have hq := at_leaf_of_reach C I (Cs_involutive T S f hf) hi two col b mate _ q .refl
    have hv : vertex T S p.val = vertex T S q.val :=
      (at_site t s f hf r x).trans ((congrArg Subtype.val eq).trans (at_site t s f hf r y).symm)
    exact (((dye x).symm.trans hp).trans (fixed p q hv)).trans (hq.symm.trans (dye y))
  have used : Function.Surjective (fun d : E × Bool => colors d.1 d.2) := by
    intro c
    obtain ⟨p,mem,eq⟩ := seen c
    let x := localize p.val mem
    refine ⟨(x.1.1,x.2),(dye x).symm.trans ?_⟩
    change paintSlot (real (localFlag t s f hf r p.val mem)) = c
    rw [local_decode]
    exact (at_leaf_of_reach C I (Cs_involutive T S f hf) hi two col b mate _ p .refl).trans eq
  have bound := RibbonSiteCount.count site j (at_overlap t s f hf r) (distinct_end t s f hf r)
    (double t s f hf r tc tr td sc sr sd) (LeafActualRibbon.degree_le_three T S f hf r)
    colors follow equals inv (LeafActualRibbon.present T S f hf r) (base u v r) b (connected u v r) used
  change Fintype.card B + Fintype.card (CV u v r) ≤ Fintype.card E + 2 at bound
  change Fintype.card B ≤ Nat.card E + 1 - Nat.card (CV u v r) + 1
  rw [Nat.card_eq_fintype_card,Nat.card_eq_fintype_card]
  omega

end
end PolygonDissection.LeafTraceSites
#print axioms PolygonDissection.LeafTraceSites.bound
