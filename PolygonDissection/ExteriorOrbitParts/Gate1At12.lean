import PolygonDissection.ExteriorOrbitParts.Gate1Data
namespace PolygonDissection.ExteriorPortWords.Search.Gate1At12
set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem hit12 : layoutGate 1 12 (Gate1Data.rows[12]!)=true := by decide +kernel
theorem hit13 : layoutGate 1 13 (Gate1Data.rows[13]!)=true := by decide +kernel
theorem hit14 : layoutGate 1 14 (Gate1Data.rows[14]!)=true := by decide +kernel
theorem hit15 : layoutGate 1 15 (Gate1Data.rows[15]!)=true := by decide +kernel
end PolygonDissection.ExteriorPortWords.Search.Gate1At12
