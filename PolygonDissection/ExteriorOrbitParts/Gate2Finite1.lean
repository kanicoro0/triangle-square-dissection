import PolygonDissection.ExteriorOrbitParts.Gate2FiniteData
namespace PolygonDissection.ExteriorPortWords.Search.Gate2Finite1
set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem hit1 : finiteLayoutGate 2 1 (Gate2FiniteData.rows[1]!)=true := by decide +kernel
end PolygonDissection.ExteriorPortWords.Search.Gate2Finite1
