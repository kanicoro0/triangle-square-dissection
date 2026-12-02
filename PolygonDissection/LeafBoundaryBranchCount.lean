import PolygonDissection.LeafSharedRawSurplus
import PolygonDissection.CellKernelDirectProfile

/-! A cyclic exterior owner sequence cannot change value at just one
place. Count vertices, even when one vertex has two internal ports. -/
namespace PolygonDissection.LeafBoundaryBranchCount
open LeafRawPlacement CellOwnerWitness CellFaceOrder CellKernelCount CellKernelMarking
open CellKernelRetained DirectedCells CellKernelDirectProfile CommonEdgeOwners
open scoped BigOperators Classical
noncomputable section

private theorem changes_twice {I V : Type*} [Fintype I] (p : Equiv.Perm I) (color : I → V)
    (a : I) (ha : color a ≠ color (p a)) :
    ∃ j, j ≠ a ∧ color j ≠ color (p j) := by
  by_contra! h
  let g (i : I) : ℤ := if color i = color a then 1 else 0
  have eq := Equiv.sum_comp p g
  have zero : (∑ i, (g i-g (p i))) = 0 := by rw [Finset.sum_sub_distrib,eq,sub_self]
  rw [Finset.sum_eq_single a] at zero
  · simp [g,Ne.symm ha] at zero
  · intro j _ ne; simp only [g,h j ne,sub_self]
  · simp

variable {A : Type*} [Fintype A] {Q : Option A → Set AffineSectorTransport.Plane}
theorem two (w : Raw Q) (positive : 0 < bCount w.data w.vertices) :
    2 ≤ w.exteriorBranches.card := by
  classical
  have nonempty : w.exteriorBranches.Nonempty := by
    by_contra h
    have emp := Finset.not_nonempty_iff_eq_empty.mp h
    have eq := w.sum_exteriorBranches
    rw [emp,Finset.sum_empty] at eq; omega
  obtain ⟨v,mem⟩ := nonempty
  obtain ⟨⟨d,hd,outer⟩,port⟩ := (w.mem_exteriorBranches v).mp mem
  obtain ⟨o,i⟩ := d
  change o=none at outer; subst o
  let π := w.data.face none
  let color (j : FaceCell (w.s none)) := (w.data.twin ⟨none,j⟩).1
  have portEq := exterior_ports w.data v.val ⟨none,i⟩ hd rfl
  have deg : 3≤degree w.data v.val := by omega
  have change₀ : color (π.symm i)≠color (π (π.symm i)) := by
    apply branch_changes_owner w.data ⟨none,π.symm i⟩ (fun x y h => w.rotation x y h.symm)
    change 3≤degree w.data (w.data.start ⟨none,π (π.symm i)⟩)
    rwa [π.apply_symm_apply,hd]
  obtain ⟨j,ne,change₁⟩ := changes_twice π color (π.symm i) change₀
  let d := w.data.phi ⟨none,j⟩
  let u : ↥w.vertices := ⟨w.data.start d,w.start_mem_vertices d⟩
  have deg' : 3≤degree w.data u.val := by
    have lo := degree_ge_two w.data u.val d rfl
    by_contra! small
    have r := reverse_step w.data ⟨none,j⟩ d rfl (show degree w.data u.val=2 by omega)
    apply change₁
    exact (congrArg Sigma.fst r).symm
  have mem' : u ∈ w.exteriorBranches := by
    apply (w.mem_exteriorBranches u).mpr
    exact ⟨⟨d,rfl,rfl⟩,by rw [exterior_ports w.data u.val d rfl rfl]; omega⟩
  have uv : u≠v := by
    intro h
    have same := same_start_owner w.data d ⟨none,i⟩ ((congrArg Subtype.val h).trans hd.symm) rfl
    apply ne; apply π.injective
    have eq : π j=i := by exact Sigma.mk.inj_iff.mp same |>.2 |> eq_of_heq
    simpa using eq
  have hh : {u,v} ⊆ w.exteriorBranches := by
    intro x hx; rcases Finset.mem_insert.mp hx with rfl|hv
    · exact mem'
    · exact (Finset.mem_singleton.mp hv).symm ▸ mem
  simpa [uv] using Finset.card_le_card hh

end
end PolygonDissection.LeafBoundaryBranchCount
#print axioms PolygonDissection.LeafBoundaryBranchCount.two
