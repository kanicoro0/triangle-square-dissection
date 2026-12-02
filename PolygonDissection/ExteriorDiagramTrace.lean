import PolygonDissection.ExteriorNamedPairing
import Batteries.Tactic.OpenPrivate

namespace PolygonDissection.ExteriorPortWords.Search.EndpointDiagram
open Set ProblemStatement CommonEdgeOwners LeafRawPlacement LeafRawTargetProfile
open LeafActualVD LeafActualComponent LeafGeometricPairing LeafActualPairing LeafSlotPairing LeafPairTransport
open LeafRealPieces LeafCompactMatching LeafVDComponent LeafRawDemand
open scoped Classical
noncomputable section
open private eq_class from PolygonDissection.ExteriorWeightedCover
set_option maxHeartbeats 900000

variable {P : Fin 3 → Set Plane} (f : Fin 3 → RigidMotion)
variable (t : Raw (withExterior (triangle unitAreaSide) P))
variable (s : Raw (withExterior (square 1) (fun i => (f i).toEquiv '' P i)))
local notation "T" => piecesOnly t.edges
local notation "S" => piecesOnly s.edges
local notation "V" => LeafActualVD.V T S
local notation "L" => LeafPairTransport.Leaf (I T S)
local notation "LS" => LeafPairTransport.Leaf (Is T S)
local notation "u" => LeafActualVD.src T S f (fun _ => rfl)
local notation "v" => LeafActualVD.dst T S f (fun _ => rfl)
local notation "key" => LeafCompactMatching.key T S f (fun _ => rfl)
local notation "Cₛ" => Cs T S f (fun _ => rfl)
local notation "Iₛ" => Is T S

variable {m : Model} (D : EndpointDiagram f t s m)

def slot (i : Fin m.leaves.length) (b : Bool) : LS :=
  ⟨((D.leaf i).val,b),(exactLift_fixed _ _).mpr (D.leaf i).property⟩

theorem slot_site (i : Fin m.leaves.length) (b : Bool) :
    D.site f t s (D.slot f t s i b)=endpointIndex m i b := by
  change endpointIndex m (D.leaf.symm (D.leaf i)).val b=_
  rw [Equiv.symm_apply_apply]

private theorem touched_slot (block : Block) {j : Nat} (h : j∈touched m block) :
    ∃ a : LS, D.site f t s a=j := by
  obtain ⟨edge,he,mem⟩ := List.mem_flatMap.mp (List.mem_filter.mp h).1
  obtain ⟨i,rfl⟩ := List.mem_iff_get.mp he
  simp only [List.mem_cons,List.not_mem_nil,or_false] at mem
  rcases mem with rfl|rfl
  · exact ⟨D.slot f t s i false,(D.slot_site f t s i false).trans (by simp [endpointIndex,getElem!_pos m.leaves i.val i.isLt])⟩
  · exact ⟨D.slot f t s i true,(D.slot_site f t s i true).trans (by simp [endpointIndex,getElem!_pos m.leaves i.val i.isLt])⟩

private theorem pick_link (ps : List Pick) {p : Pick} (hp : p∈ps) (b : Bool) :
    Link m ps (endpointIndex m p.first b) (endpointIndex m p.second (b ^^ p.reverse)) := by
  refine ⟨p,hp,?_⟩
  cases b <;> cases h : p.reverse <;> simp [sitePairs,endpointIndex,h]

