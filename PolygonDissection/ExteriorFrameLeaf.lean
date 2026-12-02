import PolygonDissection.ExteriorBoundaryLeaf
import PolygonDissection.ExteriorNamedPass

namespace PolygonDissection.ExteriorChordWinding
open Set ProblemStatement CommonEdgeOwners LeafRawPlacement LeafRawTargetProfile
open CellKernelCount CellKernelMarking CellKernelIntervals CellBoundaryTrueReadout CellOwnerWitness
open CellBoundaryChain CellIncidence LeafProjectedArea LeafSingleFlatLine LeafSynchronizedStops LeafTrueRunSegments
open LeafRealPieces ExteriorZeroLeaves LeafAntipodalRays LeafActualCongruence

noncomputable section
open scoped Classical

private theorem horizontal_arg {p q : Plane} (hx : p.1<q.1) (hy : p.2=q.2) :
    chordArg p q=phase 0 := by
  have eq : complexVector (q-p)=((q.1-p.1 : ℝ) : ℂ) :=
    Complex.ext rfl (by change q.2-p.2=0; linarith)
  rw [chordArg,eq,Complex.arg_ofReal_of_nonneg (sub_nonneg.mpr hx.le)]
  simp [phase]

private theorem anchor_of_base {X : Set Plane} {P : Fin 3 → Set Plane}
    (w : Raw (withExterior X P)) (C : Finset Plane) (ext : Covers w C)
    (hX : SimplePolygon X) (hp : ∀ i, SimplePolygon (P i))
    (cover : (⋃ i,P i)=X) (dis : Pairwise (fun i j => Disjoint (interior (P i)) (interior (P j))))
    (inside : ∀ a : Pass w C, ¬ onExterior w.data (w.data.start a.val.val))
    (d : Occurrence w.n w.s) (owner : d.1=none) (corner : w.data.start d∈C)
    (base : (w.data.finish d).1 < (w.data.start d).1 ∧ (w.data.finish d).2=(w.data.start d).2) :
    ∃ e : {e // FreeEdge w e}, chordArg ((piecesOnly w.edges).p e.val) ((piecesOnly w.edges).q e.val)=phase 0 := by
  let a : Ends w C := ⟨d,Or.inl (Or.inl corner)⟩
  let h := augmentedHits w C ext
  obtain ⟨e,ep,eq⟩ := exterior_interval_leaf w C ext hX hp cover dis inside a owner
  have run := retained_true_run w.data (augmented w.data C) h a (fun b _ ht => by
    by_cases ho : b.1=none
    · exact Or.inl (Or.inl (ext b ho ht))
    · exact augmented_true w.data C b ho ht)
  obtain ⟨r,hr,hx,hy,_,_⟩ := trueRun_chord w.data w.vertices w.size w.distinct w.boundary
    w.intersections w.exactParams w.vertex_mem _ run rfl
  refine ⟨e,horizontal_arg ?_ ?_⟩ <;> rw [ep,eq]
  · change (w.data.finish (intervalLast w.data _ h a.val)).1 < (w.data.start a.val).1
    exact sub_neg.mp (hx.trans_lt (mul_neg_of_pos_of_neg hr (sub_neg.mpr base.1)))
  · exact sub_eq_zero.mp (hy.trans (by rw [show (w.data.finish a.val).2=(w.data.start a.val).2 from base.2,sub_self,mul_zero]))

theorem triangle_anchor {P : Fin 3 → Set Plane} (t : Raw (withExterior (triangle unitAreaSide) P))
    (hp : ∀ i, SimplePolygon (P i)) (cover : (⋃ i,P i)=triangle unitAreaSide)
    (dis : Pairwise (fun i j => Disjoint (interior (P i)) (interior (P j)))) :
    ∃ e : {e // FreeEdge t e}, chordArg ((piecesOnly t.edges).p e.val) ((piecesOnly t.edges).q e.val)=phase 0 := by
  letI (p : Plane) : Fintype (CellAngularFiber.Fiber t.data p) := Fintype.ofFinite _
  let hX := TargetSimpleTriangle.simple_triangle _ unit_side_pos
  have hEx := exterior_data _ hX.1.isClosed (SimplePolygonLocal.simple_polygon_regular_closed _ hX)
  have hd : Disjoint (triangle unitAreaSide) (interior (withExterior (triangle unitAreaSide) P none)) := by
    change Disjoint _ (interior ((interior (triangle unitAreaSide))ᶜ))
    rw [hEx.1]; exact disjoint_compl_right
  have corner : (unitAreaSide,0)∈triangleCorners := (mem_triangleCorners _).mpr ⟨1,rfl⟩
  obtain ⟨d,loc,owner⟩ := (triangle_corner_raw t _ corner).2
  have dir := TargetTriangleSides.raw_triangle_clockwise t.data t.vertices _ unit_side_pos
    t.boundary t.exactParams hEx.2.2 hd d owner
  have endMem := cell_boundary t.vertices t.boundary t.exactParams d
    (endpoint_membership t.data t.vertices t.exactParams d).2.1
  rw [owner] at endMem
  change _ ∈ frontier (interior _)ᶜ at endMem
  rw [hEx.2.2] at endMem
  have bounds := (TargetTriangleSides.mem_iff_slacks _ unit_side_pos _).mp (hX.1.isClosed.frontier_subset endMem)
  have hk : 0<Real.sqrt 3 := by positivity
  have cap : (t.data.finish d).1≤unitAreaSide := by
    by_contra! fail
    have neg := mul_neg_of_pos_of_neg hk (sub_neg.mpr fail)
    exact (not_lt_of_ge bounds.2.2) (by unfold TargetTriangleSides.rightSlack; linarith [bounds.1])
  obtain ⟨cl,reg,_,disj⟩ := withExterior_data _ P hX hp cover dis
  apply anchor_of_base t triangleCorners (fun d he ht => (triangle_stop_iff t d he).mp ht) hX hp cover dis
    (fun a => (t.augmented_nonstop_is_interior _ 4 (by decide) cl reg disj
      (fun p h => triangle_budget t hp cover dis p h) (triangle_exterior_sector t) a.val a.property).2) d owner (loc ▸ corner)
  rcases dir with b|b|b
  · exact ⟨b.2.2,b.2.1.trans b.1.symm⟩
  all_goals have gt := b.2.2; rw [loc] at gt; exact (not_lt_of_ge cap gt).elim

theorem square_anchor {P : Fin 3 → Set Plane} (s : Raw (withExterior (square 1) P))
    (hp : ∀ i, SimplePolygon (P i)) (cover : (⋃ i,P i)=square 1)
    (dis : Pairwise (fun i j => Disjoint (interior (P i)) (interior (P j)))) :
    ∃ e : {e // FreeEdge s e}, chordArg ((piecesOnly s.edges).p e.val) ((piecesOnly s.edges).q e.val)=phase 0 := by
  letI (p : Plane) : Fintype (CellAngularFiber.Fiber s.data p) := Fintype.ofFinite _
  let hX := TargetSimpleSquare.simple_unit_square
  have hEx := exterior_data _ hX.1.isClosed (SimplePolygonLocal.simple_polygon_regular_closed _ hX)
  have hd : Disjoint (square 1) (interior (withExterior (square 1) P none)) := by
    change Disjoint _ (interior ((interior (square 1))ᶜ))
    rw [hEx.1]; exact disjoint_compl_right
  have cv : Convex ℝ (square 1) := by
    rw [TargetSimpleSquare.square_eq_prod]; exact (convex_Icc (𝕜:=ℝ) (0:ℝ) 1).prod (convex_Icc 0 1)
  have corner : (1,0)∈squareCorners := (mem_squareCorners _).mpr ⟨Or.inr rfl,Or.inl rfl⟩
  obtain ⟨d,loc,owner⟩ := (square_corner_raw s _ corner).2
  have dir := TargetSideSupport.raw_square_clockwise s.data s.vertices s.boundary s.exactParams
    hEx.2.2 hd hX.1.isClosed cv d owner
  have endMem := cell_boundary s.vertices s.boundary s.exactParams d
    (endpoint_membership s.data s.vertices s.exactParams d).2.1
  rw [owner] at endMem
  change _ ∈ frontier (interior _)ᶜ at endMem
  rw [hEx.2.2] at endMem
  have ymin : 0≤(s.data.finish d).2 := (hX.1.isClosed.frontier_subset endMem).2.2.1
  obtain ⟨cl,reg,_,disj⟩ := withExterior_data _ P hX hp cover dis
  apply anchor_of_base s squareCorners (fun d he ht => (square_stop_iff s d he).mp ht) hX hp cover dis
    (fun a => (s.augmented_nonstop_is_interior _ 3 (by decide) cl reg disj
      (fun p h => square_budget s hp cover dis p h) (square_exterior_sector s) a.val a.property).2) d owner (loc ▸ corner)
  rcases dir with b|b|b|b
  · have h := b.1; rw [loc] at h; norm_num at h
  · have h := b.2.2; rw [loc] at h; exact (not_lt_of_ge ymin h).elim
  · exact ⟨b.2.2,b.2.1.trans b.1.symm⟩
  · have h := b.1; rw [loc] at h; norm_num at h

open LeafActualPairing LeafGeometricPairing LeafPairTransport ExteriorBlockPhase ExteriorPortWords

/-- All four auxiliary directional obligations of Readout are consequences
of a single bounded naming and its same-witness phase equality. -/
theorem actual_frames_and_passes {P : Fin 3 → Set Plane} (f : Fin 3 → RigidMotion)
    (t : Raw (withExterior (triangle unitAreaSide) P))
    (s : Raw (withExterior (square 1) (fun i => (f i).toEquiv '' P i)))
    (hp : ∀ i, SimplePolygon (P i)) (ct : (⋃ i,P i)=triangle unitAreaSide)
    (cs : (⋃ i,(f i).toEquiv '' P i)=square 1)
    (dt : Pairwise (fun i j => Disjoint (interior (P i)) (interior (P j))))
    (ds : Pairwise (fun i j => Disjoint (interior ((f i).toEquiv '' P i)) (interior ((f j).toEquiv '' P j))))
    (m : Model) (name : Nat → LeafPairTransport.Leaf (I (piecesOnly t.edges) (piecesOnly s.edges)))
    (onto : ∀ a, ∃ j : Nat, j < m.leaves.length ∧ name j=a)
    (bound : ∀ j : Nat, j < m.leaves.length → m.leaves[j]!.group < m.groups)
    (c : Charts) (x : Nat → ℝ) (offset : Nat → ℚ)
    (read : ∀ j : Nat, j < m.leaves.length →
      placed (piecesOnly t.edges) (piecesOnly s.edges) c ((name j).val,false)=phase (x m.leaves[j]!.group+offset j)) :
    (∃ (g : Fin m.groups) (b : ℚ), x g.val=c.tri+b) ∧
    (∃ (g : Fin m.groups) (b : ℚ), x g.val=c.sq+b) ∧
    passRead t triangleCorners false c (fun i : Fin m.groups => x i.val) ∧
    passRead s squareCorners true c (fun i : Fin m.groups => x i.val) := by
  have hq (i : Fin 3) : SimplePolygon ((f i).toEquiv '' P i) := by
    apply ProblemNormalization.simplePolygon_image (f i).toEquiv 1 one_ne_zero _ (hp i)
    intro a b; rw [one_mul]; exact (f i).preserves a b
  refine ⟨?_,?_,actual_pass_read f t s hp ct cs dt ds m name onto bound c x offset read⟩
  · obtain ⟨e,dir⟩ := triangle_anchor t hp ct dt
    obtain ⟨j,hj,eq⟩ := onto (leftLeaf f t s e)
    apply frame_of_rational _ _ c m name x offset read false
    refine ⟨j,hj,bound j hj,?_,0,?_⟩ <;> rw [eq]
    · rfl
    · simpa only [Rat.cast_zero] using dir
  · obtain ⟨e,dir⟩ := square_anchor s hq cs ds
    obtain ⟨j,hj,eq⟩ := onto (rightLeaf f t s e)
    apply frame_of_rational _ _ c m name x offset read true
    refine ⟨j,hj,bound j hj,?_,0,?_⟩ <;> rw [eq]
    · rfl
    · simpa only [Rat.cast_zero] using dir

end
end PolygonDissection.ExteriorChordWinding
#print axioms PolygonDissection.ExteriorChordWinding.triangle_anchor
#print axioms PolygonDissection.ExteriorChordWinding.square_anchor

#print axioms PolygonDissection.ExteriorChordWinding.actual_frames_and_passes
