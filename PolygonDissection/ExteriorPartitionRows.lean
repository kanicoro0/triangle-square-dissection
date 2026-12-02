import PolygonDissection.ExteriorCoverRoutes

namespace PolygonDissection.ExteriorPortWords.Search

/-- A list of transported refutations can be checked against any independent
original census. No ordering of the production of the proofs is assumed. -/
theorem RejectedPartition.rejects_of_rows (p : List (RejectedPartition m)) {rows}
    (eq : p.map RejectedPartition.blocks=rows) : OddDual.Rejects m rows := by
  rintro bs h
  obtain ⟨q,_,rfl⟩ := List.mem_map.mp (eq ▸ h : bs∈p.map RejectedPartition.blocks)
  exact q.rejects

end PolygonDissection.ExteriorPortWords.Search
#print axioms PolygonDissection.ExteriorPortWords.Search.RejectedPartition.rejects_of_rows
