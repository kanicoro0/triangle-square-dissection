import PolygonDissection.InteriorScopeBands
import PolygonDissection.AffineSectorTransport

namespace PolygonDissection.InteriorScope
open Set ProblemStatement
open AffineSectorTransport (chart affine perpendicular_det_pos box_eq_ball)
noncomputable section

/-- A single outgoing segment cannot carry the boundary of a regular closed
region near one of its boundary points. The three rectangles go around its tip. -/
theorem no_terminal {A N : Set Plane} {p q : Plane} (hp : p ∈ frontier A)
    (cl : IsClosed A) (reg : core A = A) (hne : p ≠ q)
    (op : IsOpen N) (near : p ∈ N) (onlyEdge : N ∩ frontier A ⊆ segment ℝ p q) : False := by
  let u := q-p
  have nz : u ≠ 0 := sub_ne_zero.mpr hne.symm
  let v : Plane := (-u.2,u.1)
  let F := chart p u v (perpendicular_det_pos u nz).ne'
  have zero : F 0 = p := by ext <;> simp [F,chart,affine]
  obtain ⟨r,hr,small⟩ := Metric.isOpen_iff.mp (F.isOpen_preimage.mpr op) 0
    (show F 0 ∈ N by rwa [zero])
  let B := LocalSectors.box r
  have inside : B ⊆ F ⁻¹' N := by simpa only [B,box_eq_ball] using small
  let U : Set Plane := Ioo (-r) r ×ˢ Ioo 0 r
  let D : Set Plane := Ioo (-r) r ×ˢ Ioo (-r) 0
  let L : Set Plane := Ioo (-r) 0 ×ˢ Ioo (-r) r
  let Z := (U ∪ L) ∪ D
  have rect (a b c d : ℝ) : IsPreconnected (Ioo a b ×ˢ Ioo c d) :=
    ((convex_Ioo (𝕜 := ℝ) _ _).prod (convex_Ioo _ _)).isPreconnected
  have conn : IsPreconnected Z := by
    refine IsPreconnected.union (-r/2,-r/2) (Or.inr ?_) ?_ ?_ (rect _ _ _ _)
    · exact ⟨⟨by linarith,by linarith⟩,⟨by linarith,by linarith⟩⟩
    · exact ⟨⟨by linarith,by linarith⟩,⟨by linarith,by linarith⟩⟩
    · refine IsPreconnected.union (-r/2,r/2) ?_ ?_ (rect _ _ _ _) (rect _ _ _ _) <;>
        exact ⟨⟨by linarith,by linarith⟩,⟨by linarith,by linarith⟩⟩
  have sub : Z ⊆ B := by
    rintro z ((h|h)|h)
    · exact ⟨h.1,⟨by linarith [h.2.1],h.2.2⟩⟩
    · exact ⟨⟨h.1.1,by linarith [h.1.2]⟩,h.2⟩
    · exact ⟨h.1,⟨h.2.1,by linarith [h.2.2]⟩⟩
  have dense : B ⊆ closure Z := by
    intro z hz
    have hnr : -r ≠ r := by linarith
    rcases le_total 0 z.2 with hy | hy
    · apply closure_mono (show U ⊆ Z from subset_union_left.trans subset_union_left)
      rw [show U = _ ×ˢ _ from rfl,closure_prod_eq,closure_Ioo hnr,closure_Ioo hr.ne]
      exact ⟨⟨hz.1.1.le,hz.1.2.le⟩,⟨hy,hz.2.2.le⟩⟩
    · apply closure_mono (show D ⊆ Z from subset_union_right)
      rw [show D = _ ×ˢ _ from rfl,closure_prod_eq,closure_Ioo hnr,closure_Ioo (show -r ≠ 0 by linarith)]
      exact ⟨⟨hz.1.1.le,hz.1.2.le⟩,⟨hz.2.1.le,hy⟩⟩
  have avoid : Disjoint (F '' Z) (frontier A) := by
    apply Set.disjoint_left.mpr
    rintro _ ⟨z,hz,rfl⟩ hf
    have hit := onlyEdge ⟨inside (sub hz),hf⟩
    rw [segment_eq_image] at hit
    obtain ⟨t,ht,e⟩ := hit
    have ft : F (t,0) = (1-t) • p + t • q := by
      apply Prod.ext <;> dsimp [F,chart,affine,u,v] <;> ring
    have ez := F.injective (ft.trans e)
    obtain rfl := ez
    rcases hz with ((h|h)|h)
    · exact lt_irrefl _ h.2.1
    · exact (not_lt_of_ge ht.1) h.1.2
    · exact lt_irrefl _ h.2.2
  have bo : IsOpen (F '' B) := F.isOpen_image.mpr (isOpen_Ioo.prod isOpen_Ioo)
  have bp : p ∈ F '' B := ⟨0,⟨⟨by dsimp; linarith,hr⟩,⟨by dsimp; linarith,hr⟩⟩,zero⟩
  have denseF : F '' B ⊆ closure (F '' Z) := F.image_closure Z ▸ image_mono dense
  rcases RegularClosedFromSectors.side_dichotomy A _ cl
      (conn.image _ F.continuous.continuousOn) avoid with hi | ho
  · have hsub : F '' B ⊆ A := denseF.trans (closure_minimal (hi.trans interior_subset) cl)
    exact hp.2 (interior_maximal hsub bo bp)
  · have hsub : F '' B ⊆ (interior A)ᶜ := denseF.trans
      (closure_minimal (ho.trans (compl_subset_compl.mpr interior_subset)) isOpen_interior.isClosed_compl)
    have pin : p ∈ closure (interior A) := by change p ∈ core A; rw [reg]; exact cl.closure_eq ▸ hp.1
    obtain ⟨z,hz,hi⟩ := mem_closure_iff.mp pin _ bo bp
    exact hsub hz hi

