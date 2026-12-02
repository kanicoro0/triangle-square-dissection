import PolygonDissection.ExteriorProfileCharge

namespace PolygonDissection.ExteriorPortWords
open Set ProblemStatement CommonEdgeOwners LeafRawPlacement LeafRawTargetProfile
open CellKernelCount CellKernelMarking CellKernelIntervals CellKernelOrders CellKernelWord
open CellOwnerWitness LeafSharedRawSurplus SharedFrameLayout CellAngularFiber LeafAngleDemand
open scoped Classical BigOperators
noncomputable section
variable {Q : Option (Fin 3) → Set Plane} (w : Raw Q) (C : Finset Plane)
variable (hits : ∀ i, ∃ d : CellFaceOrder.FaceCell (w.s i), keep w.data C (w.data.start ⟨i,d⟩))
variable (a : Retained w.data (keep w.data C)) (ha : a.val.1=none)

private theorem same_ports (l : Word) : (letters l).map Prod.snd = (sites l).map Prod.snd := by
  simp only [letters,sites,List.map_flatMap,List.map_cons,List.map_map,Function.comp_def]
  simpa only [List.flatMap_map,Function.comp_def] using congrArg
    (fun xs : List Side => xs.flatMap (fun s => s.corner :: s.interior.map id)) (List.zipIdx_map_fst 0 l).symm

theorem branch_filter_of_point (l : Word)
    (rot : List.IsRotated (word w.data C w.vertices hits a ha w.start_mem_vertices) (letters l))
    (corners : ∀ p∈C,p∈w.vertices ∧ onExterior w.data p)
    (ft : Nat) (passEq : ft=count (role w C) .flat)
    (cl : ∀ i, IsClosed (Q i)) (reg : ∀ i, closure (interior (Q i))=Q i)
    (dis : Pairwise (fun i j => Disjoint (interior (Q i)) (interior (Q j))))
    (p : ↥w.vertices) [Fintype (Fiber w.data p.val)] (three : 3≤(trueSectors w.data p.val).card) :
    ft<qCount l ∨ ∃ v∈sites l, v.2=2 := by
  classical
  have degreeEq : Fintype.card (Fiber w.data p.val)=degree w.data p.val := by
    rw [degree_eq_card,Nat.card_eq_fintype_card]
  have raw := Finset.card_le_univ (trueSectors w.data p.val)
  rw [degreeEq] at raw
  by_cases out : onExterior w.data p.val
  · right
    obtain ⟨d,hd,he⟩ := out
    let e : Fiber w.data p.val := ⟨d,hd⟩
    have ne : e∉trueSectors w.data p.val := fun h => ((mem_trueSectors _ _ _).mp h).1 he
    have sub : trueSectors w.data p.val ⊆ Finset.univ.erase e :=
      fun z hz => Finset.mem_erase.mpr ⟨fun eq => ne (eq ▸ hz),Finset.mem_univ _⟩
    have fewer := Finset.card_le_card sub
    rw [Finset.card_erase_of_mem (Finset.mem_univ e),Finset.card_univ,degreeEq] at fewer
    have ext : onExterior w.data p.val := ⟨d,hd,he⟩
    have cap := portCap w p.val ext
    have portsEq := exterior_ports w.data p.val d hd he
    have two : ports w.data p.val=2 := by omega
    let z : OuterPoint w.data C w.vertices := ⟨p,ext,Or.inr (by omega)⟩
    let order := wordOrder w.data C w.vertices hits a ha w.start_mem_vertices
    have hm : (decide (p.val∈C),ports w.data p.val)∈word w.data C w.vertices hits a ha w.start_mem_vertices := by
      apply List.mem_ofFn.mpr
      exact ⟨order.symm z,by simp [order,z]⟩
    have twoIn := List.mem_map_of_mem (f:=Prod.snd) (rot.perm.mem_iff.mp hm)
    rw [same_ports] at twoIn
    obtain ⟨v,hv,e⟩ := List.mem_map.mp twoIn
    exact ⟨v,hv,e.trans two⟩
  · left
    have cap := degree_interior_le w.data p.val out
    simp only [Fintype.card_fin] at cap
    have deg : degree w.data p.val=3 := by omega
    have nonflat : ¬∃ d : Fiber w.data p.val, sectorAngle w.data p.val d=Real.pi := by
      intro h
      have n := interior_triple_degree w.data w.vertices w.size w.distinct w.boundary
        w.intersections w.exactParams w.vertex_mem p.val (fun d he => out ⟨d.val,d.property,he⟩)
        deg (w.sector_positive cl reg dis p.val) (w.sector_sum cl reg dis p.val p.property)
        true (by simp [h])
      simp only [if_true] at n; omega
    have pos {k : Role} (h : role w C p=k) : 0<count (role w C) k :=
      Nat.card_pos_iff.mpr ⟨⟨⟨p,h⟩⟩,inferInstance⟩
    have cases' : role w C p=.center ∨ role w C p=.reflex := by
      simp only [role,if_neg out,deg,if_true,innerType,if_neg nonflat]
      split <;> simp
    have h := (counts w C corners).2.1
    have q := (charge_of_word w C hits a ha l rot corners ft passEq).1
    rcases cases' with e|e <;> have n := pos e <;> omega

end
end PolygonDissection.ExteriorPortWords
#print axioms PolygonDissection.ExteriorPortWords.branch_filter_of_point
