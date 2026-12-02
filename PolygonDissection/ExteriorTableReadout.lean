import PolygonDissection.ExteriorLiteralRows

namespace PolygonDissection.ExteriorPortWords.Search
open Set ProblemStatement CommonEdgeOwners LeafRawPlacement LeafRawTargetProfile LeafLengthAdditivity
open LeafActualVD LeafGeometricPairing LeafActualPairing LeafSlotPairing LeafPairTransport
open LeafRealPieces LeafRawDemand LeafRigidOrientation ExteriorBlockPhase ExteriorChordWinding
open scoped Classical
open private phase_sum from PolygonDissection.ExteriorChordWinding
noncomputable section
set_option maxHeartbeats 750000

structure TableRows (m : Model) (p : Locations) : Prop where
  bounds : ∀ e∈m.leaves, e.row<7+m.groups ∧ e.group < m.groups
  totals : ∀ r<7+m.groups, (m.leaves.map (edgeTerm p r)).sum=demand unitAreaSide r
  disk : ∀ a∈m.leaves, ∀ b∈m.leaves, a.group=b.group → (p a.start).1=(p b.start).1
  rat : ∀ a∈m.leaves, ∀ b∈m.leaves, a.group=b.group → RationalApart (edgeAngle p a) (edgeAngle p b)
  tri : ∀ a∈m.leaves, ∀ b∈m.leaves, a.group=0 → b.group=0 → a.row=b.row → edgeAngle p a=edgeAngle p b

private theorem apart_of_phases {a b : Real.Angle} (h : ∃ q : ℚ, a=phase q) (g : ∃ q : ℚ, b=phase q) :
    RationalApart a b := by
  obtain ⟨q,rfl⟩ := h; obtain ⟨r,rfl⟩ := g
  refine ⟨q-r,?_⟩
  push_cast; rw [← phase_sum]; congr 1; ring

theorem base_rows {m : Model} {p : Locations} {t s} (table : m.leaves=t++s) (g : m.groups=2)
    (ht : OuterFacts false p t) (hs : OuterFacts true p s) : TableRows m p := by
  have datum (e) (h : e∈m.leaves) : (e.group=0 ∧ (p e.start).1=false) ∨ (e.group=1 ∧ (p e.start).1=true) := by
    rw [table,List.mem_append] at h
    exact h.elim (fun l => Or.inl ⟨(ht.facts e l).1,(ht.facts e l).2.1⟩)
      (fun r => Or.inr ⟨(hs.facts e r).1,(hs.facts e r).2.1⟩)
  have phaseAt (e) (h : e∈m.leaves) : ∃ q : ℚ, edgeAngle p e=phase q := by
    rw [table,List.mem_append] at h
    exact h.elim (fun l => (ht.facts e l).2.2.2) (fun r => (hs.facts e r).2.2.2)
  constructor
  · intro e h; rw [g,table,List.mem_append] at *
    rcases h with l|r
    · obtain ⟨h,_,b,_⟩ := ht.facts _ l
      exact ⟨by omega,by simpa [h]⟩
    · obtain ⟨h,_,b,_⟩ := hs.facts _ r
      exact ⟨by omega,by simpa [h]⟩
  · intro r _
    rw [table,List.map_append,List.sum_append,ht.rows,hs.rows]
    by_cases lo : r<3
    · simp [diskDemand,demand,lo,show ¬3≤r by omega]
    · by_cases hi : r<7 <;> simp [diskDemand,demand,lo,hi,show 3≤r by omega]
  · intro a ha b hb eq
    rcases datum _ ha with h|h <;> rcases datum _ hb with k|k <;> simp_all
  · exact fun a ha b hb _ => apart_of_phases (phaseAt a ha) (phaseAt b hb)
  · intro a ha b hb ga gb row
    have left (e) (h : e∈m.leaves) (zero : e.group=0) : e∈t := by
      rw [table,List.mem_append] at h
      exact h.resolve_right fun inS => by have one : e.group=1 := (hs.facts _ inS).1; omega
    exact ht.same rfl _ (left _ ha ga) _ (left _ hb gb) row

