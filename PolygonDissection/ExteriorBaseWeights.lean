import PolygonDissection.ExteriorDiskPresentation
import PolygonDissection.ExteriorOldWeights
import PolygonDissection.ExteriorActualProfile

namespace PolygonDissection.ExteriorPortWords
open Set ProblemStatement CommonEdgeOwners LeafRawPlacement LeafRawTargetProfile LeafRawVDProfile
open LeafRealPieces LeafRawDemand LeafAngleDemand CellAngularFiber LeafSingleFlatLine
open CellKernelCount CellKernelMarking CellKernelIntervals CellKernelWord LeafActualVD
open scoped Classical
noncomputable section
set_option maxHeartbeats 900000
set_option maxRecDepth 12000
attribute [local instance] Fintype.ofFinite

private theorem equivalence_covers {N M : Type*} [Fintype N] [DecidableEq M]
    (e : N ≃ M) (u : N → ℤ × ℤ) (v : M → ℤ × ℤ)
    (eq : ∀ i, u i=v (e i)) : WeightedVertexNames.Covers e u v := by
  classical
  intro x
  obtain ⟨i,rfl⟩ := e.surjective x
  simpa [Finset.sum_filter,e.injective.eq_iff] using eq i

private theorem name_passes {Q : Option (Fin 3) → Set Plane} (w : Raw Q) (C : Finset Plane)
    [∀ p : Plane, Fintype (Fiber w.data p)] {n offset : Nat}
    (e : Fin n ≃ Old w C) (f : Nat) (size : f=Nat.card (Pass w C))
    (flat : ∀ j : Fin f, ∃ k, k.val=offset+j.val ∧ LeafSharedRawSurplus.role w C (e k).val=.flat)
    (real : ∀ z, LeafSharedRawSurplus.role w C z=.flat → ∃ a : Pass w C, LeafActualPassCount.vertex w C a=z) :
    ∃ order : Fin f ≃ Pass w C, ∀ j, ∃ k, k.val=offset+j.val ∧
      (e k).val.val=w.data.start (order j).val.val := by
  choose ix pos role using flat
  choose pass point using fun j => real _ (role j)
  have inj : Function.Injective pass := by
    intro a b h
    have eq := (point a).symm.trans ((congrArg (LeafActualPassCount.vertex w C) h).trans (point b))
    have ixEq := congrArg Fin.val (e.injective (Subtype.ext eq))
    rw [pos,pos] at ixEq
    exact Fin.ext (Nat.add_left_cancel ixEq)
  have bij := (Nat.bijective_iff_injective_and_card pass).mpr ⟨inj,by simpa using size⟩
  exact ⟨Equiv.ofBijective pass bij,fun j => ⟨ix j,pos j,(congrArg Subtype.val (point j)).symm⟩⟩

variable {P : Fin 3 → Set Plane} (f : Fin 3 → RigidMotion)
variable (t : Raw (withExterior (triangle unitAreaSide) P))
variable (s : Raw (withExterior (square 1) (fun i => (f i).toEquiv '' P i)))
local notation "T" => piecesOnly t.edges
local notation "S" => piecesOnly s.edges
local notation "V" => LeafActualVD.V T S
local notation "u" => src T S f (fun _ => rfl)
local notation "v" => dst T S f (fun _ => rfl)

