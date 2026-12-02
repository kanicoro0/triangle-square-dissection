import PolygonDissection.ExteriorHeavyParts.S1P1L12FlatChunk0
import PolygonDissection.ExteriorHeavyParts.S1P1L12FlatChunk12
import PolygonDissection.ExteriorHeavyParts.S1P1L12FlatChunk24
import PolygonDissection.ExteriorHeavyParts.S1P1L12FlatChunk36
import PolygonDissection.ExteriorHeavyParts.S1P1L12FlatChunk48
import PolygonDissection.ExteriorHeavyParts.S1P1L12FlatChunk60
import PolygonDissection.ExteriorHeavyParts.S1P1L12FlatChunk72
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS1P1L12.Flat
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def census : List (List Block) := Chunk0.rows ++ Chunk12.rows ++ Chunk24.rows ++ Chunk36.rows ++ Chunk48.rows ++ Chunk60.rows ++ Chunk72.rows ++ []
end PolygonDissection.ExteriorPortWords.Search.HeavyS1P1L12.Flat