namespace EndpointDiagram
variable {P : Fin 3 → Set Plane} (f : Fin 3 → RigidMotion)
variable (t : Raw (withExterior (triangle unitAreaSide) P))
variable (s : Raw (withExterior (square 1) (fun i => (f i).toEquiv '' P i)))
local notation "T" => piecesOnly t.edges
local notation "S" => piecesOnly s.edges
local notation "u" => LeafActualVD.src T S f (fun _ => rfl)
local notation "v" => LeafActualVD.dst T S f (fun _ => rfl)
variable {m : Model} (D : EndpointDiagram f t s m)

theorem read_table (hp : ∀ i, SimplePolygon (P i)) (ct : (⋃ i,P i)=triangle unitAreaSide)
    (cs : (⋃ i,(f i).toEquiv '' P i)=square 1)
    (dt : Pairwise (fun i j => Disjoint (interior (P i)) (interior (P j))))
    (ds : Pairwise (fun i j => Disjoint (interior ((f i).toEquiv '' P i)) (interior ((f j).toEquiv '' P j))))
    (flats profile layout : Nat) (budget : flats≤2) (idx : lookup flats profile layout=some m)
    (hw : WeightedVertexNames.Covers (fun i : Fin m.vertices.size => D.point i)
      (fun i => m.vertices[i.val]!.weight)
      (fun z => (actualBudget t s z,(LeafTreeSupport.degree u v z:ℤ)-2)))
    (data : TableRows m (fun i => (D.point i).val))
    (mirror : Bool) (order : (∀ i, decide (orientation (f i)≠1)=mirror) ∨ Mixed f mirror)
    (reject : ¬ Candidate m .anchor) : Nonempty {r : Readout f t s // r.m=m} := by
  let loc (i : Nat) := (D.point i).val
  let e (i : Fin m.leaves.length) := m.leaves[i.val]!
  have mem (i : Fin m.leaves.length) : e i ∈ m.leaves := by simp [e,getElem!_pos m.leaves i.val i.isLt]
  have starts (i : Fin m.leaves.length) : loc (e i).start=(placement (D.leaf i).val,p T S (D.leaf i).val) :=
    congrArg Subtype.val (D.reads i false)
  have ends (i : Fin m.leaves.length) : loc (e i).finish=(placement (D.leaf i).val,q T S (D.leaf i).val) :=
    congrArg Subtype.val (D.reads i true)
  have angle (i : Fin m.leaves.length) : edgeAngle loc (e i)=D.direction f t s i := by
    unfold edgeAngle; rw [starts,ends]; rfl
  have len (i : Fin m.leaves.length) : edgeLength loc (e i)=D.lengthAt f t s i := by
    unfold edgeLength lengthAt; rw [starts,ends,dif_pos i.isLt]; rfl
  apply D.readout_of_rows f t s hp ct cs dt ds flats profile layout budget idx hw
    (fun i => (data.bounds _ (mem i)).1) (fun i => (data.bounds _ (mem i)).2) _ _ _ _ mirror order reject
  · intro r hr
    rw [← data.totals r hr]
    obtain tab : (List.range m.leaves.length).map (fun i => m.leaves[i]!)=m.leaves := by
      apply List.ext_getElem
      · simp
      · intro i h₁ h₂; simp [h₂,getElem!_pos]
    conv_rhs => rw [← tab,List.map_map]
    congr 1
    apply List.map_congr_left
    intro i hi
    have bound := List.mem_range.mp hi
    exact congrArg (fun z : ℝ => (inc r m.leaves[i]!:ℝ)*z) (len ⟨i,bound⟩).symm
  · intro i j h
    exact (congrArg Prod.fst (starts i)).symm.trans ((data.disk _ (mem i) _ (mem j) h).trans (congrArg Prod.fst (starts j)))
  · intro i j h; rw [← angle,← angle]; exact data.rat _ (mem i) _ (mem j) h
  · intro i j hi hj h; rw [← angle,← angle]; exact data.tri _ (mem i) _ (mem j) hi hj h
end EndpointDiagram
end
end PolygonDissection.ExteriorPortWords.Search
#print axioms PolygonDissection.ExteriorPortWords.Search.EndpointDiagram.read_table