/-- Build the component partition, original ordered pairing and site-law
from the same physical involution. The class rank is measured in the
actual VD; it is never inferred from a numerical search outcome. -/
theorem cover_pair_sites
    (hp : ∀ i, SimplePolygon (P i)) (ct : (⋃ i,P i)=triangle unitAreaSide)
    (cs : (⋃ i,(f i).toEquiv '' P i)=square 1)
    (dt : Pairwise (fun i j => Disjoint (interior (P i)) (interior (P j))))
    (ds : Pairwise (fun i j => Disjoint (interior ((f i).toEquiv '' P i)) (interior ((f j).toEquiv '' P j))))
    (hw : WeightedVertexNames.Covers (fun i : Fin m.vertices.size => D.point i)
      (fun i => m.vertices[i.val]!.weight)
      (fun z => (actualBudget t s z,(LeafTreeSupport.degree u v z : ℤ)-2)))
    (mate : L → L) (rev : L → Bool) (back : Function.Involutive mate) (free : ∀ a, mate a≠a)
    (sym : ∀ a, rev (mate a)=rev a)
    (path : ∀ (a : L) b, Reach Cₛ Iₛ (a.val,b) ((mate a).val,b ^^ rev a)) :
    ∃ bs ps, Cover m m.vertices.size (fullMask m.vertices.size) [] bs ∧
      Pairing m bs (.cut 0) m.leaves.length (List.range m.leaves.length) [] ps ∧ SiteLaw m bs ps ∧
      (ps.flatMap Pick.ends).Perm (List.range m.leaves.length) ∧
      ∀ p∈ps, ∃ i : Fin m.leaves.length, p=⟨i,D.leaf.symm (mate (D.leaf i)),rev (D.leaf i)⟩ := by
  let a (i) := D.leaf.symm (mate (D.leaf i))
  let r (i) := rev (D.leaf i)
  have read (i) : D.leaf (a i)=mate (D.leaf i) := D.leaf.apply_symm_apply _
  have inv (i) : a (a i)=i := by apply D.leaf.injective; rw [read,read,back]
  have diff (i) : a i≠i := fun eq => free (D.leaf i) ((read i).symm.trans (congrArg D.leaf eq))
  have flip (i) : r (a i)=r i := by simp only [r,read,sym]
  have reach (i) (b) : Reach Cₛ Iₛ ((D.leaf i).val,b) ((D.leaf (a i)).val,b ^^ r i) := by
    rw [read]; exact path _ _
  have same := ActualTraceBound.actual_slot_involutive f t s hp ct cs dt ds
  have hq (i : Fin 3) : SimplePolygon ((f i).toEquiv '' P i) := by
    apply ProblemNormalization.simplePolygon_image (f i).toEquiv 1 one_ne_zero _ (hp i)
    intro x y; rw [one_mul]; exact (f i).preserves x y
  obtain ⟨tc,tr,_,_⟩ := withExterior_data _ _ (TargetSimpleTriangle.simple_triangle _ unit_side_pos) hp ct dt
  obtain ⟨sc,sr,_,_⟩ := withExterior_data _ _ TargetSimpleSquare.simple_unit_square hq cs ds
  have witness := LeafActualNonforest.of_placements f t s hp ct cs dt ds
    (t.angles_congruent s tc tr sc sr f (fun _ => rfl))
  have visible := LeafActualVisibleNonforest.of_witness f t s hp ct cs dt witness
  obtain ⟨budget,euler⟩ := named_component_rows f t s hp ct cs dt ds m D.point hw
  obtain ⟨bs,ps,co,pa,full,rec,mem⟩ := named_cover_pairing m (fun i => key (D.point i)) Prod.snd
    a r inv diff D.bound (fun i b => D.endpoint_keys f t s same (Ne.symm (diff i)) (reach i b))
    budget (fun j _ => euler j) (D.visible_name f t s visible)
  refine ⟨bs,ps,co,pa,?_,full,rec⟩
  let num (x : LS) := D.leaf.symm (slotEdge f t s x)
  let peer (x : LS) := D.slot f t s (a (num x)) (x.val.2 ^^ r (num x))
  have original (x : LS) : D.slot f t s (num x) x.val.2=x := by
    apply Subtype.ext; apply Prod.ext
    · exact congrArg Subtype.val (D.leaf.apply_symm_apply _)
    · rfl
  apply siteLaw_of_actual_slots f t s hp ct cs dt ds m bs ps (D.site f t s) (D.same_site f t s) peer
  · intro x eq
    have id := congrArg (fun y : LS => D.leaf.symm (slotEdge f t s y)) eq
    change D.leaf.symm (D.leaf (a (num x)))=num x at id
    exact diff _ ((D.leaf.symm_apply_apply _).symm.trans id)
  · intro x
    have h := reach (num x) x.val.2
    change Reach Cₛ Iₛ (D.slot f t s (num x) x.val.2).val (peer x).val at h
    rwa [original] at h
  · intro x
    let i := num x
    let b := x.val.2
    have xSite : D.site f t s x=endpointIndex m i b := rfl
    have ySite := D.slot_site f t s (a i) (b ^^ r i)
    change D.site f t s (peer x)=_ at ySite
    rw [xSite,ySite]
    obtain ⟨p,hp',occ⟩ := List.mem_flatMap.mp (full.mem_iff.mpr (List.mem_range.mpr i.isLt))
    obtain ⟨j,rfl⟩ := rec p hp'
    simp only [Pick.ends,List.mem_cons,List.not_mem_nil,or_false] at occ
    rcases occ with l|l
    · have ij : i=j := Fin.ext l
      subst j; exact Or.inl (pick_link ps hp' b)
    · have ij : i=a j := Fin.ext l
      rw [ij,inv,flip]
      right; simpa using pick_link ps hp' (b ^^ r j)
  · intro b hb
    obtain ⟨j,hj,rfl⟩ := (mem b).mp hb
    refine ⟨D.point j,le_rfl,?_⟩
    intro k hk
    obtain ⟨x,hx⟩ := D.touched_slot f t s _ hk
    refine ⟨x,hx,?_⟩
    have belongs := ((classBits_spec ..).mp (List.mem_filter.mp hk).2).2
    rw [← D.site_read f t s x,hx]
    exact (eq_class f t s _ _).mp belongs
end
end PolygonDissection.ExteriorPortWords.Search.EndpointDiagram
#print axioms PolygonDissection.ExteriorPortWords.Search.EndpointDiagram.cover_pair_sites
