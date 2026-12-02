import PolygonDissection.LeafSingleFlatLine
import PolygonDissection.LeafFieldLine
import PolygonDissection.LeafAreaScaleObstruction

/-! For at most one true flat pass in both placements together, the
motion field already contains the target scale. Ordinary bends are free. -/
namespace PolygonDissection.LeafSingleFlatScale
open Set ProblemStatement ProblemNormalization CommonEdgeOwners LeafRawPlacement LeafFieldLine
open LeafAffineLineParity LeafUnorientedFrame LeafSingleFlatLine LeafProjectedArea LeafRawTargetProfile
open CellOwnerWitness CellBoundaryChain CellKernelIntervals CellBoundaryTrueReadout
open LeafRigidCorners LeafStraightRuns
open scoped Classical
noncomputable section
variable {A : Type*} [Fintype A] {Q U : Option A → Set Plane}

theorem flat_step (w : Raw Q) (a : Occurrence w.n w.s)
    (h : ¬ trueCorner (Q a.1) (w.data.finish a)) : support w (w.data.phi a) = support w a := by
  obtain ⟨k,pos,hx,hy⟩ := raw_flat_forward w.data w.vertices w.size w.distinct w.boundary
    w.intersections w.exactParams w.vertex_mem a h
  have eq : w.data.finish (w.data.phi a) = mix (w.data.finish a) (w.data.start a) (-k) := by
    apply Prod.ext <;> dsimp [mix] <;> linarith
  simp only [support,w.data.phi_endpoint,eq,line_scaled _ _ _ (neg_ne_zero.mpr pos.ne'),line_swap (w.data.finish a) (w.data.start a)]

theorem run_support (w : Raw Q) {i : Option A} {a b : Occurrence w.n w.s} {k : ℕ}
    (run : Run w.data (trueCorner (Q i)) a b k) (own : a.1=i) : support w b = support w a := by
  induction run with
  | single => rfl
  | step skip _ ih => exact (ih own).trans (flat_step w _ (own.symm ▸ skip))

theorem incoming (w : Raw Q) (C : Finset Plane) (ct : Covers w C) (K : Subfield ℝ)
    (pass : ∀ a : Pass w C, Defined K (support w a.val.val)) : FlatDirections w K C ct := by
  intro a he hn
  let N := CellKernelFaces.next w.data (augmented w.data C) (augmentedHits w C ct)
  let last := intervalLast w.data (augmented w.data C) (augmentedHits w C ct) a.val
  have hn' : stop w.data (augmented w.data C) (N a) = false := by
    simp only [stop,decide_eq_false_iff_not,not_or]
    exact ⟨by simpa [N,CellKernelFaces.next_owner] using he,hn⟩
  have hh := pass ⟨N a,hn'⟩
  have next : (N a).val=w.data.phi last := next_raw _ _ _ _
  have flat : ¬ trueCorner (Q last.1) (w.data.finish last) := by
    change ¬ trueCorner (Q (N a).val.1) (w.data.start (N a).val) at hn
    simpa only [next,w.data.phi_endpoint] using hn
  have hr := LeafSynchronizedStops.retained_true_run w.data (augmented w.data C) (augmentedHits w C ct) a
    (fun d _ ht => by by_cases e : d.1=none
                      · exact Or.inl (Or.inl (ct d e ht))
                      · exact augmented_true w.data C d e ht)
  have eq : support w (N a).val = support w a.val :=
    (congrArg (support w) next).trans ((flat_step w last flat).trans (run_support w hr rfl))
  exact (dart K w a.val).mp (eq ▸ hh)

theorem forced (t : Raw Q) (s : Raw U) (T S : Finset Plane)
    (ct : Covers t T) (cs : Covers s S) (f : A → RigidMotion)
    (hf : ∀ i, (f i).toEquiv '' Q (some i)=U (some i))
    (few : Subsingleton (Pass t T ⊕ Pass s S))
    (K : Subfield ℝ) (hm : ∀ i, MatrixOver K (f i))
    (ot : ∀ d, d.1=none → DartDirection t K d) (os : ∀ d, d.1=none → DartDirection s K d) :
    FlatDirections t K T ct ∧ FlatDirections s K S cs := by
  let m (L : Set Plane) : ZMod 2 := if Defined K L then 0 else 1
  have h := unique_vanishes t s T S ct cs f hf m m
    (fun i L => by simp only [m,defined_image K (f i) (hm i)])
    (fun a he => if_pos ((dart K t a.val).mpr (ot a.val he)))
    (fun a he => if_pos ((dart K s a.val).mpr (os a.val he))) few
  constructor
  · apply incoming t T ct K; intro a
    have z := h (.inl a)
    by_contra hn
    exact one_ne_zero ((if_neg hn : m (support t a.val.val)=1).symm.trans z)
  · apply incoming s S cs K; intro a
    have z := h (.inr a)
    by_contra hn
    exact one_ne_zero ((if_neg hn : m (support s a.val.val)=1).symm.trans z)

variable {P : A → Set Plane} (f : A → RigidMotion)
variable (t : Raw (withExterior (triangle unitAreaSide) P))
variable (s : Raw (withExterior (square 1) (fun i => (f i).toEquiv '' P i)))

theorem side_mem
    (hp : ∀ i, SimplePolygon (P i)) (ct : (⋃ i, P i) = triangle unitAreaSide)
    (cs : (⋃ i, (f i).toEquiv '' P i) = square 1)
    (dt : Pairwise (fun i j => Disjoint (interior (P i)) (interior (P j))))
    (ds : Pairwise (fun i j => Disjoint (interior ((f i).toEquiv '' P i)) (interior ((f j).toEquiv '' P j))))
    (few : Subsingleton (Pass t triangleCorners ⊕ Pass s squareCorners))
    (K : Subfield ℝ) (hu : Real.sqrt 3 ∈ K) (hm : ∀ i, MatrixOver K (f i)) : unitAreaSide ∈ K := by
  have tcp : Covers t triangleCorners := fun d e h => (triangle_stop_iff t d e).mp h
  have scp : Covers s squareCorners := fun d e h => (square_stop_iff s d e).mp h
  obtain ⟨h,k⟩ := forced t s triangleCorners squareCorners tcp scp f (fun _ => rfl) few K hm
    (exterior_triangle_direction K t ⟨_,hu⟩ rfl) (exterior_square_direction K s)
  exact side_mem_of_flat_control f t s hp ct cs dt ds K hu hm h k

end
end PolygonDissection.LeafSingleFlatScale
#print axioms PolygonDissection.LeafSingleFlatScale.side_mem
