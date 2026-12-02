import PolygonDissection.ActualMarkedApexBudget
import PolygonDissection.LeafRawOuterIncidence

namespace PolygonDissection.SquareSixtyBudget
open Set ProblemStatement CommonEdgeOwners LeafRawPlacement LeafRawTargetProfile
open CellOwnerWitness CellKernelCount CellKernelMarking CellKernelIntervals
open TargetBoundaryIncidence ActualHarmonicSupply LeafSharedRawSurplus SharedFrameLayout
noncomputable section

variable {P : Fin 3 → Set Plane} {f : Fin 3 → RigidMotion}
variable {t : Raw (withExterior (triangle unitAreaSide) P)}
variable {s : Raw (withExterior (square 1) (fun i => (f i).toEquiv '' P i))}

private theorem corners_inj : Function.Injective TargetSimpleSquare.corners := by
  intro i j eq
  have x := congrArg Prod.fst eq
  have y := congrArg Prod.snd eq
  fin_cases i <;> fin_cases j <;> norm_num [TargetSimpleSquare.corners] at x y ⊢

private theorem pair_cap (B : Fin 4 → Prop) (diag : ¬(B 0 ∧ B 2) ∧ ¬(B 3 ∧ B 1))
    (a b c : Fin 4) : B a → B b → B c → a≠b → c=a ∨ c=b := by
  intro ha hb hc ne
  by_contra! other
  have diagonal (a b c : Fin 4) (ab : a≠b) (ac : c≠a) (bc : c≠b) :
      ((a=0 ∨ b=0 ∨ c=0) ∧ (a=2 ∨ b=2 ∨ c=2)) ∨
      ((a=3 ∨ b=3 ∨ c=3) ∧ (a=1 ∨ b=1 ∨ c=1)) := by decide +revert
  have atIndex (j : Fin 4) : a=j ∨ b=j ∨ c=j → B j := by rintro (rfl|rfl|rfl) <;> assumption
  rcases diagonal a b c ne other.1 other.2 with e|e
  · exact diag.1 ⟨atIndex _ e.1,atIndex _ e.2⟩
  · exact diag.2 ⟨atIndex _ e.1,atIndex _ e.2⟩

