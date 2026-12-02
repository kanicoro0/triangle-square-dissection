import PolygonDissection.ExteriorReplayParts.Run1P17L2.Tables
import PolygonDissection.ExteriorMaskCertificate
namespace PolygonDissection.ExteriorPortWords.Search.Run1P17L2
set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem covered : WeightMasks.coversCheck record.model census=true := by decide +kernel
end PolygonDissection.ExteriorPortWords.Search.Run1P17L2
