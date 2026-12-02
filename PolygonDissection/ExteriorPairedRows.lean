import PolygonDissection.ExteriorRows
import PolygonDissection.ExteriorMatchingOrder

namespace PolygonDissection.ExteriorPortWords.Search

/-- Sum actual lengths by their original directed leaf indices. A matching
only regroups the same terms; its order and its reversal bits are irrelevant
to the metric, but the mate has to preserve this particular length. -/
theorem metric_of_leaf_rows (m : Model) (ps : List Pick) (a : ℝ) (len : Nat → ℝ)
    (full : (ps.flatMap Pick.ends).Perm (List.range m.leaves.length))
    (mate : ∀ p∈ps, len p.second=len p.first)
    (pos : ∀ j<m.leaves.length, 0<len j) (lo : 3/2<a) (hi : a<2)
    (bounds : ∀ j<m.leaves.length, m.leaves[j]!.row<7+m.groups)
    (rows : ∀ r<7+m.groups, ((List.range m.leaves.length).map
      (fun j => (inc r m.leaves[j]!:ℝ)*len j)).sum=demand a r) : Metric m ps := by
  have mem {p : Pick} (hp : p∈ps) {j : Nat} (hj : j∈p.ends) : j<m.leaves.length :=
    List.mem_range.mp (full.mem_iff.mp (List.mem_flatMap.mpr ⟨p,hp,hj⟩))
  have i {p : Pick} (h : p∈ps) := mem h (j:=p.first) (by simp [Pick.ends])
  have j {p : Pick} (h : p∈ps) := mem h (j:=p.second) (by simp [Pick.ends])
  apply metric_of_rows m ps a (fun p => len p.first) lo hi (fun _ hp => pos _ (i hp)) _
    (fun _ hp => ⟨bounds _ (i hp),bounds _ (j hp)⟩)
  intro r hr
  rw [← rows r hr,← (full.map _).sum_eq]
  clear full rows mem i j
  induction ps with
  | nil => rfl
  | cons p ps ih =>
    have eq := mate p (by simp)
    have rest := ih (fun z hz => mate z (by simp [hz]))
    simp only [List.map_cons,List.sum_cons,List.flatMap_cons,List.map_append,List.sum_append,
      Pick.ends,List.map_nil,List.sum_nil,add_zero,rowCoef,Int.cast_add,add_mul,eq] at *
    rw [rest]

end PolygonDissection.ExteriorPortWords.Search
#print axioms PolygonDissection.ExteriorPortWords.Search.metric_of_leaf_rows
