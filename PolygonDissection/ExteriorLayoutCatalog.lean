import PolygonDissection.ExteriorLayoutSections
import PolygonDissection.ExteriorKernelFamily

namespace PolygonDissection.ExteriorPortWords.Search

/-- Each generator section can be compared once against explicit model
literals. The ordered list then supplies every original lookup in a row. -/
theorem modelList_of_sections {p : ProfileIndex} {rows : List (List Model)}
    (size : (layoutSections p).length=rows.length)
    (same : ∀ i : Fin rows.length, (layoutSections p)[i.val]?=some rows[i]) :
    modelList p=rows.flatten := by
  rw [← flatten_layoutSections]
  congr 1
  apply List.ext_getElem size
  intro i h₁ h₂
  exact Option.some.inj ((List.getElem?_eq_getElem h₁).symm.trans (same ⟨i,h₂⟩))

theorem lookup_of_catalog {n i k p rows m} (idx : (recorded n)[i]?=some p)
    (catalog : modelList p=rows) (hit : rows[k]?=some m) : lookup n i k=some m := by
  simpa [lookup,idx,catalog] using hit

end PolygonDissection.ExteriorPortWords.Search
#print axioms PolygonDissection.ExteriorPortWords.Search.lookup_of_catalog
