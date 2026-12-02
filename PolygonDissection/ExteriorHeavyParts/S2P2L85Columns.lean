import PolygonDissection.ExteriorHeavyParts.S2P2L85ColumnsAt0
import PolygonDissection.ExteriorHeavyParts.S2P2L85ColumnsAt6
import PolygonDissection.ExteriorHeavyParts.S2P2L85ColumnsAt12
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS2P2L85.ColumnTable
open OddDual
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def table : Columns.Table record.model where
  cols := [(1,col1),(2,col2),(3,col3),(4,col4),(5,col5),(0,col0),(9,col9),(10,col10),(11,col11),(12,col12),(7,col7),(14,col14),(15,col15),(6,col6),(13,col13),(8,col8),(16,col16)]
  full := 130370302485407109521180524058200202307293977194619920040712988758680403184853549195737432063
  columns := by
    rw [←MarkTable.correct,show Columns.index MarkTable.table=[1,2,3,4,5,0,9,10,11,12,7,14,15,6,13,8,16] by decide +kernel]
    simp only [List.map_cons,List.map_nil,eq1,eq2,eq3,eq4,eq5,eq0,eq9,eq10,eq11,eq12,eq7,eq14,eq15,eq6,eq13,eq8,eq16]
  allPicks := by rw [←MarkTable.correct]; decide +kernel
end PolygonDissection.ExteriorPortWords.Search.HeavyS2P2L85.ColumnTable
