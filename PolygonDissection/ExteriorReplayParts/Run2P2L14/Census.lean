import PolygonDissection.ExteriorReplayParts.Run2P2L14.Tables
import PolygonDissection.ExteriorMaskCertificate
namespace PolygonDissection.ExteriorPortWords.Search.Run2P2L14
set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem covered : WeightMasks.coversCheck record.model census=true := by decide +kernel
end PolygonDissection.ExteriorPortWords.Search.Run2P2L14