/-- Joint base-array weights on the actual VD. The profile and both
fixed boundary origins come from the same two real subdivisions. -/
theorem actual_base_weights
    (hp : ∀ i, SimplePolygon (P i)) (ct : (⋃ i,P i)=triangle unitAreaSide)
    (cs : (⋃ i,(f i).toEquiv '' P i)=square 1)
    (dt : Pairwise (fun i j => Disjoint (interior (P i)) (interior (P j))))
    (ds : Pairwise (fun i j => Disjoint (interior ((f i).toEquiv '' P i)) (interior ((f j).toEquiv '' P j))))
    (a : Retained t.data (keep t.data triangleCorners)) (ha : a.val.1=none)
    (b : Retained s.data (keep s.data squareCorners)) (hb : b.val.1=none)
    (i : Fin triangleWords.size) (j : Fin squareWords.size)
    (wt : List.IsRotated (word t.data triangleCorners t.vertices (triangle_keep_hits t) a ha t.start_mem_vertices)
      (letters triangleWords[i]))
    (ws : List.IsRotated (word s.data squareCorners s.vertices (square_keep_hits s) b hb s.start_mem_vertices)
      (letters squareWords[j]))
    (et : Fin (letters triangleWords[i]).length ≃ OuterDart t.data triangleCorners)
    (es : Fin (letters squareWords[j]).length ≃ OuterDart s.data squareCorners)
    (lt : ∀ k, (decide (t.data.start (et k).val.val∈triangleCorners),ports t.data (t.data.start (et k).val.val))=
      (letters triangleWords[i]).get k)
    (ls : ∀ k, (decide (s.data.start (es k).val.val∈squareCorners),ports s.data (s.data.start (es k).val.val))=
      (letters squareWords[j]).get k) :
    let ft := Nat.card (Pass t triangleCorners)
    let fs := Nat.card (Pass s squareCorners)
    let vs := (base (i.val,j.val,ft,fs)).1.vertices
    ∃ e : Fin vs.size ↪ ↥V, WeightedVertexNames.Covers e (fun k => vs[k.val]!.weight)
      (fun z => (actualBudget t s z,(LeafTreeSupport.degree u v z:ℤ)-2)) ∧
      (∀ k, vs[k.val]!.disk=(e k).val.1) ∧
      (∀ k, ∃ p, p.val=k.val ∧ (e p).val=(false,t.data.start (et k).val.val)) ∧
      (∀ k, ∃ p, p.val=(diskVertices false triangleWords[i] ft).length+k.val ∧
        (e p).val=(true,s.data.start (es k).val.val)) ∧
      (∃ order : Fin ft ≃ Pass t triangleCorners, ∀ k, ∃ p,
        p.val=(letters triangleWords[i]).length+k.val ∧ (e p).val=(false,t.data.start (order k).val.val)) ∧
      (∃ order : Fin fs ≃ Pass s squareCorners, ∀ k, ∃ p,
        p.val=(diskVertices false triangleWords[i] ft).length+((letters squareWords[j]).length+k.val) ∧
        (e p).val=(true,s.data.start (order k).val.val)) := by
  let ft := Nat.card (Pass t triangleCorners)
  let fs := Nat.card (Pass s squareCorners)
  let left := diskVertices false triangleWords[i] ft
  let right := diskVertices true squareWords[j] fs
  let vs := (base (i.val,j.val,ft,fs)).1.vertices
  have arr : vs=(left++right).toArray := by
    simpa only [vs,left,right,getElem!_pos triangleWords i.val i.isLt,getElem!_pos squareWords j.val j.isLt]
      using base_sites i.val j.val ft fs
  obtain ⟨ct',rt,_,at'⟩ := withExterior_data _ P (TargetSimpleTriangle.simple_triangle _ unit_side_pos) hp ct dt
  have hq (i : Fin 3) : SimplePolygon ((f i).toEquiv '' P i) := by
    apply ProblemNormalization.simplePolygon_image (f i).toEquiv 1 one_ne_zero _ (hp i)
    intro a b; rw [one_mul]; exact (f i).preserves a b
  obtain ⟨cs',rs,_,as'⟩ := withExterior_data _ _ TargetSimpleSquare.simple_unit_square hq cs ds
  obtain ⟨tf,sf⟩ := LeafActualPassCount.actual_counts f t s hp ct cs dt ds
  have ht := charge_of_word t triangleCorners (triangle_keep_hits t) a ha _ wt (triangle_corner_raw t) ft tf
  have hs := charge_of_word s squareCorners (square_keep_hits s) b hb _ ws (square_corner_raw s) fs sf
  obtain ⟨p,ps,pl,pf⟩ := present_disk t triangleCorners false _ ft ct' rt at'
    (fun x h => (triangle_corner_raw t x h).2) (triangle_exterior_sector t) et lt tf ht.1 ht.2.1
  obtain ⟨q,qs,ql,qf⟩ := present_disk s squareCorners true _ fs cs' rs as'
    (fun x h => (square_corner_raw s x h).2) (square_exterior_sector s) es ls sf hs.1 hs.2.1
  have size : vs.size=(left++right).length := by rw [arr,List.size_toArray]
  let join := joinIndices left right p q
  let tab := (finCongr size).trans join
  let site := Sum.elim (physicalSite t triangleCorners false) (physicalSite s squareCorners true)
  have same (k : Fin vs.size) : site (tab k)=vs[k.val]! := by
    have h := joinIndices_read left right p q _ _ ps qs (finCongr size k)
    change site (tab k)=(left++right)[k.val]'_ at h
    have ev := congrArg (fun xs : Array Site => xs[k.val]!) arr
    refine h.trans (Eq.trans ?_ ev.symm)
    have hk : k.val<(left++right).toArray.size := (congrArg Array.size arr) ▸ k.isLt
    exact (getElem!_pos (left++right).toArray k.val hk).symm
  obtain ⟨old,atT,atS,weights⟩ := old_weights f t s hp ct cs dt ds
  let e := tab.toEmbedding.trans old
  change ∃ _ : Fin vs.size ↪ _, _
  refine ⟨e,WeightedVertexNames.comp (f:=tab) (name:=old) (equivalence_covers tab _ _ (fun k => ?_)) weights,?_,?_,?_,?_,?_⟩
  · rw [← same]
    cases tab k <;> rfl
  · intro k
    rw [← same]
    change (site (tab k)).disk=(old (tab k)).val.1
    cases tab k with
    | inl z => rw [atT]; rfl
    | inr z => rw [atS]; rfl
  · intro k
    obtain ⟨h,idx,point⟩ := pl k
    let z := tab.symm (.inl (p h))
    refine ⟨z,?_,?_⟩
    · change (p.symm (p h)).val=k.val
      rwa [Equiv.symm_apply_apply]
    · change (old (tab (tab.symm _))).val=_
      rw [Equiv.apply_symm_apply,atT,point]
  · intro k
    obtain ⟨h,idx,point⟩ := ql k
    let z := tab.symm (.inr (q h))
    refine ⟨z,?_,?_⟩
    · change left.length+(q.symm (q h)).val=left.length+k.val
      rw [Equiv.symm_apply_apply,idx]
    · change (old (tab (tab.symm _))).val=_
      rw [Equiv.apply_symm_apply,atS,point]
  · obtain ⟨order,ordered⟩ := name_passes t triangleCorners p ft rfl pf
      (fun z => (LeafActualPassCount.role_iff t _ 4 (by decide) ct' rt at'
        (fun x h => triangle_budget t hp ct dt x h) (triangle_exterior_sector t)
        (fun x h => (triangle_corner_raw t x h).2) z).mp)
    refine ⟨order,fun k => ?_⟩
    obtain ⟨h,idx,point⟩ := ordered k
    let z := tab.symm (.inl (p h))
    refine ⟨z,?_,?_⟩
    · change (p.symm (p h)).val=_
      rwa [Equiv.symm_apply_apply]
    · change (old (tab (tab.symm _))).val=_
      rw [Equiv.apply_symm_apply,atT,point]
  · obtain ⟨order,ordered⟩ := name_passes s squareCorners q fs rfl qf
      (fun z => (LeafActualPassCount.role_iff s _ 3 (by decide) cs' rs as'
        (fun x h => square_budget s hq cs ds x h) (square_exterior_sector s)
        (fun x h => (square_corner_raw s x h).2) z).mp)
    refine ⟨order,fun k => ?_⟩
    obtain ⟨h,idx,point⟩ := ordered k
    let z := tab.symm (.inr (q h))
    refine ⟨z,?_,?_⟩
    · change left.length+(q.symm (q h)).val=_
      rw [Equiv.symm_apply_apply,idx]
    · change (old (tab (tab.symm _))).val=_
      rw [Equiv.apply_symm_apply,atS,point]

end
end PolygonDissection.ExteriorPortWords
#print axioms PolygonDissection.ExteriorPortWords.actual_base_weights
