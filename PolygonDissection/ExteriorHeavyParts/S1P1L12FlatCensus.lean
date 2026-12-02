import PolygonDissection.ExteriorHeavyParts.S1P1L12FlatTables
import PolygonDissection.ExteriorMaskCertificate
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS1P1L12.Flat
set_option maxHeartbeats 0
set_option maxRecDepth 100000
theorem covered : WeightMasks.coversCheck record.model census=true := by decide +kernel
end PolygonDissection.ExteriorPortWords.Search.HeavyS1P1L12.Flat
