import PolygonDissection.ExteriorZeroLeaves
import PolygonDissection.ExteriorLetterCover

namespace PolygonDissection.ExteriorPortWords
open Set ProblemStatement CommonEdgeOwners LeafRawPlacement LeafRigidCorners LeafRawTargetProfile
open CellKernelCount CellKernelMarking CellKernelIntervals CellKernelOrders CellKernelWord
open CellKernelFaces CellOwnerWitness CellBoundaryChain LeafSingleFlatLine LeafRealPieces ExteriorZeroLeaves
noncomputable section
open scoped Classical

def cyclicNext {n : Nat} (j : Fin n) : Fin n := ⟨(j.val+1)%n,Nat.mod_lt _ (Nat.zero_lt_of_lt j.isLt)⟩

private theorem rotated_names {n : Nat} (hn : 0<n) (label : Fin n → Letter)
    {letters : List Letter} (rot : List.IsRotated (List.ofFn label) letters) :
    ∃ e : Fin letters.length ≃ Fin n, (∀ i, label (e i)=letters[i.val]) ∧
      ∀ i, e (cyclicNext i)=cyclicNext (e i) := by
  obtain ⟨k,rfl⟩ := rot
  letI : NeZero n := ⟨hn.ne'⟩
  let len : ((List.ofFn label).rotate k).length=n := by simp
  let e := (finCongr len).trans (Equiv.addRight (k : Fin n))
  have val (j : Fin ((List.ofFn label).rotate k).length) : (e j).val=(j.val+k)%n := by
    change (j.val + k%n)%n = _
    rw [Nat.add_mod_mod]
  refine ⟨e,?_,?_⟩
  · intro j
    rw [List.getElem_rotate,List.getElem_ofFn]
    congr 1
    apply Fin.ext
    simp [val]
  · intro j
    apply Fin.ext
    rw [val]
    change (((j.val+1)%_)+k)%n=(((e j).val+1)%n)
    rw [val]
    have changeMod := congrArg (fun v : Nat => (j.val+1)%v) len
    dsimp only at changeMod
    rw [changeMod,Nat.mod_add_mod,Nat.mod_add_mod]
    congr 1; omega

variable {A : Type*} [Fintype A] {X : Set Plane} {P : A → Set Plane}
variable (w : Raw (withExterior X P)) (C : Finset Plane)
variable (hits : ∀ i, ∃ d : CellFaceOrder.FaceCell (w.s i), (keep w.data C) (w.data.start ⟨i,d⟩))
variable (a : Retained w.data (keep w.data C)) (ha : a.val.1=none)

/-- The same numbering both reads the table letter and follows the real
boundary successor through wraparound. Each finite index names exactly one dart. -/
theorem boundary_names (layout : Word)
    (rot : List.IsRotated (word w.data C w.vertices hits a ha w.start_mem_vertices) (letters layout)) :
    ∃ e : Fin (letters layout).length ≃ OuterDart w.data C,
      (∀ j : Fin (letters layout).length, (decide (w.data.start (e j).val.val ∈ C),CellKernelCount.ports w.data (w.data.start (e j).val.val))= (letters layout).get j) ∧
      ∀ j : Fin (letters layout).length, CellKernelFaces.next w.data (keep w.data C) hits (e (cyclicNext j)).val=(e j).val := by
  let order := reverseFaceOrder w.data (keep w.data C) hits (keep_degree_two w.data C) none a ha
  let label (j) : Letter := (decide (w.data.start (order j).val.val∈C),CellKernelCount.ports w.data (w.data.start (order j).val.val))
  have pos : 0<(faceSet w.data (keep w.data C) none).card := Finset.card_pos.mpr ⟨a,(mem_faceSet w.data (keep w.data C) none a).mpr ha⟩
  obtain ⟨e,atIndex,step⟩ := rotated_names pos label rot
  refine ⟨e.trans order,atIndex,?_⟩
  intro j
  change CellKernelFaces.next w.data (keep w.data C) hits (order (e (cyclicNext j))).val=(order (e j)).val
  rw [step]
  exact reverseFaceOrder_step w.data (keep w.data C) hits (keep_degree_two w.data C) none a ha (e j)

private def nextEquiv (n : Nat) : Equiv.Perm (Fin n) :=
  match n with
  | 0 => Equiv.refl _
  | k+1 => Equiv.addRight (1 : Fin (k+1))

private theorem nextEquiv_apply {n : Nat} (j : Fin n) : nextEquiv n j=cyclicNext j := by
  cases n with
  | zero => exact Fin.elim0 j
  | succ k =>
    apply Fin.ext
    change (j.val + 1%(k+1))%(k+1) = _
    rw [Nat.add_mod_mod]; rfl

/-- For a zero-pass placement, row position j actually names the unique
free edge directed from site j to site j+1, including the closing edge.
The inverse hits every free edge independently of its owner. -/
theorem zero_edge_names (layout : Word)
    (rot : List.IsRotated (word w.data C w.vertices hits a ha w.start_mem_vertices) (letters layout))
    (ext : Covers w C) (zero : Nat.card (Pass w C)=0)
    (hX : SimplePolygon X) (hp : ∀ i, SimplePolygon (P i))
    (cover : (⋃ i,P i)=X)
    (dis : Pairwise (fun i j => Disjoint (interior (P i)) (interior (P j))))
    (old : ∀ d : Occurrence w.n w.s, d.1=none → augmented w.data C (w.data.start d) →
      keep w.data C (w.data.start d)) :
    ∃ (site : Fin (letters layout).length ≃ OuterDart w.data C)
      (name : Fin (letters layout).length ≃ {e // FreeEdge w e}),
      (∀ j, (decide (w.data.start (site j).val.val∈C),CellKernelCount.ports w.data (w.data.start (site j).val.val))=
        (letters layout).get j) ∧ ∀ j,
        (piecesOnly w.edges).p (name j).val=w.data.start (site j).val.val ∧
        (piecesOnly w.edges).q (name j).val=w.data.start (site (cyclicNext j)).val.val := by
  obtain ⟨site,atSite,step⟩ := boundary_names w C hits a ha layout rot
  let e := outerEquiv w C ext zero hX hp cover dis old
  let name := ((nextEquiv _).trans site).trans e.symm
  refine ⟨site,name,atSite,?_⟩
  intro j
  have ej : e (name j)=site (cyclicNext j) := by simp [name,nextEquiv_apply]
  have real := outerEquiv_ends w C ext zero hX hp cover dis old hits (name j)
  change w.data.start (e (name j)).val.val=_ ∧
    w.data.finish (intervalLast w.data (keep w.data C) hits (e (name j)).val.val)=_ at real
  rw [ej] at real
  refine ⟨real.2.symm.trans ?_,real.1.symm⟩
  have start := congrArg (fun d : Retained w.data (keep w.data C) => w.data.start d.val) (step j)
  change w.data.start (kernelRho w.data _ (kernelTwin w.data _ hits (site (cyclicNext j)).val)).val=_ at start
  rwa [kernel_successor,w.data.phi_endpoint] at start

end
end PolygonDissection.ExteriorPortWords
#print axioms PolygonDissection.ExteriorPortWords.boundary_names

#print axioms PolygonDissection.ExteriorPortWords.zero_edge_names
