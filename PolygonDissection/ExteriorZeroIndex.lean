import PolygonDissection.ExteriorZeroRegistry
import PolygonDissection.ExteriorZeroClosure

namespace PolygonDissection.ExteriorPortWords.Search
open Set ProblemStatement CommonEdgeOwners LeafRawPlacement LeafRawTargetProfile
open LeafRigidOrientation ExteriorChordWinding LeafSingleFlatLine
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 100000

/-- A finite range check on proof-carrying keys suffices for all actual
zero-pass lookups; out-of-range profiles cannot produce a model. -/
theorem zero_index_of_cover {extra : List Nat}
    (cover : (List.range (recorded 0).length).all (fun i =>
      (keysOf Registry.zeroChecked).contains (i,0) || extra.contains i)=true)
    (rest : ∀ i∈extra, ∀ m, lookup 0 i 0=some m → ∀ b∈bansFor m, ¬Candidate m b)
    (i m) (h : lookup 0 i 0=some m) (b) (hb : b∈bansFor m) : ¬Candidate m b := by
  have bound : i<(recorded 0).length := by
    by_contra! bad
    simp [lookup,List.getElem?_eq_none_iff.mpr bad] at h
  rcases Bool.or_eq_true_iff.mp (List.all_eq_true.mp cover i (List.mem_range.mpr bound)) with ok|ok
  · exact lookup_excluded (List.contains_iff_mem.mp ok) h hb
  · exact rest i (List.contains_iff_mem.mp ok) m h b hb

end
end PolygonDissection.ExteriorPortWords.Search
#print axioms PolygonDissection.ExteriorPortWords.Search.zero_index_of_cover
