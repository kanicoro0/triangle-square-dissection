import PolygonDissection.ExteriorOrbitParts.Gate1Data
namespace PolygonDissection.ExteriorPortWords.Search.Gate1At8
set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem hit8 : layoutGate 1 8 (Gate1Data.rows[8]!)=true := by decide +kernel
theorem hit9 : layoutGate 1 9 (Gate1Data.rows[9]!)=true := by decide +kernel
theorem hit10 : layoutGate 1 10 (Gate1Data.rows[10]!)=true := by decide +kernel
theorem hit11 : layoutGate 1 11 (Gate1Data.rows[11]!)=true := by decide +kernel
end PolygonDissection.ExteriorPortWords.Search.Gate1At8
