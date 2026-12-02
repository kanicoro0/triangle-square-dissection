import PolygonDissection.ActualTraceBound
import PolygonDissection.ExteriorRows

namespace PolygonDissection.ExteriorPortWords.Search
open Set ProblemStatement CommonEdgeOwners LeafRawPlacement LeafRealPieces
open LeafActualVD LeafActualComponent LeafVDComponent LeafPairTransport
open LeafActualPairing LeafGeometricPairing LeafTrueEdges LeafSlotPairing
open LeafRawTargetProfile ActualTraceBound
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

theorem siteLaw_of_actual_slots
    (hp : ∀ i, SimplePolygon (P i)) (ct : (⋃ i,P i)=triangle unitAreaSide)
    (cs : (⋃ i,(f i).toEquiv '' P i)=square 1)
    (dt : Pairwise (fun i j => Disjoint (interior (P i)) (interior (P j))))
    (ds : Pairwise (fun i j => Disjoint (interior ((f i).toEquiv '' P i))
      (interior ((f j).toEquiv '' P j))))
    (m : Model) (bs : List Block) (ps : List Pick) (name : LeafPairTransport.Leaf I → Nat)
    (site : ∀ a b, vertex T S a.val=vertex T S b.val → name a=name b)
    (mate : LeafPairTransport.Leaf I → LeafPairTransport.Leaf I) (free : ∀ a, mate a≠a)
    (path : ∀ a, Reach C I a.val (mate a).val)
    (paired : ∀ a, Link m ps (name a) (name (mate a)) ∨ Link m ps (name (mate a)) (name a))
    (block : ∀ b ∈ bs, ∃ r, rankAt T S f (fun _ => rfl) r+1 ≤ b.limit ∧
      ∀ j ∈ touched m b, ∃ a : LeafPairTransport.Leaf I, name a=j ∧ Connected u v r (vertex T S a.val)) :
    SiteLaw m bs ps := by
  classical
  have unique := unique_slot_partner f t s (actual_slot_involutive f t s hp ct cs dt ds)
  let read : Tag f t s → Quot (Link m ps) := Quot.lift (fun a => Quot.mk _ (name a)) (by
    intro a b h
    rcases h with h|h
    · exact congrArg (Quot.mk _) (site a b h)
    · by_cases same : b=a
      · rw [same]
      have eq := (partner_eq C I unique a b same h).symm.trans
        (partner_eq C I unique a (mate a) (free a) (path a))
      rw [eq]
      exact (paired a).elim Quot.sound (fun h => (Quot.sound h).symm))
  apply siteLaw_of_card
  intro b hb
  obtain ⟨r,limit,rep⟩ := block b hb
  have witness (c : TraceClass m ps b) : ∃ x : Classes f t s r, read x.val=c.val := by
    obtain ⟨j,hj,ej⟩ := c.property
    obtain ⟨a,na,connected⟩ := rep j hj
    exact ⟨⟨tag f t s a,a,connected,rfl⟩, (congrArg (Quot.mk _) na).trans ej⟩
  let g (c : TraceClass m ps b) := (witness c).choose
  have inj : Function.Injective g := by
    intro c d eq
    exact Subtype.ext ((witness c).choose_spec.symm.trans
      ((congrArg (fun z : Classes f t s r => read z.val) eq).trans (witness d).choose_spec))
  letI : Finite (Tag f t s) := Finite.of_surjective (tag f t s) (by intro c; exact Quot.exists_rep c)
  letI : Finite (Classes f t s r) := by unfold Classes; infer_instance
  exact (Nat.card_le_card_of_injective g inj).trans ((actual f t s hp ct cs dt ds r).trans limit)

end
end PolygonDissection.ExteriorPortWords.Search
#print axioms PolygonDissection.ExteriorPortWords.Search.siteLaw_of_actual_slots