/-- Every vertex has a neighbor different from any specified vertex. -/
theorem boundary_successor {A : Set Plane} (cl : IsClosed A) (reg : core A = A)
    (D : SegmentGraph (frontier A)) (p skip : D.verts) :
    ∃ q, D.graph.Adj p q ∧ q ≠ skip := by
  classical
  by_contra! no
  let W := {x : D.verts // x ≠ p}
  let E := {pq : D.verts × D.verts // D.graph.Adj pq.1 pq.2 ∧ pq.1 ≠ p ∧ pq.2 ≠ p}
  let bad : Set Plane := (⋃ w : W, {(w.val : Plane)}) ∪
    ⋃ e : E, segment ℝ (e.val.1 : Plane) (e.val.2 : Plane)
  have closed : IsClosed bad := (isClosed_iUnion_of_finite fun _ => isClosed_singleton).union
    (isClosed_iUnion_of_finite fun e : E => by
      rw [← SimplePolygonLocal.edgeSet_eq_segment]; exact LocalPolygonGeometry.edgeSet_isClosed ..)
  have good : (p : Plane) ∉ bad := by
    rintro (hit | hit)
    · obtain ⟨w,hw⟩ := mem_iUnion.mp hit
      exact w.property (Subtype.ext (Eq.symm hw))
    · obtain ⟨e,he⟩ := mem_iUnion.mp hit
      exact (D.proper e.property.1 he).elim (fun h => e.property.2.1 h.symm)
        (fun h => e.property.2.2 h.symm)
  have fr : (p : Plane) ∈ frontier A := D.support.symm.subset (Or.inl p.property)
  let q : Plane := if p = skip then (p.val.1+1,p.val.2) else skip.val
  have neq : p.val ≠ q := by
    by_cases h : p = skip
    · intro e; have := congrArg Prod.fst e; simp [q,h] at this
    · simpa [q,h] using (show p.val ≠ skip.val from fun e => h (Subtype.ext e))
  apply no_terminal fr cl reg neq closed.isOpen_compl good
  rintro x ⟨hx,hfr⟩
  rw [D.support] at hfr
  rcases hfr with vert | hit
  · let w : D.verts := ⟨x,vert⟩
    by_cases h : w = p
    · exact (congrArg Subtype.val h).symm ▸ left_mem_segment ℝ p.val q
    · exact False.elim (hx (Or.inl (mem_iUnion.mpr ⟨⟨w,h⟩,rfl⟩)))
  obtain ⟨a,hit⟩ := mem_iUnion.mp hit
  obtain ⟨b,hit⟩ := mem_iUnion.mp hit
  obtain ⟨adj,he⟩ := mem_iUnion.mp hit
  have along {w : D.verts} (adj : D.graph.Adj p w) :
      segment ℝ p.val w.val = segment ℝ p.val q := by
    have eq := no w adj
    have diff : p ≠ skip := eq ▸ adj.ne
    simp [q,diff,eq]
  by_cases h : a = p
  · subst a; exact along adj ▸ he
  by_cases k : b = p
  · subst b; rw [segment_symm] at he; exact along adj.symm ▸ he
  exact False.elim (hx (Or.inr (mem_iUnion.mpr ⟨⟨(a,b),adj,h,k⟩,he⟩)))

end
end PolygonDissection.InteriorScope
#print axioms PolygonDissection.InteriorScope.boundary_successor
