import PolygonDissection.ExteriorOrbitParts.Gate1Data
namespace PolygonDissection.ExteriorPortWords.Search.Gate1At20
set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem hit20 : layoutGate 1 20 (Gate1Data.rows[20]!)=true := by decide +kernel
theorem hit21 : layoutGate 1 21 (Gate1Data.rows[21]!)=true := by decide +kernel
theorem hit22 : layoutGate 1 22 (Gate1Data.rows[22]!)=true := by decide +kernel
theorem hit23 : layoutGate 1 23 (Gate1Data.rows[23]!)=true := by decide +kernel
end PolygonDissection.ExteriorPortWords.Search.Gate1At20
