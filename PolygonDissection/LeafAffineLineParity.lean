import PolygonDissection.LeafUnorientedFrame
import PolygonDissection.LeafProjectedFlatControl
import PolygonDissection.LeafBoundaryRawReadout

/-! Count *positioned supporting lines* mod two. Artificial subdivisions
cancel before the count. Every surviving term is an exterior interval
or a real pass through an augmented stop. -/
namespace PolygonDissection.LeafAffineLineParity
open Set ProblemStatement ProblemNormalization LeafRawPlacement LeafUnorientedFrame
open CellOwnerWitness CellKernelCount CellKernelMarking CellKernelIntervals
open LeafRigidCorners LeafCornerOccurrences LeafTrueRuns LeafRealPieces
open CellBoundaryChain CellBoundaryTrueReadout LeafProjectedArea LeafActualCongruence
open scoped BigOperators Classical
noncomputable section

theorem line_swap (p q : Plane) : line p q = line q p := by
  have h (a b : Plane) : line a b ⊆ line b a := by
    rintro x ⟨t,rfl⟩
    exact ⟨1-t,by apply Prod.ext <;> dsimp [mix] <;> ring⟩
  exact Set.Subset.antisymm (h _ _) (h _ _)

variable {A : Type*} [Fintype A] {Q U : Option A → Set Plane}
variable (w : Raw Q)
def support (d : Occurrence w.n w.s) := line (w.data.start d) (w.data.finish d)

theorem run_line {d e : Occurrence w.n w.s} {k : ℕ}
    (r : Run w.data (trueCorner (Q d.1)) d e k) :
    line (w.data.start d) (w.data.finish e) = support w d := by
  obtain ⟨c,hc,hx,hy,_,_⟩ := LeafTrueRunSegments.trueRun_chord w.data w.vertices w.size
    w.distinct w.boundary w.intersections w.exactParams w.vertex_mem _ r rfl
  have h : w.data.finish e = mix (w.data.start d) (w.data.finish d) c := by
    apply Prod.ext <;> dsimp [mix] <;> linarith
  rw [h,line_scaled _ _ _ hc.ne']; rfl

abbrev Pieces (w : Raw Q) := RealEdges w.edges (Option.some : A → Option A)

def total (m : Set Plane → ZMod 2) := ∑ x : Pieces w,
  m (line ((piecesOnly w.edges).p x) ((piecesOnly w.edges).q x))

variable (C : Finset Plane)
variable (ext : ∀ d : Occurrence w.n w.s, d.1 = none →
  trueCorner (Q d.1) (w.data.start d) → w.data.start d ∈ C)
local notation "K" => augmented w.data C
local notation "H" => Retained w.data K
local notation "hits" => augmentedHits w C ext

/-- Only exterior starts and real non-corners are read. -/
def boundary (m : Set Plane → ZMod 2) :=
  ∑ a : H, if a.val.1 ≠ none ∧ trueCorner (Q a.val.1) (w.data.start a.val) then 0
    else m (support w a.val)

include ext in
theorem count_boundary (m : Set Plane → ZMod 2) : total w m = boundary w C m := by
  classical
  let key : Plane → Plane := id
  let W := fun p q : Plane => m (line p q)
  let good (a : H) := a.val.1 ≠ none ∧ trueCorner (Q a.val.1) (w.data.start a.val)
  let val (a : H) := m (support w a.val)
  have keepAll (d : Occurrence w.n w.s) (ht : trueCorner (Q d.1) (w.data.start d)) :
      K (w.data.start d) := by
    by_cases he : d.1=none
    · exact Or.inl (Or.inl (ext d he ht))
    · exact augmented_true w.data C d he ht
  have wt (a : H) : intervalWeight w.data K hits key W a = val a :=
    congrArg m (run_line w (LeafSynchronizedStops.retained_true_run w.data K hits a
      (fun d _ ht => keepAll d ht)))
  have cancel : (∑ a : H, val a) = 0 := by
    apply Finset.sum_involution (fun a _ => kernelTwin w.data K hits a)
    · intro a _
      have he := reverse_weight w.data K hits (augmented_degree_two w.data C) key W
        (fun p q => congrArg m (line_swap p q)) a
      rw [wt,wt] at he
      rw [he,← two_mul,show (2 : ZMod 2) = 0 by decide,zero_mul]
    · intro a _ _ h
      exact kernelTwin_other w.data K hits a (congrArg (fun x : H => x.val.1) h)
    · intros; exact Finset.mem_univ _
    · intro a _; exact kernelTwin_involutive w.data K hits (augmented_degree_two w.data C) a
  have htotal : total w m = ∑ a : H, if good a then val a else 0 := by
    rw [total,LeafBoundaryRawReadout.edge_sum w.data w.edges (fun _ => rfl) (fun _ => rfl)
      (fun _ => rfl) W]
    let e := trueStartEquiv w.data K (fun d _ ht => keepAll d ht)
    change (∑ c : RealTrue w.data, W _ _) = _
    have h (c : RealTrue w.data) :
        W (w.data.start c.val.val) (w.data.start (nextTrue w.data c.val).val) = val (e c).val := by
      rw [nextTrue_point]
      exact congrArg m (run_line w (trueRun_spec w.data c.val).1)
    simp_rw [h]
    rw [e.sum_comp (fun a => val a.val)]
    rw [← Finset.sum_subtype (Finset.univ.filter good) (fun x => by simp [good]) val,Finset.sum_filter]
  have split : total w m + boundary w C m = 0 := by
    rw [htotal,boundary,← Finset.sum_add_distrib]
    convert cancel using 1
    apply Finset.sum_congr rfl
    intro a _
    change (if good a then val a else 0)+(if good a then 0 else val a)=_
    by_cases h : good a <;> simp only [h,if_true,if_false,add_zero,zero_add]
  have neg (x : ZMod 2) : -x=x := by fin_cases x <;> decide
  exact (eq_neg_of_add_eq_zero_left split).trans (neg _)

theorem total_congr (t : Raw Q) (s : Raw U) (f : A → RigidMotion)
    (hf : ∀ i, (f i).toEquiv '' Q (some i) = U (some i))
    (m n : Set Plane → ZMod 2) (hm : ∀ i L, n ((f i).toEquiv '' L) = m L) :
    total t m = total s n := by
  let T := piecesOnly t.edges
  let S := piecesOnly s.edges
  let e := congrEquiv T S f hf
  apply Fintype.sum_equiv e
  intro x
  have he := (matchFun_spec T S f hf x).2
  change sameEnds ((f (T.owner x)).toEquiv (T.p x)) ((f (T.owner x)).toEquiv (T.q x))
    (S.p (e x)) (S.q (e x)) at he
  change m (line (T.p x) (T.q x)) = n (line (S.p (e x)) (S.q (e x)))
  rw [← hm (T.owner x), line_image]
  rcases he with ⟨h,k⟩ | ⟨h,k⟩
  · exact congrArg n (congrArg₂ line h k)
  · exact congrArg n ((congrArg₂ line h k).trans (line_swap _ _))

end
end PolygonDissection.LeafAffineLineParity
#print axioms PolygonDissection.LeafAffineLineParity.count_boundary
#print axioms PolygonDissection.LeafAffineLineParity.total_congr
