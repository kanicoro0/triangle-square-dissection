import PolygonDissection.ExteriorOrbitParts.Index620cb553e823Final

/-! The square and the equilateral triangle require more than three closed
simple polygonal pieces, allowing arbitrary rigid motions for each piece. -/
namespace PolygonDissection.DissectionTheorem

open ProblemStatement

/-- A unit square and its equal-area equilateral triangle. -/
theorem normalized : simpleGoal :=
  PolygonDissection.ExteriorPortWords.Search.Index620cb553e823Final.original.1

/-- Arbitrary positive equal-area side lengths and arbitrary rigid placements. -/
theorem arbitraryScale : generalSimpleGoal :=
  PolygonDissection.ExteriorPortWords.Search.Index620cb553e823Final.original.2.1

/-- Equality of the areas of the placed regions, using Lebesgue measure. -/
theorem equalArea : ProblemArea.measureGeneralGoal SimplePolygon :=
  PolygonDissection.ExteriorPortWords.Search.Index620cb553e823Final.original.2.2

end PolygonDissection.DissectionTheorem

#print axioms PolygonDissection.DissectionTheorem.normalized
#print axioms PolygonDissection.DissectionTheorem.arbitraryScale
#print axioms PolygonDissection.DissectionTheorem.equalArea
