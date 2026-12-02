import PolygonDissection.LeafRibbonCoordinates
import PolygonDissection.LeafRibbonColors

/-! Actual unmatched leaves -> the rank-plus-one bound. The only new
local geometric inputs describe the turns on unmatched slots: they stay
at the site, and a return to the same corner occurs only at a sole site.
There are no inputs about turns of matched edges, closed paths, vertex
orders, ranks, or extensions of the boundary labels. -/
namespace PolygonDissection.LeafRibbonReadout
open Set ProblemStatement LeafRawPlacement LeafRealPieces LeafActualVD
open LeafActualComponent LeafVDComponent LeafRibbonCoordinates LeafPairTransport
open LeafRibbonColors LeafGeometricPairing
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
local notation "Flags" => RibbonThreeOwners.Flag E
local notation "site" => LeafActualRibbon.site T S f hf r

def forget (x : Flags) : RibbonThreeOwners.Flag (Edge T S f) :=
  ((x.1.1.val,x.1.2),x.2)

def realSlot (x : Flags) : D := slots t s f hf (forget t s f hf r x)

theorem decode (x : Flags) :
    coord t s f hf (realSlot t s f hf r x) = forget t s f hf r x :=
  read_slots t s f hf _

theorem at_site (x : Flags) : vertex T S (realSlot t s f hf r x) = (site x.1).val := by
  have h := decode t s f hf r x
  have he := congrArg (fun z => z.1.1.val) h
  have hs := congrArg (fun z => z.1.2) h
  apply Subtype.ext
  rw [LeafActualRibbon.read]
  change LeafVertexProjection.slotVertex T S _ = _
  rw [slotVertex_label T S f]
  exact congrArg₂ (endVertex f) he hs

def localFlag (d : D) (inside : Connected u v r (vertex T S d)) : Flags := by
  have mem : Connected u v r (u (edge T S f d)) := by
    rcases C_ends T S f hf d with h|h
    · exact h.1 ▸ inside
    · exact (edge_connected_iff u v r _).mpr (h.1 ▸ inside)
  exact ((⟨edge T S f d,mem⟩,placement d.1),arm t s f hf d)

theorem local_decode (d : D) (h : Connected u v r (vertex T S d)) : realSlot t s f hf r (localFlag t s f hf r d h) = d :=
  write_slots t s f hf d

theorem real_injective : Function.Injective (realSlot t s f hf r) := by
  intro x y eq
  have he := congrArg (coord t s f hf) eq
  rw [decode,decode] at he
  exact Prod.ext (Prod.ext (Subtype.ext (congrArg (fun z => z.1.1) he))
    (congrArg (fun z => z.1.2) he)) (congrArg (fun z : RibbonThreeOwners.Flag (Edge T S f) => z.2) he)

theorem real_other (e : E) (j : Bool) :
    realSlot t s f hf r ((e,true),j) = C (realSlot t s f hf r ((e,false),j)) := rfl

theorem boundary_bound {B : Type*} [Fintype B] [DecidableEq B] (b : B)
(hi : Function.Involutive I) (two : UniqueOther C I)
(J : Leaf I → Leaf I) (hj : Function.Involutive J) (fj : ∀ p, J p ≠ p)
(same : ∀ p : Leaf I, vertex T S (J p).val = vertex T S p.val)
(sole : ∀ p : Leaf I, edge T S f (J p).val = edge T S f p.val →
    ∀ d : D, vertex T S d = vertex T S p.val → (edge T S f d).val.1 = (edge T S f p.val).val.1)
