import PolygonDissection.ExteriorOrbitParts.Gate1Data
namespace PolygonDissection.ExteriorPortWords.Search.Gate1At24
set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem hit24 : layoutGate 1 24 (Gate1Data.rows[24]!)=true := by decide +kernel
theorem hit25 : layoutGate 1 25 (Gate1Data.rows[25]!)=true := by decide +kernel
end PolygonDissection.ExteriorPortWords.Search.Gate1At24
