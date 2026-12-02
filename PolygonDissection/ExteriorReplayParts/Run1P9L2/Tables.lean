import PolygonDissection.ExteriorHeavyParts.S1P9L2C0To15
import PolygonDissection.ExteriorHeavyParts.S1P9L2C16To31
import PolygonDissection.ExteriorHeavyParts.S1P9L2C32To47
import PolygonDissection.ExteriorHeavyParts.S1P9L2C48To63
import PolygonDissection.ExteriorHeavyParts.S1P9L2C64To79
import PolygonDissection.ExteriorHeavyParts.S1P9L2C80To95
import PolygonDissection.ExteriorHeavyParts.S1P9L2C96To100
import PolygonDissection.ExteriorReplayParts.Run1P9L2.Data
namespace PolygonDissection.ExteriorPortWords.Search.Run1P9L2
def census : List (List Block) := HeavyS1P9L2.C0To15.covers ++ HeavyS1P9L2.C16To31.covers ++ HeavyS1P9L2.C32To47.covers ++ HeavyS1P9L2.C48To63.covers ++ HeavyS1P9L2.C64To79.covers ++ HeavyS1P9L2.C80To95.covers ++ HeavyS1P9L2.C96To100.covers ++ []
end PolygonDissection.ExteriorPortWords.Search.Run1P9L2
