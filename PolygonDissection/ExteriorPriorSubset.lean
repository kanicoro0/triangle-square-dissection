import PolygonDissection.ExteriorFamilyPivot

namespace PolygonDissection.ExteriorPortWords.Search.CoverBook

/-- Reordering the required original blocks needs only inclusion. -/
theorem of_subset {m prior dest} (h : dest ⊆ prior) (closed : AtBlocks m dest) :
    AtBlocks m prior := fun bs co sub => closed bs co (fun {_} hd => sub (h hd))

end PolygonDissection.ExteriorPortWords.Search.CoverBook
#print axioms PolygonDissection.ExteriorPortWords.Search.CoverBook.of_subset
