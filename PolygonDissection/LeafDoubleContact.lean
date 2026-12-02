import PolygonDissection.LeafTrueCornerTurn
import PolygonDissection.LeafRawStopsProfile

/-! Two fully matched arms in reverse boundary order consume the whole
angular fiber. The test refers to the actual two genuine neighbouring
chords. Arbitrarily many collinear raw subdivisions are allowed. -/
namespace PolygonDissection.LeafDoubleContact
open Set ProblemStatement LeafRawPlacement LeafCornerOccurrences LeafAngleSupply
open LeafTrueRuns LeafTruePermutation RigidRayAction DirectedAngle
open CellAngularFiber CellAngleAccounting
open scoped BigOperators
noncomputable section

variable {A : Type*} [Fintype A] {Q : Option A → Set Plane} (w : Raw Q)

abbrev prev (a : Corner w.data) := (truePerm w.data).symm a

theorem read (a : Corner w.data) : rawAngle w.data a.val =
    turn (displacement (w.edges.q a) (w.edges.p a))
      (displacement (w.edges.p (prev w a)) (w.edges.p a)) := by
  have h := LeafLengthMoment.corner_turn w (prev w a)
  have hn : nextTrue w.data (prev w a) = a := (truePerm w.data).apply_symm_apply a
  simpa only [hn] using h

theorem only_two
    (hc : ∀ i, IsClosed (Q i)) (hr : ∀ i, closure (interior (Q i)) = Q i)
    (dis : Pairwise (fun i j => Disjoint (interior (Q i)) (interior (Q j))))
    (a b : Corner w.data) (ne : a ≠ b) (site : w.edges.p a = w.edges.p b)
    (outward : w.edges.q a = w.edges.p (prev w b))
    (inward : w.edges.p (prev w a) = w.edges.q b)
    (d : Fiber w.data (w.edges.p a)) : d.val = a.val ∨ d.val = b.val := by
  classical
  let p := w.edges.p a
  let i : Fiber w.data p := ⟨a.val,rfl⟩
  let j : Fiber w.data p := ⟨b.val,site.symm⟩
  let angle := sectorAngle w.data p
  have i_ne_j : i ≠ j := fun h => ne (Subtype.ext (congrArg (fun z : Fiber w.data p => z.val) h))
  have ai : angle i = rawAngle w.data a.val := (LeafAngleDemand.angle_on_fiber w.data p i).symm
  have aj : angle j = rawAngle w.data b.val := (LeafAngleDemand.angle_on_fiber w.data p j).symm
  have pos (x : Fiber w.data p) : 0 < angle x := w.sector_positive hc hr dis p x
  let u := displacement (w.edges.q a) p
  let v := displacement (w.edges.p (prev w a)) p
  have first : angle i = turn u v := ai.trans (read w a)
  have second : angle j = turn v u := by rw [aj,read,← inward,← outward,← site]
  have distinct : Complex.arg u ≠ Complex.arg v := fun h =>
    (ne_of_gt (pos i)) (first.trans ((turn_zero_iff u v).mpr h))
  have pair : angle i + angle j = 2 * Real.pi := by rw [first,second,turn_complement u v distinct]
  by_cases di : d = i
  · exact Or.inl (congrArg (fun z : Fiber w.data p => z.val) di)
  by_cases dj : d = j
  · exact Or.inr (congrArg (fun z : Fiber w.data p => z.val) dj)
  exfalso
  letI : Fintype (Fiber w.data p) := Fintype.ofFinite _
  have lower : (∑ k ∈ ({d,i,j} : Finset (Fiber w.data p)), angle k) ≤ ∑ k, angle k :=
    Finset.sum_le_sum_of_subset_of_nonneg (Finset.subset_univ _) (fun k _ _ => (pos k).le)
  have total : ∑ k, angle k = 2*Real.pi := w.sector_sum hc hr dis p (w.start_mem_vertices a.val)
  rw [total] at lower
  simp [di,dj,i_ne_j] at lower
  linarith [pos d]

end
end PolygonDissection.LeafDoubleContact
#print axioms PolygonDissection.LeafDoubleContact.only_two
