import PolygonDissection

open PolygonDissection ProblemStatement

example : simpleGoal := DissectionTheorem.normalized
example : generalSimpleGoal := DissectionTheorem.arbitraryScale
example : ProblemArea.measureGeneralGoal SimplePolygon := DissectionTheorem.equalArea

example : NormalizedGoal InteriorConnectedPolygon := InteriorConnectedTheorem.normalized
example : interiorConnectedGoal := InteriorConnectedTheorem.arbitraryScale
example : ProblemArea.measureGeneralGoal InteriorConnectedPolygon := InteriorConnectedTheorem.equalArea

example {T S : Set Plane} (rt : InteriorScope.core T = T) (rs : InteriorScope.core S = S) (n : ℕ) :
    CommonDissection PolygonalSet T S n ↔ SharedBoundaryDissection RegularPolygonalSet T S n :=
  InteriorScope.regularize_disconnected rt rs n

#print axioms DissectionTheorem.normalized
#print axioms DissectionTheorem.arbitraryScale
#print axioms DissectionTheorem.equalArea
#print axioms InteriorConnectedTheorem.normalized
#print axioms InteriorConnectedTheorem.arbitraryScale
#print axioms InteriorConnectedTheorem.equalArea
#print axioms InteriorScope.regularize_disconnected