/-- An exterior cycle supported at the four corners would use four
different pairs of corners. Each actual owner can contain only one pair. -/
theorem square_transition_of_placements (hp : ∀ i, SimplePolygon (P i))
    (ct : (⋃ i,P i)=triangle unitAreaSide)
    (cs : (⋃ i,(f i).toEquiv '' P i)=square 1)
    (ds : Pairwise (fun i j => Disjoint (interior ((f i).toEquiv '' P i))
      (interior ((f j).toEquiv '' P j)))) :
    1 ≤ count (role s squareCorners) .port + count (role s squareCorners) .doublePort := by
  classical
  by_contra! none
  let R := keep s.data squareCorners
  let K := Retained s.data R
  let hit := square_keep_hits s
  let N := CellKernelFaces.next s.data R hit
  let point (a : K) := s.data.start a.val
  let corner := TargetSimpleSquare.corners
  have marked (i : Fin 4) : corner i∈squareCorners := Finset.mem_image.mpr ⟨i,Finset.mem_univ _,rfl⟩
  choose d loc ext using fun i => (square_corner_raw s _ (marked i)).2
  let A (i : Fin 4) : K := ⟨d i, Or.inl ((loc i).symm ▸ marked i)⟩
  have locA (i) : point (A i)=corner i := loc i
  have extA (i) : (A i).val.1=Option.none := ext i
  have injA : Function.Injective A := by
    intro i j eq
    exact corners_inj ((locA i).symm.trans ((congrArg point eq).trans (locA j)))
  have step (a : K) (ha : a.val.1=Option.none) : ∃ j, N a=A j := by
    let p : ↥s.vertices := ⟨point (N a),s.start_mem_vertices _⟩
    have hn := (CellKernelFaces.next_owner s.data R hit a).trans ha
    have mark : p.val∈squareCorners := by
      by_contra no
      have ex : onExterior s.data p.val := ⟨(N a).val,rfl,hn⟩
      have pos := CellKernelOrders.side_retained_port_positive s.data squareCorners (N a).val hn (N a).property no
      change 0 < ports s.data p.val at pos
      have r : role s squareCorners p=.port ∨ role s squareCorners p=.doublePort := by
        simp only [role,ex,if_true,decide_eq_false no]
        cases e : ports s.data p.val with
        | zero => omega
        | succ n => cases n <;> simp [outerRole]
      have one (j) (eq : role s squareCorners p=j) : 0<count (role s squareCorners) j := by
        letI : Nonempty {x // role s squareCorners x=j} := ⟨p,eq⟩
        exact Nat.card_pos
      rcases r with e|e <;> have := one _ e <;> omega
    obtain ⟨j,_,ej⟩ := Finset.mem_image.mp mark
    exact ⟨j,CellKernelFaces.face_vertex_injective s.data R (N a) (A j) (hn.trans (extA j).symm)
      (ej.symm.trans (locA j).symm)⟩
  choose g sg using fun i => step (A i) (extA i)
  have reaches (i k : Fin 4) := (CellKernelFaces.reaches_iff_owner s.data R hit
    (keep_degree_two s.data squareCorners) (A i) (A k)).mpr ((extA i).trans (extA k).symm)
  have outside (i j : Fin 4) : ∃ k : Fin 4, k≠i ∧ k≠j := by decide +revert
  have escape (i j : Fin 4) (ci : g i=i ∨ g i=j) (cj : g j=i ∨ g j=j) : False := by
    obtain ⟨k,ki,kj⟩ := outside i j
    obtain ⟨n,eq⟩ := reaches i k
    have stay (m : ℕ) : (N^[m]) (A i)=A i ∨ (N^[m]) (A i)=A j := by
      induction m with
      | zero => exact Or.inl rfl
      | succ m ih =>
        rw [Function.iterate_succ_apply']
        rcases ih with a|b
        · rw [a,sg]; exact ci.imp (congrArg A) (congrArg A)
        · rw [b,sg]; exact cj.imp (congrArg A) (congrArg A)
    rcases stay n with e|e
    · exact ki (injA (eq.symm.trans e))
    · exact kj (injA (eq.symm.trans e))
  have placed (i) := ProblemNormalization.simplePolygon_image (f i).toEquiv 1 one_ne_zero
    (fun x y => by simpa using (f i).preserves x y) (hp i)
  obtain ⟨cl,_,_,_⟩ := withExterior_data _ _ TargetSimpleSquare.simple_unit_square placed cs ds
  have start (a : Occurrence s.n s.s) := (cl a.1).frontier_subset (s.start_frontier a)
  have finish (a : Occurrence s.n s.s) := start (s.data.phi a)
  simp only [s.data.phi_endpoint] at finish
  have pair (i) : ∃ u, corner i∈(f u).toEquiv '' P u ∧ corner (g i)∈(f u).toEquiv '' P u := by
    obtain ⟨u,left,right⟩ := exterior_endpoints_in_piece s.data R hit (keep_degree_two s.data squareCorners)
      start finish (A i) (extA i)
    have endpt : point (N (A i))=s.data.finish (intervalLast s.data R hit (A i).val) := by
      dsimp only [point,N]; rw [CellKernelFaces.next,kernel_successor,s.data.phi_endpoint]
    rw [← endpt,sg,locA] at right
    exact ⟨u,locA i ▸ left,right⟩
  choose u left right using pair
  obtain ⟨i,j,ij,eq⟩ := Fintype.exists_ne_map_eq_of_card_lt u (by decide)
  let B (k : Fin 4) := corner k∈(f (u i)).toEquiv '' P (u i)
  have two := TargetDiagonalClosure.common_pieces_no_diagonal (by decide) P f
    (fun v => (hp v).1.isClosed) ct cs (u i)
  have diag : ¬(B 0 ∧ B 2) ∧ ¬(B 3 ∧ B 1) := two
  have cap (a b c : Fin 4) : B a → B b → B c → a≠b → c=a ∨ c=b := by
    exact pair_cap B diag a b c
  have bi : B i := left i
  have bj : B j := by simpa only [B,eq] using left j
  have bgi : B (g i) := right i
  have bgj : B (g j) := by simpa only [B,eq] using right j
  exact escape i j (cap i j _ bi bj bgi ij) (cap i j _ bi bj bgj ij)

theorem square_transition (h : Supply f t s) :
    1 ≤ count (role s squareCorners) .port + count (role s squareCorners) .doublePort :=
  square_transition_of_placements (s:=s) h.simple h.triangleCover h.squareCover h.squareDisjoint

theorem thirteen_corners (h : Supply f t s) :
    13 ≤ Nat.card (LeafRealAngleFiber.RealCorner (Q:=withExterior (square 1) (fun i => (f i).toEquiv '' P i))) := by
  have floor := corner_floor h
  have transition := square_transition h
  dsimp only at floor
  omega

/-- Original equal-area shapes, arbitrary simple polygon complexity
and unrestricted orientation. Both inventories are on the chosen tiles. -/
theorem of_dissection (a b : ℝ) (ha : 0<a) (hb : 0<b) (T S : Set Plane)
    (tri : RigidImage (triangle a) T) (sq : RigidImage (square b) S)
    (areas : ProblemArea.area T=ProblemArea.area S) (dis : AtMostThree SimplePolygon T S) :
    ∃ (P : Fin 3 → Set Plane) (f : Fin 3 → RigidMotion),
      ∃ t : Raw (withExterior (triangle unitAreaSide) P),
      ∃ s : Raw (withExterior (square 1) (fun i => (f i).toEquiv '' P i)),
        Supply f t s ∧ 13 ≤ Nat.card (LeafCornerOccurrences.IntrinsicCorner P) := by
  obtain ⟨P,f,t,s,h⟩ := ActualHarmonicSupply.of_dissection a b ha hb T S tri sq areas dis
  refine ⟨P,f,t,s,h,?_⟩
  have e := LeafVDAngleBalance.intrinsicCongr (Q:=P) (R:=fun i => (f i).toEquiv '' P i) f (fun _ => rfl)
  rw [Nat.card_congr e]
  exact thirteen_corners h

end
end PolygonDissection.SquareSixtyBudget
#print axioms PolygonDissection.SquareSixtyBudget.square_transition

#print axioms PolygonDissection.SquareSixtyBudget.thirteen_corners
#print axioms PolygonDissection.SquareSixtyBudget.of_dissection
