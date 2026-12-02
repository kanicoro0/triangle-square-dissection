import PolygonDissection.ExteriorFirstTransport

namespace PolygonDissection.ExteriorPortWords.Search.CoverBook
open private first_step from PolygonDissection.ExteriorCoverFibers

/-- An unordered search can reuse the already verified actual first catalog. -/
theorem root_of_first {m} {pool : List Block}
    (listed : ∀ c, blockAt m c.bits=some c →
      possible m.leaves.length (fullMask m.vertices.size) [] c=true → c∈pool)
    (closed : ∀ c∈pool, AtBlocks m [c]) : AtBlocks m [] := by
  intro bs co _
  obtain ⟨_,c,_,ad,choice,rest⟩ := first_step co
  exact closed c (listed c ad choice) bs co rest.prior_subset

end PolygonDissection.ExteriorPortWords.Search.CoverBook
#print axioms PolygonDissection.ExteriorPortWords.Search.CoverBook.root_of_first
