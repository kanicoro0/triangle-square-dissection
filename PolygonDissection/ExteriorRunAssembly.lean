import PolygonDissection.ExteriorTableReadout
import PolygonDissection.ExteriorBoundaryDiagram
import PolygonDissection.ExteriorRunEndpoints
import PolygonDissection.ExteriorSiteCapacity

namespace PolygonDissection.ExteriorPortWords.Search
open Set ProblemStatement CommonEdgeOwners LeafRawPlacement LeafRawTargetProfile LeafLengthAdditivity
open LeafActualVD LeafRealPieces LeafRawDemand LeafActualPairing LeafGeometricPairing LeafPairTransport
open ExteriorChordWinding
open scoped Classical
noncomputable section
set_option maxHeartbeats 600000

/-- A new group contributes a zero signed sum, is on one disk, and lies
on a single unoriented real line. The actual line phase may be irrational. -/
structure InnerFacts (g : Nat) (p : Locations) (es : List ExteriorPortWords.Leaf) : Prop where
  tags : ∀ e∈es, e.group=g ∧ e.row=g+5
  balanced : ∀ r, (es.map (edgeTerm p r)).sum=0
  disk : ∀ a∈es, ∀ b∈es, (p a.start).1=(p b.start).1
  parallel : ∀ a∈es, ∀ b∈es, RationalApart (edgeAngle p a) (edgeAngle p b)

theorem TableRows.append_run {m n : Model} {p : Locations} (old : TableRows m p)
    {es : List ExteriorPortWords.Leaf} (run : InnerFacts m.groups p es) (atLeast : 2 ≤ m.groups)
    (newTable : n.leaves=m.leaves++es) (groups : n.groups=m.groups+1) : TableRows n p := by
  have different {a b} (aOld : a∈m.leaves) (bNew : b∈es) : a.group≠b.group := by
    rw [(run.tags _ bNew).1]; exact (old.bounds _ aOld).2.ne
  constructor
  · intro e h
    rw [newTable,List.mem_append] at h
    rw [groups]
    rcases h with h|h
    · obtain ⟨x,y⟩ := old.bounds _ h; constructor <;> omega
    · obtain ⟨x,y⟩ := run.tags _ h; constructor <;> omega
  · intro r _
    rw [newTable,List.map_append,List.sum_append,run.balanced,add_zero]
    by_cases small : r<7+m.groups
    · exact old.totals _ small
    have zero (e) (h : e∈m.leaves) : edgeTerm p r e=0 := by
      have b := (old.bounds _ h).1
      simp [edgeTerm,inc,show r≠e.row by omega]
    rw [show m.leaves.map (edgeTerm p r)=m.leaves.map (fun _ => (0:ℝ)) from List.map_congr_left zero]
    simp [demand,show ¬r<3 by omega,show ¬r<7 by omega]
  · intro a ha b hb same; rw [newTable,List.mem_append] at ha hb
    rcases ha with o|i <;> rcases hb with o'|i'
    · exact old.disk _ o _ o' same
    · exact (different o i' same).elim
    · exact (different o' i same.symm).elim
    · exact run.disk _ i _ i'
  · intro a ha b hb same; rw [newTable,List.mem_append] at ha hb
    rcases ha with o|i <;> rcases hb with o'|i'
    · exact old.rat _ o _ o' same
    · exact (different o i' same).elim
    · exact (different o' i same.symm).elim
    · exact run.parallel _ i _ i'
  · intro a ha b hb ga gb same
    have prior (e) (h : e∈n.leaves) (g : e.group=0) : e∈m.leaves := by
      rw [newTable,List.mem_append] at h
      exact h.resolve_right fun k => by have h' := (run.tags _ k).1; omega
    exact old.tri a (prior a ha ga) b (prior b hb gb) ga gb same

variable {P : Fin 3 → Set Plane} (f : Fin 3 → RigidMotion)
variable (t : Raw (withExterior (triangle unitAreaSide) P))
variable (s : Raw (withExterior (square 1) (fun i => (f i).toEquiv '' P i)))
local notation "T" => piecesOnly t.edges
local notation "S" => piecesOnly s.edges
local notation "V" => LeafActualVD.V T S
local notation "L" => LeafPairTransport.Leaf (I T S)
local notation "u" => LeafActualVD.src T S f (fun _ => rfl)
local notation "v" => LeafActualVD.dst T S f (fun _ => rfl)
def realSite (z : V) : Site := ⟨z.val.1,LeafTreeSupport.degree u v z,actualBudget t s z⟩

structure Assembly (m : Model) (X : Type) (real : X → L) where
  placed : PlacedSites (realSite f t s) m.vertices
  inventory : ∀ p : Nat → V, (∀ i : Fin m.vertices.size, p i=placed.name i) →
    Nonempty (LeafList f t s p m.vertices.size m.leaves X real)
  rows : ∀ p : Nat → V, (∀ i : Fin m.vertices.size, p i=placed.name i) →
    TableRows m (fun k => (p k).val)

theorem Assembly.extend {m n X real} (A : Assembly f t s m X real)
    (placed : PlacedSites (realSite f t s) n.vertices)
    (kept : ∀ i : Fin m.vertices.size, ∃ j, j.val=i.val ∧ placed.name j=A.placed.name i)
    (es : List ExteriorPortWords.Leaf) (eq : n.leaves=m.leaves++es) (groups : n.groups=m.groups+1) (lo : 2 ≤ m.groups)
    {Y : Type} (arm : Y → L)
    (new : ∀ p : Nat → V, (∀ i : Fin n.vertices.size, p i=placed.name i) →
      Nonempty (LeafList f t s p n.vertices.size es Y arm) ∧ InnerFacts m.groups (fun k => (p k).val) es) :
    ∃ B : Assembly f t s n (Sum X Y) (Sum.elim real arm), B.placed=placed := by
  have le : m.vertices.size ≤ n.vertices.size := by
    by_contra! h
    obtain ⟨j,hj,_⟩ := kept ⟨n.vertices.size,h⟩
    have := j.isLt
    change j.val=n.vertices.size at hj
    omega
  have prior (p : Nat → V) (read : ∀ i : Fin n.vertices.size, p i=placed.name i) (i : Fin m.vertices.size) :
      p i=A.placed.name i := by
    obtain ⟨j,hj,h⟩ := kept i; rw [←hj,read,h]
  refine ⟨⟨placed,?_,?_⟩,rfl⟩
  · intro p read
    obtain ⟨left⟩ := A.inventory p (prior p read)
    obtain ⟨right⟩ := (new p read).1
    let wide : LeafList f t s p n.vertices.size m.leaves X real :=
      ⟨left.names,fun i b => (left.bound i b).trans_le le,left.read⟩
    exact ⟨eq.symm ▸ LeafList.concatenate f t s wide right⟩
  · intro p read
    exact (A.rows p (prior p read)).append_run (new p read).2 lo eq groups
end
end PolygonDissection.ExteriorPortWords.Search
#print axioms PolygonDissection.ExteriorPortWords.Search.Assembly.extend

