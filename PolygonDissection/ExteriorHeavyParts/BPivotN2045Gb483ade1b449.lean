import PolygonDissection.ExteriorFamilyAction
import PolygonDissection.ExteriorHeavyParts.BData
import PolygonDissection.ExteriorHeavyParts.BPivotN1194G526a5ccbe75dCut
import PolygonDissection.ExteriorHeavyParts.BPivotN1254Geb491f4d464dCut
import PolygonDissection.ExteriorHeavyParts.BPivotN1286Gce90766a47f6
import PolygonDissection.ExteriorHeavyParts.BPivotN1315Gb20170071d68Cut
import PolygonDissection.ExteriorHeavyParts.GBAction1
import PolygonDissection.ExteriorHeavyParts.GBAction16
import PolygonDissection.ExteriorHeavyParts.GBAction2
import PolygonDissection.ExteriorHeavyParts.GBAction4
import PolygonDissection.ExteriorHeavyParts.GBAction8
namespace PolygonDissection.ExteriorPortWords.Search.HeavyB.Pivots
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def prior2045 : List Block := [⟨1154,1,2883⟩,⟨16384,2,12288⟩,⟨108893,1,177907⟩]
private def next2045 : List Block := [⟨4640,1,3504⟩,⟨135712,1,167344⟩]
theorem p2045 : CoverBook.AtBlocks record.model prior2045 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2045) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GBAction4.act GBAction16.act) (prior:=⟨4640,1,3504⟩::prior2045) (dest:=prior1275) (by decide +kernel) p1275),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp GBAction1.act GBAction8.act) GBAction16.act) (prior:=⟨135712,1,167344⟩::prior2045) (dest:=prior1305) (by decide +kernel) p1305),(by simp)⟩)⟩)
def prior2048 : List Block := [⟨1154,1,2883⟩,⟨18717,1,14067⟩,⟨65536,2,98304⟩]
private def next2048 : List Block := [⟨4640,1,3504⟩,⟨176736,1,114096⟩]
theorem p2048 : CoverBook.AtBlocks record.model prior2048 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2048) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GBAction4.act GBAction16.act) (prior:=⟨4640,1,3504⟩::prior2048) (dest:=prior1278) (by decide +kernel) p1278),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨176736,1,114096⟩::prior2048) (dest:=prior1306) (by decide +kernel) p1306),(by simp)⟩)⟩)
def prior2049 : List Block := [⟨1154,1,2883⟩,⟨18717,1,14067⟩,⟨106560,2,176128⟩]
private def next2049 : List Block := [⟨4640,1,3504⟩,⟨135712,1,167344⟩]
theorem p2049 : CoverBook.AtBlocks record.model prior2049 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2049) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GBAction4.act GBAction16.act) (prior:=⟨4640,1,3504⟩::prior2049) (dest:=prior1279) (by decide +kernel) p1279),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction1.act (prior:=⟨135712,1,167344⟩::prior2049) (dest:=prior1307) (by decide +kernel) p1307),(by simp)⟩)⟩)
def prior2050 : List Block := [⟨1154,1,2883⟩,⟨18717,1,14067⟩,⟨237632,2,12288⟩]
private def next2050 : List Block := [⟨4640,1,3504⟩]
theorem p2050 : CoverBook.AtBlocks record.model prior2050 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2050) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GBAction4.act GBAction16.act) (prior:=⟨4640,1,3504⟩::prior2050) (dest:=prior1280) (by decide +kernel) p1280),(by simp)⟩)
def prior2051 : List Block := [⟨1154,1,2883⟩,⟨24584,2,208908⟩,⟨67925,1,124671⟩]
private def next2051 : List Block := [⟨4640,1,3504⟩,⟨168480,1,187824⟩]
theorem p2051 : CoverBook.AtBlocks record.model prior2051 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2051) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GBAction4.act GBAction16.act) (prior:=⟨4640,1,3504⟩::prior2051) (dest:=prior1281) (by decide +kernel) p1281),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨168480,1,187824⟩::prior2051) (dest:=prior1311) (by decide +kernel) p1311),(by simp)⟩)⟩)
def prior2052 : List Block := [⟨1154,1,2883⟩,⟨24584,2,208908⟩,⟨100661,1,120527⟩]
private def next2052 : List Block := [⟨135744,1,191872⟩]
theorem p2052 : CoverBook.AtBlocks record.model prior2052 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 6)) (next:=next2052) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction1.act (prior:=⟨135744,1,191872⟩::prior2052) (dest:=prior1312) (by decide +kernel) p1312),(by simp)⟩)
def prior2054 : List Block := [⟨1154,1,2883⟩,⟨26941,1,210627⟩,⟨98304,2,118784⟩]
private def next2054 : List Block := [⟨135744,1,191872⟩]
theorem p2054 : CoverBook.AtBlocks record.model prior2054 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 6)) (next:=next2054) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction1.act (prior:=⟨135744,1,191872⟩::prior2054) (dest:=prior1313) (by decide +kernel) p1313),(by simp)⟩)
def prior2055 : List Block := [⟨1154,1,2883⟩,⟨65536,2,98304⟩,⟨158045,1,120563⟩]
private def next2055 : List Block := [⟨4640,1,3504⟩,⟨37408,1,23984⟩]
theorem p2055 : CoverBook.AtBlocks record.model prior2055 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2055) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GBAction4.act GBAction16.act) (prior:=⟨4640,1,3504⟩::prior2055) (dest:=prior1283) (by decide +kernel) p1283),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp GBAction2.act GBAction8.act) GBAction16.act) (prior:=⟨37408,1,23984⟩::prior2055) (dest:=prior1308) (by decide +kernel) p1308),(by simp)⟩)⟩)
def prior2056 : List Block := [⟨1154,1,2883⟩,⟨65536,2,98304⟩,⟨190781,1,124611⟩]
private def next2056 : List Block := [⟨4672,1,28032⟩]
theorem p2056 : CoverBook.AtBlocks record.model prior2056 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 6)) (next:=next2056) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨4672,1,28032⟩::prior2056) (dest:=prior1294) (by decide +kernel) p1294),(by simp)⟩)
def prior2057 : List Block := [⟨1154,1,2883⟩,⟨65536,2,98304⟩,⟨190813,1,100083⟩]
private def next2057 : List Block := [⟨4640,1,3504⟩]
theorem p2057 : CoverBook.AtBlocks record.model prior2057 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2057) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GBAction4.act GBAction16.act) (prior:=⟨4640,1,3504⟩::prior2057) (dest:=prior1284) (by decide +kernel) p1284),(by simp)⟩)
def prior2058 : List Block := [⟨1154,1,2883⟩,⟨67869,1,100083⟩,⟨155712,2,118784⟩]
private def next2058 : List Block := [⟨4640,1,3504⟩,⟨37408,1,23984⟩]
theorem p2058 : CoverBook.AtBlocks record.model prior2058 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2058) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GBAction4.act GBAction16.act) (prior:=⟨4640,1,3504⟩::prior2058) (dest:=prior1285) (by decide +kernel) p1285),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp GBAction2.act GBAction8.act) GBAction16.act) (prior:=⟨37408,1,23984⟩::prior2058) (dest:=prior1309) (by decide +kernel) p1309),(by simp)⟩)⟩)
def prior2059 : List Block := [⟨1154,1,2883⟩,⟨67869,1,100083⟩,⟨188448,2,122928⟩]
private def next2059 : List Block := [⟨4672,1,28032⟩]
theorem p2059 : CoverBook.AtBlocks record.model prior2059 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 6)) (next:=next2059) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨4672,1,28032⟩::prior2059) (dest:=prior1295) (by decide +kernel) p1295),(by simp)⟩)
def prior2060 : List Block := [⟨1154,1,2883⟩,⟨67869,1,100083⟩,⟨188480,2,98304⟩]
private def next2060 : List Block := [⟨4640,1,3504⟩]
theorem p2060 : CoverBook.AtBlocks record.model prior2060 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2060) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GBAction4.act GBAction16.act) (prior:=⟨4640,1,3504⟩::prior2060) (dest:=prior1286) (by decide +kernel) p1286),(by simp)⟩)
def prior2061 : List Block := [⟨1154,1,2883⟩,⟨67925,1,124671⟩,⟨147456,2,176128⟩]
private def next2061 : List Block := [⟨4616,1,3468⟩,⟨40968,2,217100⟩,⟨45608,1,220604⟩]
theorem p2061 : CoverBook.AtBlocks record.model prior2061 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 3)) (next:=next2061) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨4616,1,3468⟩::prior2061) (dest:=prior1287) (by decide +kernel) p1287),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction2.act (prior:=⟨40968,2,217100⟩::prior2061) (dest:=prior1310) (by decide +kernel) p1310),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction2.act (prior:=⟨45608,1,220604⟩::prior2061) (dest:=prior1314) (by decide +kernel) p1314),(by simp)⟩)⟩)⟩)
def prior2062 : List Block := [⟨1154,1,2883⟩,⟨67925,1,124671⟩,⟨188424,2,122892⟩]
private def next2062 : List Block := [⟨4640,1,3504⟩]
theorem p2062 : CoverBook.AtBlocks record.model prior2062 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2062) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GBAction4.act GBAction16.act) (prior:=⟨4640,1,3504⟩::prior2062) (dest:=prior1288) (by decide +kernel) p1288),(by simp)⟩)
def prior2063 : List Block := [⟨1154,1,2883⟩,⟨81920,2,110592⟩,⟨166173,1,186099⟩]
private def next2063 : List Block := [⟨4640,1,3504⟩,⟨12896,1,224688⟩]
theorem p2063 : CoverBook.AtBlocks record.model prior2063 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2063) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GBAction4.act GBAction16.act) (prior:=⟨4640,1,3504⟩::prior2063) (dest:=prior1289) (by decide +kernel) p1289),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GBAction8.act GBAction16.act) (prior:=⟨12896,1,224688⟩::prior2063) (dest:=prior1303) (by decide +kernel) p1303),(by simp)⟩)⟩)
def prior2064 : List Block := [⟨1154,1,2883⟩,⟨81920,2,110592⟩,⟨174429,1,112371⟩]
private def next2064 : List Block := [⟨4640,1,3504⟩]
theorem p2064 : CoverBook.AtBlocks record.model prior2064 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2064) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GBAction4.act GBAction16.act) (prior:=⟨4640,1,3504⟩::prior2064) (dest:=prior1290) (by decide +kernel) p1290),(by simp)⟩)
def prior2065 : List Block := [⟨1154,1,2883⟩,⟨84253,1,112371⟩,⟨172096,2,110592⟩]
private def next2065 : List Block := [⟨4640,1,3504⟩]
theorem p2065 : CoverBook.AtBlocks record.model prior2065 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2065) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GBAction4.act GBAction16.act) (prior:=⟨4640,1,3504⟩::prior2065) (dest:=prior1291) (by decide +kernel) p1291),(by simp)⟩)
def prior2066 : List Block := [⟨1216,1,27456⟩,⟨2327,1,1788⟩,⟨65536,2,98304⟩]
private def next2066 : List Block := [⟨4616,1,3468⟩,⟨188424,2,122892⟩,⟨193064,1,126396⟩]
theorem p2066 : CoverBook.AtBlocks record.model prior2066 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 3)) (next:=next2066) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp GBAction4.act GBAction16.act) GBAction8.act) (prior:=⟨4616,1,3468⟩::prior2066) (dest:=prior1225) (by decide +kernel) p1225),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨188424,2,122892⟩::prior2066) (dest:=prior1318) (by decide +kernel) p1318),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨193064,1,126396⟩::prior2066) (dest:=prior1319) (by decide +kernel) p1319),(by simp)⟩)⟩)⟩)
def prior2067 : List Block := [⟨1216,1,27456⟩,⟨2327,1,1788⟩,⟨245760,2,221184⟩]
private def next2067 : List Block := [⟨4616,1,3468⟩,⟨8200,2,196620⟩,⟨12840,1,200124⟩]
theorem p2067 : CoverBook.AtBlocks record.model prior2067 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 3)) (next:=next2067) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp GBAction4.act GBAction16.act) GBAction8.act) (prior:=⟨4616,1,3468⟩::prior2067) (dest:=prior1227) (by decide +kernel) p1227),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨8200,2,196620⟩::prior2067) (dest:=prior1315) (by decide +kernel) p1315),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨12840,1,200124⟩::prior2067) (dest:=prior1317) (by decide +kernel) p1317),(by simp)⟩)⟩)⟩)
def prior2068 : List Block := [⟨1216,1,27456⟩,⟨8194,2,196611⟩,⟨18453,1,13887⟩]
private def next2068 : List Block := [⟨234280,1,220540⟩]
theorem p2068 : CoverBook.AtBlocks record.model prior2068 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 3)) (next:=next2068) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨234280,1,220540⟩::prior2068) (dest:=prior1321) (by decide +kernel) p1321),(by simp)⟩)
def prior2069 : List Block := [⟨1216,1,27456⟩,⟨18453,1,13887⟩,⟨65536,2,98304⟩]
private def next2069 : List Block := [⟨176938,1,122239⟩]
theorem p2069 : CoverBook.AtBlocks record.model prior2069 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 1)) (next:=next2069) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨176938,1,122239⟩::prior2069) (dest:=prior1323) (by decide +kernel) p1323),(by simp)⟩)
def prior2070 : List Block := [⟨1858,1,25155⟩,⟨8200,2,196620⟩,⟨18453,1,13887⟩]
private def next2070 : List Block := [⟨233632,1,218224⟩]
theorem p2070 : CoverBook.AtBlocks record.model prior2070 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2070) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨233632,1,218224⟩::prior2070) (dest:=prior1326) (by decide +kernel) p1326),(by simp)⟩)
def prior2071 : List Block := [⟨1858,1,25155⟩,⟨18453,1,13887⟩,⟨65536,2,98304⟩]
private def next2071 : List Block := [⟨176296,1,119932⟩]
theorem p2071 : CoverBook.AtBlocks record.model prior2071 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 3)) (next:=next2071) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨176296,1,119932⟩::prior2071) (dest:=prior1327) (by decide +kernel) p1327),(by simp)⟩)
end PolygonDissection.ExteriorPortWords.Search.HeavyB.Pivots
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyB.Pivots.p2071
