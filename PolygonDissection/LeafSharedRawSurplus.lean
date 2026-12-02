import PolygonDissection.SharedFrameLayout
import PolygonDissection.LeafRawTriangleKernel
import PolygonDissection.LeafRawStopsProfile
import PolygonDissection.CellKernelPorts

/-! Count the roles used by the frame argument directly on actual raw
vertices. This does not select a candidate pair or order its half-edges. -/
namespace PolygonDissection.LeafSharedRawSurplus
open ProblemStatement CommonEdgeOwners LeafRawPlacement LeafRawTargetProfile
open CellKernelCount CellKernelMarking CellAngularFiber SharedFrameLayout
open scoped BigOperators
open Role
noncomputable section

def outerRole (corner : Bool) (k : ℕ) : Role := match corner,k with
  | true,0 => sole | true,1 => split | true,_ => triple
  | false,0 => empty | false,1 => port | false,_ => doublePort

variable {Q : Option (Fin 3) → Set Plane}
def innerType (w : Raw Q) (p : Plane) : Role := by
  classical
  exact if ∃ d : Fiber w.data p, sectorAngle w.data p d = Real.pi then flat
    else if ∃ d : Fiber w.data p, Real.pi < sectorAngle w.data p d then reflex else center

def role (w : Raw Q) (C : Finset Plane) (p : ↥w.vertices) : Role := by
  classical
  exact if onExterior w.data p.val then outerRole (decide (p.val ∈ C)) (ports w.data p.val)
    else if degree w.data p.val = 3 then innerType w p.val else ordinary

theorem portCap (w : Raw Q) (p : Plane) (ho : onExterior w.data p) : ports w.data p ≤ 2 := by
  classical
  letI : Fintype (Fiber w.data p) := Fintype.ofFinite _
  have inj : Function.Injective (fun d : Fiber w.data p => d.val.1) :=
    fun a b h => Subtype.ext (same_start_owner w.data _ _ (a.property.trans b.property.symm) h)
  have deg := Fintype.card_le_of_injective _ inj
  obtain ⟨d,hd,he⟩ := ho
  rw [exterior_ports w.data p d hd he,degree_eq_card,Nat.card_eq_fintype_card]
  simpa using Nat.sub_le_sub_right deg 2

private def extPorts : Role → ℕ | split | port => 1 | triple | doublePort => 2 | _ => 0
private def inner : Role → ℕ | center | flat | reflex => 1 | _ => 0
private def orig : Role → ℕ | sole | split | triple => 1 | _ => 0
private def branch : Role → ℕ | split | triple | port | doublePort => 1 | _ => 0

private theorem sums {X : Type*} [Fintype X] (r : X → Role) (w : Role → ℕ) :
    ∑ x, w (r x) =
      count r empty*w empty + count r ordinary*w ordinary + count r sole*w sole +
      count r split*w split + count r triple*w triple + count r port*w port +
      count r doublePort*w doublePort + count r center*w center + count r flat*w flat +
      count r reflex*w reflex := by
  exact_mod_cast weighted r (fun k => (w k : ℤ))

theorem counts (w : Raw Q) (C : Finset Plane)
    (hc : ∀ p ∈ C, p ∈ w.vertices ∧ onExterior w.data p) :
    let n := count (role w C)
    (n split + 2*n triple + n port + 2*n doublePort = bCount w.data w.vertices) ∧
    (n center+n flat+n reflex = qCount w.data w.vertices) ∧
    (n sole+n split+n triple = C.card) ∧
    (n split+n triple+n port+n doublePort = w.exteriorBranches.card) := by
  classical
  have test (p : ↥w.vertices) :
      extPorts (role w C p) = (if onExterior w.data p.val then ports w.data p.val else 0) ∧
      inner (role w C p) = (if ¬onExterior w.data p.val ∧ degree w.data p.val=3 then 1 else 0) ∧
      orig (role w C p) = (if p.val ∈ C then 1 else 0) ∧
      branch (role w C p) = (if p ∈ w.exteriorBranches then 1 else 0) := by
    by_cases ho : onExterior w.data p.val
    · have cap := portCap w p.val ho
      have alt : ports w.data p.val=0 ∨ ports w.data p.val=1 ∨ ports w.data p.val=2 := by omega
      rcases alt with h|h|h <;> by_cases hm : p.val ∈ C <;>
        simp [role,ho,hm,h,outerRole,extPorts,inner,orig,branch,w.mem_exteriorBranches]
    · have hn : p.val ∉ C := fun hp => ho (hc _ hp).2
      simp only [role,ho,hn,w.mem_exteriorBranches,not_false_eq_true,true_and,false_and,if_false]
      by_cases deg : degree w.data p.val = 3
      · simp only [deg,if_true]
        unfold innerType; split_ifs <;> decide
      · simp [deg,extPorts,inner,orig,branch]
  have one (g : Role → ℕ) (h : ↥w.vertices → ℕ) (eq : ∀ x, g (role w C x) = h x) :=
    (sums (role w C) g).symm.trans (Finset.sum_congr rfl (fun x _ => eq x))
  have a := one extPorts _ (fun p => (test p).1)
  have b := one inner _ (fun p => (test p).2.1)
  have c := one orig _ (fun p => (test p).2.2.1)
  have e := one branch _ (fun p => (test p).2.2.2)
  have cor : (∑ p : ↥w.vertices, if p.val ∈ C then 1 else 0) = C.card := by
    rw [Finset.sum_coe_sort_eq_attach, Finset.sum_attach w.vertices (fun p => if p∈C then 1 else 0)]
    rw [← Finset.sum_filter]
    have sub : w.vertices.filter (fun p => p∈C) = C := by ext p; simp; exact fun h => (hc p h).1
    simp [sub]
  have extB : (∑ p : ↥w.vertices, if p ∈ w.exteriorBranches then 1 else 0) = w.exteriorBranches.card := by
    rw [← Finset.sum_filter]
    have heq : Finset.univ.filter (fun p : ↥w.vertices => p ∈ w.exteriorBranches) = w.exteriorBranches := by ext; simp only [Finset.mem_filter,Finset.mem_univ,true_and]
    rw [heq]; simp
  change _ ∧ _ ∧ _ ∧ _
  simp only [extPorts,inner,orig,branch,Nat.mul_one,Nat.mul_zero,Nat.zero_add,Nat.add_zero] at a b c e
  exact ⟨by simpa [bCount,Nat.mul_comm] using a,by simpa [qCount] using b,c.trans cor,e.trans extB⟩

