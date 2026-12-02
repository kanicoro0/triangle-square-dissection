import PolygonDissection.LeafRawPlacement
import PolygonDissection.LeafLengthAdditivity
import PolygonDissection.LeafRigidFiniteOrder

/-! A positioned pair of actual rays travels along a marked VD chain.
Distances to the next subdivision points need not agree. -/
namespace PolygonDissection.LeafMarkedGerm
open Set ProblemStatement ProblemNormalization LeafLengthAdditivity
open LeafRawPlacement CellOwnerWitness CellFaceOrder DirectedCells CellIncidence
open LeafRigidCorners LeafAngleSupply CellKernelCount CellAngularFiber
noncomputable section

def tip (p x : Plane) := mix p x (length p x)⁻¹

theorem tip_image (g : RigidMotion) (p x : Plane) :
    g.toEquiv (tip p x) = tip (g.toEquiv p) (g.toEquiv x) := by
  unfold tip length
  rw [rigid_preserves_mix,g.preserves]

theorem tip_scaled (p a b : Plane) (k : ℝ) (hk : 0 < k)
    (hx : b.1-p.1 = k*(a.1-p.1)) (hy : b.2-p.2 = k*(a.2-p.2)) :
    tip p b = tip p a := by
  have len := length_scaled p a p b k hk.le hx hy
  have delta (u v : Plane) (s : ℝ) : mix u v s = u + s • (v-u) := by
    apply Prod.ext <;> dsimp [mix] <;> ring
  unfold tip; rw [len,delta,delta,show b-p = k • (a-p) from Prod.ext hx hy,smul_smul]
  congr 2; rw [mul_inv_rev, mul_assoc,inv_mul_cancel₀ hk.ne',mul_one]

theorem tip_ne {p x : Plane} (h : p ≠ x) : p ≠ tip p x := by
  have nz : sqDist p x ≠ 0 := fun hz => h (eq_of_sqDist_eq_zero hz)
  have pos : 0 < sqDist p x := lt_of_le_of_ne (by unfold sqDist; positivity) nz.symm
  have eq : sqDist (tip p x) p = 1 := by
    rw [tip,length,sqDist_mix_left,inv_pow,Real.sq_sqrt pos.le,inv_mul_cancel₀ nz]
  intro he
  rw [← he] at eq; simpa [sqDist] using eq

variable {A B : Type*} [Fintype A] [Fintype B] {Q : Option A → Set Plane} {U : Option B → Set Plane}

def tips (w : Raw Q) (d : Occurrence w.n w.s) : Set Plane :=
  {tip (w.data.start d) (w.data.finish d), tip (w.data.start d) (w.data.start (w.data.phi.symm d))}

theorem tips_subset (t : Raw Q) (s : Raw U) (d : Occurrence t.n t.s) (e : Occurrence s.n s.s)
    (g : RigidMotion) (own : U e.1 = g.toEquiv '' Q d.1) (atPoint : s.data.start e = g.toEquiv (t.data.start d)) :
    g.toEquiv '' tips t d ⊆ tips s e := by
  have rays := raw_boundary_rays t.data t.vertices t.boundary t.exactParams d
  have one (x : Plane) (ne : t.data.start d ≠ x)
      (seg : LocalPolygonGeometry.edgeSet (t.data.start d) x ⊆ frontier (Q d.1)) :
      g.toEquiv (tip (t.data.start d) x) ∈ tips s e := by
    obtain ⟨c,hc,k,hk,hx,hy⟩ := mapped_candidate s.data s.vertices s.boundary s.exactParams s.vertex_mem
      e g _ _ x own atPoint ne seg
    rw [tip_image,← tip_scaled _ _ c k hk hx hy,← atPoint]
    rcases hc with rfl | rfl
    · exact Set.mem_insert _ _
    · exact Set.mem_insert_of_mem _ rfl
  rintro _ ⟨x,hx,rfl⟩
  rcases hx with rfl | hx
  · exact one _ (t.data.nondegenerate d.1 d.2) rays.1
  · rw [Set.mem_singleton_iff] at hx; subst x
    apply one _ _ rays.2
    rw [← prev_finish t.data d]; exact (t.data.nondegenerate _ _).symm

theorem tips_image (t : Raw Q) (s : Raw U) (d : Occurrence t.n t.s) (e : Occurrence s.n s.s)
    (g : RigidMotion) (own : U e.1 = g.toEquiv '' Q d.1) (atPoint : s.data.start e = g.toEquiv (t.data.start d)) :
    g.toEquiv '' tips t d = tips s e := by
  refine Set.Subset.antisymm (tips_subset t s d e g own atPoint) ?_
  have back : Q d.1 = g.toEquiv.symm '' U e.1 := by rw [own,Equiv.symm_image_image]
  have hp : t.data.start d = g.toEquiv.symm (s.data.start e) := by rw [atPoint,g.toEquiv.symm_apply_apply]
  have sub := tips_subset s t e d (inverseMotion g) back hp
  intro x hx
  exact ⟨g.toEquiv.symm x,sub ⟨x,hx,rfl⟩,g.toEquiv.apply_symm_apply _⟩

theorem degree_two_tips (w : Raw Q) (p : Plane) (count : degree w.data p = 2) (d e : Fiber w.data p) :
    tips w d.val = tips w e.val := by
  classical
  let c := ccw w.data p
  let arm (j : Fiber w.data p) := tip p (w.data.finish j.val)
  have eq (j) : tips w j.val = {arm j, arm (c j)} := by
    have back := (w.data.twin_reverse (w.data.phi.symm j.val)).2
    change {tip (w.data.start j.val) _, tip (w.data.start j.val) _} = _
    rw [j.property]; exact congrArg (fun q => {arm j,tip p q}) back.symm
  rw [degree_eq_card] at count
  have only (a b : Fiber w.data p) (ne : b ≠ a) : c a = b :=
    ((Nat.card_eq_two_iff' a).mp count).unique (ccw_ne w.data p a) ne
  by_cases h : d = e
  · rw [h]
  · rw [eq,eq,only d e (Ne.symm h),only e d h,Set.pair_comm]

end
end PolygonDissection.LeafMarkedGerm
#print axioms PolygonDissection.LeafMarkedGerm.tips_image
#print axioms PolygonDissection.LeafMarkedGerm.degree_two_tips
