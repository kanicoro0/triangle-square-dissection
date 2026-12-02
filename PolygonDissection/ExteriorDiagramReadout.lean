import PolygonDissection.ExteriorDiagramTrace
import PolygonDissection.ExteriorGroupCharts
import PolygonDissection.ExteriorOwnerOrder
import PolygonDissection.ExteriorPairedRows
import PolygonDissection.ExteriorFrameLeaf
import PolygonDissection.LeafRationalShoe

namespace PolygonDissection.ExteriorPortWords.Search.EndpointDiagram
open Set ProblemStatement CommonEdgeOwners LeafRawPlacement LeafRawTargetProfile
open LeafActualVD LeafGeometricPairing LeafActualPairing LeafSlotPairing LeafPairTransport
open LeafRealPieces LeafRawDemand LeafRigidOrientation ExteriorBlockPhase ExteriorChordWinding
open scoped Classical
noncomputable section
set_option maxHeartbeats 900000

variable {P : Fin 3 → Set Plane} (f : Fin 3 → RigidMotion)
variable (t : Raw (withExterior (triangle unitAreaSide) P))
variable (s : Raw (withExterior (square 1) (fun i => (f i).toEquiv '' P i)))
local notation "T" => piecesOnly t.edges
local notation "S" => piecesOnly s.edges
local notation "L" => LeafPairTransport.Leaf (I T S)
local notation "u" => LeafActualVD.src T S f (fun _ => rfl)
local notation "v" => LeafActualVD.dst T S f (fun _ => rfl)
variable {m : Model} (D : EndpointDiagram f t s m)
def lengthAt (i : Nat) : ℝ := if h : i < m.leaves.length then
  Real.sqrt (sqDist (p T S (D.leaf ⟨i,h⟩).val) (q T S (D.leaf ⟨i,h⟩).val)) else 0
def direction (i : Fin m.leaves.length) := chordArg (p T S (D.leaf i).val) (q T S (D.leaf i).val)

private theorem length_bounds : 3/2<unitAreaSide ∧ unitAreaSide<2 := by
  have h := LeafLengthMoment.unit_wedge
  have h3 := Real.sq_sqrt (by norm_num : (0:ℝ) ≤ 3)
  have z := unit_side_pos
  have pos := Real.sqrt_nonneg (3:ℝ)
  have lo : 1<Real.sqrt 3 := by nlinarith
  have hi : Real.sqrt 3<16/9 := by nlinarith
  have sq : unitAreaSide^2 * Real.sqrt 3=4 := by nlinarith only [h]
  constructor
  · by_contra! fail
    have a : unitAreaSide^2≤(3/2:ℝ)^2 := by nlinarith [sq_nonneg (unitAreaSide-3/2),mul_nonneg (sub_nonneg.mpr fail) (by linarith : 0≤3/2+unitAreaSide)]
    nlinarith [mul_le_mul_of_nonneg_right a pos]
  · by_contra! fail
    have a : 4≤unitAreaSide^2 := by nlinarith [mul_nonneg (sub_nonneg.mpr fail) (by linarith : 0≤unitAreaSide+2)]
    nlinarith [mul_le_mul_of_nonneg_right a pos]

