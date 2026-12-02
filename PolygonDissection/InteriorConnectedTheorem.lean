import PolygonDissection.DissectionTheorem
import PolygonDissection.InteriorScopeJordan
import PolygonDissection.InteriorScopeNormalization

/-! Scope extension of the published simple-polygon theorem. -/
namespace PolygonDissection.InteriorConnectedTheorem
open ProblemStatement

theorem normalized : NormalizedGoal InteriorConnectedPolygon :=
  fun h => DissectionTheorem.normalized (InteriorScope.reduce_normalized h)

theorem arbitraryScale : interiorConnectedGoal :=
  InteriorScope.general_of_normalized normalized

theorem equalArea : ProblemArea.measureGeneralGoal InteriorConnectedPolygon :=
  (ProblemArea.generalGoal_iff_measureGeneralGoal _).mp arbitraryScale

end PolygonDissection.InteriorConnectedTheorem
#print axioms PolygonDissection.InteriorConnectedTheorem.normalized
#print axioms PolygonDissection.InteriorConnectedTheorem.arbitraryScale
#print axioms PolygonDissection.InteriorConnectedTheorem.equalArea