(col : Leaf I → B) (mate : ∀ p, col (partner C I two p) = col p)
(turn : ∀ p, col (J p) = col p)
(seen : ∀ c : B, ∃ p : Leaf I, Connected u v r (vertex T S p.val) ∧ col p = c) : Fintype.card B ≤ rankAt T S f hf r + 1 := by
  classical
  let N := complete I J
  have ns (d : D) : vertex T S (N d) = vertex T S d := by
    by_cases h : I d = d
    · exact (congrArg (vertex T S) (complete_leaf I J ⟨d,h⟩)).trans (same ⟨d,h⟩)
    · change vertex T S (complete I J d) = _
      rw [complete,dif_neg h,I_vertex]
  let real := realSlot t s f hf r
  have mem (x : Flags) : Connected u v r (vertex T S (N (real x))) := by
    rw [ns,at_site]; exact (site x.1).property
  let j (x : Flags) := localFlag t s f hf r (N (real x)) (mem x)
  have transport (x : Flags) : real (j x) = N (real x) := local_decode t s f hf r _ _
  have jsite (x : Flags) : site (j x).1 = site x.1 := by
    apply Subtype.ext
    rw [← at_site,← at_site]
    exact (congrArg (vertex T S) (transport x)).trans (ns _)
  let paintSlot := paint C I col b
  have sameBand (e : E) (a k : Bool) : paintSlot (real ((e,a),k)) = paintSlot (real ((e,false),k)) := by
    cases a with
    | false => rfl
    | true => exact (invariant C I (Cs_involutive T S f hf) hi two col b mate
        (.single (Or.inl (rfl : C _ = C _)))).symm
  let colors (e : E) (k : Bool) := paintSlot (real ((e,false),k))
  have dye (x : Flags) : paintSlot (real x) = colors x.1.1 x.2 := sameBand _ _ _
  refine LeafActualRibbon.boundary_bound T S f hf r b j ?_ ?_ ?_ ?_ colors ?_ ?_
  · intro x
    apply real_injective t s f hf r
    rw [show realSlot t s f hf r = real from rfl,transport,transport]
    exact complete_involutive I hi J hj _
  · intro x eq
    exact complete_free I J fj _ ((transport x).symm.trans (congrArg real eq))
  · exact jsite
  · intro x h g hg
    let d := real x
    have readEdge (y : Flags) : edge T S f (real y) = y.1.1.val :=
      congrArg (fun z => z.1.1) (decode t s f hf r y)
    have he : edge T S f (N d) = edge T S f d :=
      ((congrArg (edge T S f) (transport x)).symm.trans
        (readEdge (j x))).trans ((congrArg (fun z : E × Bool => z.1.val) h).trans (readEdge x).symm)
    have fixed : I d = d := by
      by_contra hn
      exact I_edge_ne T S f d hn (by simpa only [N,complete,dif_neg hn] using he)
    let p : Leaf I := ⟨d,fixed⟩
    have hp : edge T S f (J p).val = edge T S f p.val :=
      (congrArg (edge T S f) (complete_leaf I J p)).symm.trans he
    let y : Flags := (g,false)
    have loc : vertex T S (real y) = vertex T S d :=
      (at_site t s f hf r y).trans ((congrArg Subtype.val hg).trans (at_site t s f hf r x).symm)
    have owner := sole p hp (real y) loc
    rw [readEdge y, show p.val = real x from rfl,readEdge x] at owner
    exact LeafActualRibbon.owner_distinguishes T S f hf r hg owner
  · intro x
    exact ((dye _).symm.trans (congrArg paintSlot (transport x))).trans
      ((paint_complete C I (Cs_involutive T S f hf) hi two col b mate J turn _).trans (dye x))
  · intro c
    obtain ⟨p,hm,pc⟩ := seen c
    let x := localFlag t s f hf r p.val hm
    refine ⟨(x.1.1,x.2),(dye x).symm.trans ?_⟩
    change paintSlot (realSlot t s f hf r (localFlag t s f hf r p.val hm)) = c
    rw [local_decode]
    exact (at_leaf_of_reach C I (Cs_involutive T S f hf) hi two col b mate _ p .refl).trans pc

end
end PolygonDissection.LeafRibbonReadout
#print axioms PolygonDissection.LeafRibbonReadout.boundary_bound