/-- After the local inventory has been placed, no separate classes,
directions, winding numbers, invariant palettes or pass representatives
have to be supplied. The common-handed case uses only the anchor ban. -/
theorem readout_of_rows
    (hp : ∀ i, SimplePolygon (P i)) (ct : (⋃ i,P i)=triangle unitAreaSide)
    (cs : (⋃ i,(f i).toEquiv '' P i)=square 1)
    (dt : Pairwise (fun i j => Disjoint (interior (P i)) (interior (P j))))
    (ds : Pairwise (fun i j => Disjoint (interior ((f i).toEquiv '' P i)) (interior ((f j).toEquiv '' P j))))
    (flats profile layout : Nat) (budget : flats≤2) (idx : lookup flats profile layout=some m)
    (hw : WeightedVertexNames.Covers (fun i : Fin m.vertices.size => D.point i)
      (fun i => m.vertices[i.val]!.weight)
      (fun z => (actualBudget t s z,(LeafTreeSupport.degree u v z : ℤ)-2)))
    (rowBound : ∀ i : Fin m.leaves.length, m.leaves[i.val]!.row<7+m.groups)
    (groupBound : ∀ i : Fin m.leaves.length, m.leaves[i.val]!.group < m.groups)
    (rows : ∀ r<7+m.groups, ((List.range m.leaves.length).map
      (fun i => (inc r m.leaves[i]!:ℝ)*D.lengthAt f t s i)).sum=demand unitAreaSide r)
    (disk : ∀ i j : Fin m.leaves.length, m.leaves[i.val]!.group=m.leaves[j.val]!.group →
      placement (D.leaf i).val=placement (D.leaf j).val)
    (rat : ∀ i j : Fin m.leaves.length, m.leaves[i.val]!.group=m.leaves[j.val]!.group →
      RationalApart (D.direction f t s i) (D.direction f t s j))
    (tri : ∀ i j : Fin m.leaves.length, m.leaves[i.val]!.group=0 → m.leaves[j.val]!.group=0 →
      m.leaves[i.val]!.row=m.leaves[j.val]!.row → D.direction f t s i=D.direction f t s j)
    (mirror : Bool) (order : (∀ i, decide (orientation (f i)≠1)=mirror) ∨ Mixed f mirror)
    (reject : ¬Candidate m .anchor) : Nonempty {r : Readout f t s // r.m=m} := by
  obtain ⟨mate,rev,back,free,sym,distance,path,uniform,winding⟩ := geometric_pairs f t s hp ct cs dt ds
  obtain ⟨bs,ps,co,pa,sites,full,rec⟩ := D.cover_pair_sites f t s hp ct cs dt ds hw mate rev back free sym path
  obtain ⟨e,_⟩ := triangle_anchor t hp ct dt
  let filler := leftLeaf f t s e
  let leaf (i : Nat) := if h : i < m.leaves.length then D.leaf ⟨i,h⟩ else filler
  have get (i : Fin m.leaves.length) : leaf i=D.leaf i := dif_pos i.isLt
  have onto (x : L) : ∃ i, i < m.leaves.length ∧ leaf i=x :=
    ⟨D.leaf.symm x,(D.leaf.symm x).isLt,(get _).trans (D.leaf.apply_symm_apply _)⟩
  let group (i : Fin m.leaves.length) := m.leaves[i.val]!.group
  let paired (i : Fin m.leaves.length) := D.leaf.symm (mate (D.leaf i))
  have ends (i) : D.leaf (paired i)=mate (D.leaf i) := D.leaf.apply_symm_apply _
  have lengths := metric_of_leaf_rows m ps unitAreaSide (D.lengthAt f t s) full (by
    intro p h; obtain ⟨i,rfl⟩ := rec p h
    simpa [lengthAt,(paired i).isLt,i.isLt,paired] using congrArg Real.sqrt (distance (D.leaf i))) (by
    intro j hj
    let x := D.leaf ⟨j,hj⟩
    have ne : p T S x.val≠q T S x.val := by
      cases h : x.val with
      | inl a => exact ((T).edge a).1
      | inr a => exact ((S).edge a).1
    simp only [lengthAt,dif_pos hj,Real.sqrt_pos]
    by_contra! bad
    exact ne (ProblemNormalization.eq_of_sqDist_eq_zero (le_antisymm bad (by unfold sqDist; positivity))))
    length_bounds.1 length_bounds.2 (fun i hi => rowBound ⟨i,hi⟩) rows
  have info (p) (h : p∈ps) : leaf p.second=mate (leaf p.first) ∧ p.reverse=rev (leaf p.first) := by
    obtain ⟨i,rfl⟩ := rec p h
    exact ⟨(get (paired i)).trans ((ends i).trans (congrArg mate (get i).symm)),congrArg rev (get i).symm⟩
  have exterior (p) (h : p∈ps) (_ : m.leaves[p.first]!.group<2)
      (g : m.leaves[p.first]!.group=m.leaves[p.second]!.group) :
      placement (leaf p.first).val=placement (leaf p.second).val := by
    obtain ⟨i,rfl⟩ := rec p h; simpa only [get] using disk i (paired i) g
  rcases order with common|mixed
  · exact (false_of_common_anchor leaf (fun x : L => placement x.val) rev mate (uniform mirror common)
      reject co pa lengths sites info exterior).elim
  let c := charts f mirror
  let angle (i : Fin m.leaves.length) := placed T S c ((D.leaf i).val,false)
  have raw (i) : angle i=chartAngle c (placement (D.leaf i).val) (D.direction f t s i) := by
    unfold angle placed direction
    cases (D.leaf i).val <;> rfl
  obtain ⟨x,ofs,read,same⟩ := group_lifts group angle (by
    intro i j g; rw [raw,raw,disk i j g]
    exact (rat i j g).chart _ _)
  let off (j : Nat) : ℚ := if h : j < m.leaves.length then ofs ⟨j,h⟩ else 0
  have atOff (i : Fin m.leaves.length) : off i=ofs i := dif_pos i.isLt
  have table (j : Nat) (h : j < m.leaves.length) :
      placed T S c ((leaf j).val,false)=phase (x m.leaves[j]!.group+off j) :=
    by simpa only [leaf,off,dif_pos h] using read ⟨j,h⟩
  have paths : PathRead m ps x c.delta := by
    refine ⟨off,?_,?_⟩
    · intro p h hit
      obtain ⟨i,rfl⟩ := rec p h
      simp only [event,Bool.and_eq_true,decide_eq_true_eq] at hit
      obtain ⟨⟨⟨l,r⟩,row⟩,_⟩ := hit
      change off i=off (paired i)
      rw [atOff,atOff]
      have g := l.trans r.symm
      apply same _ _ g
      rw [raw,raw,disk _ _ g,tri _ _ l r row]
    · intro p h
      obtain ⟨i,rfl⟩ := rec p h
      have src := read i
      have dst := read (paired i)
      change placed T S c ((D.leaf (paired i)).val,false)=_ at dst
      rw [ends] at dst
      obtain ⟨neg,n,k,sign,w⟩ := winding mirror mixed _ _ _ src dst
      refine ⟨neg,n,k,fun _ g => sign ((disk i (paired i) g).trans (congrArg (fun a : L => placement a.val) (ends i))),?_⟩
      simpa only [atOff] using w
  obtain ⟨originT,originS,passesT,passesS⟩ := actual_frames_and_passes f t s hp ct cs dt ds m leaf onto
    (fun i hi => groupBound ⟨i,hi⟩) c x off table
  have bounds (p) (h : p∈ps) : m.leaves[p.first]!.group < m.groups ∧ m.leaves[p.second]!.group < m.groups := by
    obtain ⟨i,rfl⟩ := rec p h
    exact And.intro (groupBound i) (groupBound (paired i))
  exact ⟨⟨⟨flats,budget,profile,layout,m,idx,bs,ps,co,pa,lengths,sites,
    Nat.zero_lt_of_lt (groupBound (D.leaf.symm filler)),bounds,mirror,x,paths,originT,originS,passesT,passesS⟩,rfl⟩⟩
end
end PolygonDissection.ExteriorPortWords.Search.EndpointDiagram
#print axioms PolygonDissection.ExteriorPortWords.Search.EndpointDiagram.readout_of_rows
