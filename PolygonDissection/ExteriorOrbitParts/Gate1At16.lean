import PolygonDissection.ExteriorOrbitParts.Gate1Data
namespace PolygonDissection.ExteriorPortWords.Search.Gate1At16
set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem hit16 : layoutGate 1 16 (Gate1Data.rows[16]!)=true := by decide +kernel
theorem hit17 : layoutGate 1 17 (Gate1Data.rows[17]!)=true := by decide +kernel
theorem hit18 : layoutGate 1 18 (Gate1Data.rows[18]!)=true := by decide +kernel
theorem hit19 : layoutGate 1 19 (Gate1Data.rows[19]!)=true := by decide +kernel
end PolygonDissection.ExteriorPortWords.Search.Gate1At16
