import PolygonDissection.ExteriorOrbitParts.Gate1Data
namespace PolygonDissection.ExteriorPortWords.Search.Gate1At4
set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem hit4 : layoutGate 1 4 (Gate1Data.rows[4]!)=true := by decide +kernel
theorem hit5 : layoutGate 1 5 (Gate1Data.rows[5]!)=true := by decide +kernel
theorem hit6 : layoutGate 1 6 (Gate1Data.rows[6]!)=true := by decide +kernel
theorem hit7 : layoutGate 1 7 (Gate1Data.rows[7]!)=true := by decide +kernel
end PolygonDissection.ExteriorPortWords.Search.Gate1At4
