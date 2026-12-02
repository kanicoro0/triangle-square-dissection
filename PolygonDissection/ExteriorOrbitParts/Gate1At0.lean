import PolygonDissection.ExteriorOrbitParts.Gate1Data
namespace PolygonDissection.ExteriorPortWords.Search.Gate1At0
set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem hit0 : layoutGate 1 0 (Gate1Data.rows[0]!)=true := by decide +kernel
theorem hit1 : layoutGate 1 1 (Gate1Data.rows[1]!)=true := by decide +kernel
theorem hit2 : layoutGate 1 2 (Gate1Data.rows[2]!)=true := by decide +kernel
theorem hit3 : layoutGate 1 3 (Gate1Data.rows[3]!)=true := by decide +kernel
end PolygonDissection.ExteriorPortWords.Search.Gate1At0