/-- Both surplus hypotheses come from the very same two placements. -/
theorem actual {P : Fin 3 → Set Plane} (f : Fin 3 → RigidMotion)
    (t : Raw (withExterior (triangle unitAreaSide) P))
    (s : Raw (withExterior (square 1) (fun i => (f i).toEquiv '' P i)))
    (hp : ∀ i, SimplePolygon (P i)) (ct : (⋃ i, P i) = triangle unitAreaSide)
    (cs : (⋃ i, (f i).toEquiv '' P i) = square 1)
    (dt : Pairwise (fun i j => Disjoint (interior (P i)) (interior (P j)))) :
    Surplus (role t triangleCorners) (role s squareCorners) := by
  classical
  letI (p : Plane) : Fintype (Fiber t.data p) := Fintype.ofFinite _
  obtain ⟨tp,ti,tc,te⟩ := counts t triangleCorners (triangle_corner_raw t)
  obtain ⟨sp,si,sc,_⟩ := counts s squareCorners (square_corner_raw s)
  have zeroRole (p : ↥t.vertices) : role t triangleCorners p ≠ split ∧ role t triangleCorners p ≠ triple := by
    by_cases hm : p.val ∈ triangleCorners
    · obtain ⟨_,d,hd,he⟩ := triangle_corner_raw t _ hm
      have deg := (triangle_corner_profile t hp ct dt f cs _ hm).1
      simp [role,show onExterior t.data p.val from ⟨d,hd,he⟩,hm,
        exterior_ports t.data _ d hd he,deg,outerRole]
    · by_cases ho : onExterior t.data p.val
      · simp only [role,ho,hm,if_true,decide_false]
        cases ports t.data p.val with
        | zero => decide
        | succ n => cases n <;> simp [outerRole]
      · simp only [role,ho,if_false]; unfold innerType; split_ifs <;> decide
  have zeroCount (j : Role) (h : ∀ p, role t triangleCorners p ≠ j) :
      count (role t triangleCorners) j = 0 := by
    letI : IsEmpty {p // role t triangleCorners p = j} := ⟨fun p => h p.val p.property⟩
    simp [count,Nat.card_eq_fintype_card]
  have z := zeroCount split fun p => (zeroRole p).1
  have z' := zeroCount triple fun p => (zeroRole p).2
  have ts := t.kernel_count (by simp)
  have ss := s.kernel_count (by simp)
  have br := triangle_three_branches t f hp ct cs dt
  obtain ⟨v,hv⟩ := Finset.card_pos.mp (show 0 < squareCorners.card by rw [squareCorners_card]; decide)
  obtain ⟨_,d,_,he⟩ := square_corner_raw s _ hv
  have portsS := CellKernelPorts.kernel_ports_ge_two s.data s.vertices s.start_mem_vertices s.start_range
    s.connected d he ss
  rw [triangleCorners_card] at tc
  rw [squareCorners_card] at sc
  exact ⟨by omega,z,z',by omega,by omega,sc,by omega,by omega⟩

end
end PolygonDissection.LeafSharedRawSurplus
#print axioms PolygonDissection.LeafSharedRawSurplus.counts

#print axioms PolygonDissection.LeafSharedRawSurplus.actual
