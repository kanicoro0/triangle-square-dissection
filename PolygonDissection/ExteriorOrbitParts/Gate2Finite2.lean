import PolygonDissection.ExteriorOrbitParts.Gate2FiniteData
namespace PolygonDissection.ExteriorPortWords.Search.Gate2Finite2
set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem hit2 : finiteLayoutGate 2 2 (Gate2FiniteData.rows[2]!)=true := by decide +kernel
end PolygonDissection.ExteriorPortWords.Search.Gate2Finite2
