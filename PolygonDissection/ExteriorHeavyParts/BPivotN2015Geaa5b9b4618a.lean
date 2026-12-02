import PolygonDissection.ExteriorFamilyAction
import PolygonDissection.ExteriorHeavyParts.BData
import PolygonDissection.ExteriorHeavyParts.BPivotN1194G526a5ccbe75dCut
import PolygonDissection.ExteriorHeavyParts.BPivotN1230G300575cc1db5
import PolygonDissection.ExteriorHeavyParts.BPivotN1254Geb491f4d464dCut
import PolygonDissection.ExteriorHeavyParts.BPivotN1286Gce90766a47f6
import PolygonDissection.ExteriorHeavyParts.GBAction1
import PolygonDissection.ExteriorHeavyParts.GBAction16
import PolygonDissection.ExteriorHeavyParts.GBAction2
import PolygonDissection.ExteriorHeavyParts.GBAction4
import PolygonDissection.ExteriorHeavyParts.GBAction8
namespace PolygonDissection.ExteriorPortWords.Search.HeavyB.Pivots
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def prior2015 : List Block := [⟨962,1,26883⟩,⟨67605,1,99903⟩,⟨188424,2,122892⟩]
private def next2015 : List Block := [⟨5152,1,3888⟩]
theorem p2015 : CoverBook.AtBlocks record.model prior2015 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2015) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GBAction8.act GBAction16.act) (prior:=⟨5152,1,3888⟩::prior2015) (dest:=prior1214) (by decide +kernel) p1214),(by simp)⟩)
def prior2016 : List Block := [⟨1154,1,2883⟩,⟨2333,1,1779⟩,⟨8224,2,196656⟩]
private def next2016 : List Block := [⟨4672,1,28032⟩,⟨217664,1,220544⟩,⟨234048,1,212352⟩,⟨250432,1,200064⟩]
theorem p2016 : CoverBook.AtBlocks record.model prior2016 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 6)) (next:=next2016) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨4672,1,28032⟩::prior2016) (dest:=prior1224) (by decide +kernel) p1224),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨217664,1,220544⟩::prior2016) (dest:=prior1230) (by decide +kernel) p1230),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction2.act (prior:=⟨234048,1,212352⟩::prior2016) (dest:=prior1230) (by decide +kernel) p1230),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨250432,1,200064⟩::prior2016) (dest:=prior1232) (by decide +kernel) p1232),(by simp)⟩)⟩)⟩)⟩)
def prior2017 : List Block := [⟨1154,1,2883⟩,⟨2333,1,1779⟩,⟨8256,2,221184⟩]
private def next2017 : List Block := [⟨4640,1,3504⟩,⟨86560,1,114096⟩,⟨102944,1,122288⟩,⟨152096,1,179632⟩,⟨168480,1,187824⟩,⟨250400,1,224688⟩]
theorem p2017 : CoverBook.AtBlocks record.model prior2017 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2017) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨4640,1,3504⟩::prior2017) (dest:=prior1215) (by decide +kernel) p1215),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨86560,1,114096⟩::prior2017) (dest:=prior1233) (by decide +kernel) p1233),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction2.act (prior:=⟨102944,1,122288⟩::prior2017) (dest:=prior1233) (by decide +kernel) p1233),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction1.act (prior:=⟨152096,1,179632⟩::prior2017) (dest:=prior1233) (by decide +kernel) p1233),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GBAction1.act GBAction2.act) (prior:=⟨168480,1,187824⟩::prior2017) (dest:=prior1233) (by decide +kernel) p1233),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨250400,1,224688⟩::prior2017) (dest:=prior1234) (by decide +kernel) p1234),(by simp)⟩)⟩)⟩)⟩)⟩)⟩)
def prior2018 : List Block := [⟨1154,1,2883⟩,⟨2333,1,1779⟩,⟨16384,2,12288⟩]
private def next2018 : List Block := [⟨4640,1,3504⟩,⟨8224,2,196656⟩,⟨70176,1,101808⟩,⟨111200,1,179632⟩,⟨135712,1,167344⟩,⟨176736,1,114096⟩,⟨242272,1,15792⟩]
theorem p2018 : CoverBook.AtBlocks record.model prior2018 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2018) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨4640,1,3504⟩::prior2018) (dest:=prior1216) (by decide +kernel) p1216),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨8224,2,196656⟩::prior2018) (dest:=prior1229) (by decide +kernel) p1229),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨70176,1,101808⟩::prior2018) (dest:=prior1237) (by decide +kernel) p1237),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨111200,1,179632⟩::prior2018) (dest:=prior1238) (by decide +kernel) p1238),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction1.act (prior:=⟨135712,1,167344⟩::prior2018) (dest:=prior1237) (by decide +kernel) p1237),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction1.act (prior:=⟨176736,1,114096⟩::prior2018) (dest:=prior1238) (by decide +kernel) p1238),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨242272,1,15792⟩::prior2018) (dest:=prior1240) (by decide +kernel) p1240),(by simp)⟩)⟩)⟩)⟩)⟩)⟩)⟩)
def prior2019 : List Block := [⟨1154,1,2883⟩,⟨2333,1,1779⟩,⟨24608,2,208944⟩]
private def next2019 : List Block := [⟨70208,1,126336⟩,⟨135744,1,191872⟩,⟨234048,1,212352⟩]
theorem p2019 : CoverBook.AtBlocks record.model prior2019 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 6)) (next:=next2019) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨70208,1,126336⟩::prior2019) (dest:=prior1244) (by decide +kernel) p1244),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction1.act (prior:=⟨135744,1,191872⟩::prior2019) (dest:=prior1244) (by decide +kernel) p1244),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨234048,1,212352⟩::prior2019) (dest:=prior1246) (by decide +kernel) p1246),(by simp)⟩)⟩)⟩)
def prior2020 : List Block := [⟨1154,1,2883⟩,⟨2333,1,1779⟩,⟨65536,2,98304⟩]
private def next2020 : List Block := [⟨4640,1,3504⟩,⟨21024,1,15792⟩,⟨37408,1,23984⟩,⟨160352,1,122288⟩,⟨176736,1,114096⟩,⟨188448,2,122928⟩,⟨193120,1,101808⟩]
theorem p2020 : CoverBook.AtBlocks record.model prior2020 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2020) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨4640,1,3504⟩::prior2020) (dest:=prior1217) (by decide +kernel) p1217),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨21024,1,15792⟩::prior2020) (dest:=prior1241) (by decide +kernel) p1241),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction2.act (prior:=⟨37408,1,23984⟩::prior2020) (dest:=prior1241) (by decide +kernel) p1241),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨160352,1,122288⟩::prior2020) (dest:=prior1247) (by decide +kernel) p1247),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction2.act (prior:=⟨176736,1,114096⟩::prior2020) (dest:=prior1247) (by decide +kernel) p1247),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨188448,2,122928⟩::prior2020) (dest:=prior1248) (by decide +kernel) p1248),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨193120,1,101808⟩::prior2020) (dest:=prior1249) (by decide +kernel) p1249),(by simp)⟩)⟩)⟩)⟩)⟩)⟩)⟩)
def prior2021 : List Block := [⟨1154,1,2883⟩,⟨2333,1,1779⟩,⟨81920,2,110592⟩]
private def next2021 : List Block := [⟨4640,1,3504⟩,⟨12896,1,224688⟩,⟨40992,2,217136⟩,⟨168480,1,187824⟩,⟨176736,1,114096⟩]
theorem p2021 : CoverBook.AtBlocks record.model prior2021 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2021) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨4640,1,3504⟩::prior2021) (dest:=prior1218) (by decide +kernel) p1218),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨12896,1,224688⟩::prior2021) (dest:=prior1235) (by decide +kernel) p1235),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction2.act (prior:=⟨40992,2,217136⟩::prior2021) (dest:=prior1245) (by decide +kernel) p1245),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨168480,1,187824⟩::prior2021) (dest:=prior1254) (by decide +kernel) p1254),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨176736,1,114096⟩::prior2021) (dest:=prior1255) (by decide +kernel) p1255),(by simp)⟩)⟩)⟩)⟩)⟩)
def prior2022 : List Block := [⟨1154,1,2883⟩,⟨2333,1,1779⟩,⟨90176,2,184320⟩]
private def next2022 : List Block := [⟨4640,1,3504⟩,⟨37408,1,23984⟩,⟨135712,1,167344⟩,⟨168480,1,187824⟩]
theorem p2022 : CoverBook.AtBlocks record.model prior2022 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2022) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨4640,1,3504⟩::prior2022) (dest:=prior1219) (by decide +kernel) p1219),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction2.act (prior:=⟨37408,1,23984⟩::prior2022) (dest:=prior1242) (by decide +kernel) p1242),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction1.act (prior:=⟨135712,1,167344⟩::prior2022) (dest:=prior1250) (by decide +kernel) p1250),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GBAction1.act GBAction2.act) (prior:=⟨168480,1,187824⟩::prior2022) (dest:=prior1256) (by decide +kernel) p1256),(by simp)⟩)⟩)⟩)⟩)
def prior2023 : List Block := [⟨1154,1,2883⟩,⟨2333,1,1779⟩,⟨122912,2,188464⟩]
private def next2023 : List Block := [⟨4672,1,28032⟩,⟨135744,1,191872⟩]
theorem p2023 : CoverBook.AtBlocks record.model prior2023 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 6)) (next:=next2023) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨4672,1,28032⟩::prior2023) (dest:=prior1226) (by decide +kernel) p1226),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction1.act (prior:=⟨135744,1,191872⟩::prior2023) (dest:=prior1253) (by decide +kernel) p1253),(by simp)⟩)⟩)
def prior2024 : List Block := [⟨1154,1,2883⟩,⟨2333,1,1779⟩,⟨122944,2,163840⟩]
private def next2024 : List Block := [⟨4640,1,3504⟩,⟨135712,1,167344⟩]
theorem p2024 : CoverBook.AtBlocks record.model prior2024 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2024) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨4640,1,3504⟩::prior2024) (dest:=prior1220) (by decide +kernel) p1220),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction1.act (prior:=⟨135712,1,167344⟩::prior2024) (dest:=prior1251) (by decide +kernel) p1251),(by simp)⟩)⟩)
def prior2025 : List Block := [⟨1154,1,2883⟩,⟨2333,1,1779⟩,⟨221248,2,20480⟩]
private def next2025 : List Block := [⟨4640,1,3504⟩,⟨37408,1,23984⟩]
theorem p2025 : CoverBook.AtBlocks record.model prior2025 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2025) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨4640,1,3504⟩::prior2025) (dest:=prior1221) (by decide +kernel) p1221),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction2.act (prior:=⟨37408,1,23984⟩::prior2025) (dest:=prior1243) (by decide +kernel) p1243),(by simp)⟩)⟩)
def prior2026 : List Block := [⟨1154,1,2883⟩,⟨2333,1,1779⟩,⟨245760,2,221184⟩]
private def next2026 : List Block := [⟨4640,1,3504⟩,⟨8224,2,196656⟩,⟨12896,1,224688⟩]
theorem p2026 : CoverBook.AtBlocks record.model prior2026 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2026) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨4640,1,3504⟩::prior2026) (dest:=prior1222) (by decide +kernel) p1222),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨8224,2,196656⟩::prior2026) (dest:=prior1231) (by decide +kernel) p1231),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨12896,1,224688⟩::prior2026) (dest:=prior1236) (by decide +kernel) p1236),(by simp)⟩)⟩)⟩)
def prior2027 : List Block := [⟨1154,1,2883⟩,⟨2333,1,1779⟩,⟨253984,2,24624⟩]
private def next2027 : List Block := [⟨4672,1,28032⟩]
theorem p2027 : CoverBook.AtBlocks record.model prior2027 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 6)) (next:=next2027) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨4672,1,28032⟩::prior2027) (dest:=prior1228) (by decide +kernel) p1228),(by simp)⟩)
def prior2028 : List Block := [⟨1154,1,2883⟩,⟨2333,1,1779⟩,⟨254016,2,0⟩]
private def next2028 : List Block := [⟨4640,1,3504⟩]
theorem p2028 : CoverBook.AtBlocks record.model prior2028 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2028) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨4640,1,3504⟩::prior2028) (dest:=prior1223) (by decide +kernel) p1223),(by simp)⟩)
def prior2029 : List Block := [⟨1154,1,2883⟩,⟨2389,1,26367⟩,⟨8200,2,196620⟩]
private def next2029 : List Block := [⟨4640,1,3504⟩,⟨250400,1,224688⟩]
theorem p2029 : CoverBook.AtBlocks record.model prior2029 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2029) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GBAction4.act GBAction16.act) (prior:=⟨4640,1,3504⟩::prior2029) (dest:=prior1257) (by decide +kernel) p1257),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨250400,1,224688⟩::prior2029) (dest:=prior1263) (by decide +kernel) p1263),(by simp)⟩)⟩)
def prior2030 : List Block := [⟨1154,1,2883⟩,⟨2389,1,26367⟩,⟨65536,2,98304⟩]
private def next2030 : List Block := [⟨4616,1,3468⟩,⟨188424,2,122892⟩,⟨193064,1,126396⟩]
theorem p2030 : CoverBook.AtBlocks record.model prior2030 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 3)) (next:=next2030) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨4616,1,3468⟩::prior2030) (dest:=prior1258) (by decide +kernel) p1258),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨188424,2,122892⟩::prior2030) (dest:=prior1265) (by decide +kernel) p1265),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨193064,1,126396⟩::prior2030) (dest:=prior1266) (by decide +kernel) p1266),(by simp)⟩)⟩)⟩)
def prior2032 : List Block := [⟨1154,1,2883⟩,⟨2389,1,26367⟩,⟨245760,2,221184⟩]
private def next2032 : List Block := [⟨4616,1,3468⟩,⟨8200,2,196620⟩,⟨12840,1,200124⟩]
theorem p2032 : CoverBook.AtBlocks record.model prior2032 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 3)) (next:=next2032) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨4616,1,3468⟩::prior2032) (dest:=prior1260) (by decide +kernel) p1260),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨8200,2,196620⟩::prior2032) (dest:=prior1262) (by decide +kernel) p1262),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨12840,1,200124⟩::prior2032) (dest:=prior1264) (by decide +kernel) p1264),(by simp)⟩)⟩)⟩)
def prior2033 : List Block := [⟨1154,1,2883⟩,⟨2389,1,26367⟩,⟨253960,2,24588⟩]
private def next2033 : List Block := [⟨4640,1,3504⟩]
theorem p2033 : CoverBook.AtBlocks record.model prior2033 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2033) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GBAction4.act GBAction16.act) (prior:=⟨4640,1,3504⟩::prior2033) (dest:=prior1261) (by decide +kernel) p1261),(by simp)⟩)
def prior2038 : List Block := [⟨1154,1,2883⟩,⟨8256,2,221184⟩,⟨84253,1,112371⟩]
private def next2038 : List Block := [⟨4640,1,3504⟩,⟨168480,1,187824⟩]
theorem p2038 : CoverBook.AtBlocks record.model prior2038 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2038) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GBAction4.act GBAction16.act) (prior:=⟨4640,1,3504⟩::prior2038) (dest:=prior1270) (by decide +kernel) p1270),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨168480,1,187824⟩::prior2038) (dest:=prior1299) (by decide +kernel) p1299),(by simp)⟩)⟩)
def prior2040 : List Block := [⟨1154,1,2883⟩,⟨10557,1,198339⟩,⟨16384,2,12288⟩]
private def next2040 : List Block := [⟨234048,1,212352⟩]
theorem p2040 : CoverBook.AtBlocks record.model prior2040 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 6)) (next:=next2040) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨234048,1,212352⟩::prior2040) (dest:=prior1300) (by decide +kernel) p1300),(by simp)⟩)
def prior2041 : List Block := [⟨1154,1,2883⟩,⟨10557,1,198339⟩,⟨245760,2,221184⟩]
private def next2041 : List Block := [⟨4672,1,28032⟩]
theorem p2041 : CoverBook.AtBlocks record.model prior2041 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 6)) (next:=next2041) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨4672,1,28032⟩::prior2041) (dest:=prior1293) (by decide +kernel) p1293),(by simp)⟩)
def prior2042 : List Block := [⟨1154,1,2883⟩,⟨10589,1,222963⟩,⟨81920,2,110592⟩]
private def next2042 : List Block := [⟨4640,1,3504⟩,⟨168480,1,187824⟩]
theorem p2042 : CoverBook.AtBlocks record.model prior2042 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2042) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GBAction4.act GBAction16.act) (prior:=⟨4640,1,3504⟩::prior2042) (dest:=prior1272) (by decide +kernel) p1272),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨168480,1,187824⟩::prior2042) (dest:=prior1301) (by decide +kernel) p1301),(by simp)⟩)⟩)
def prior2043 : List Block := [⟨1154,1,2883⟩,⟨10589,1,222963⟩,⟨245760,2,221184⟩]
private def next2043 : List Block := [⟨4640,1,3504⟩]
theorem p2043 : CoverBook.AtBlocks record.model prior2043 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2043) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GBAction4.act GBAction16.act) (prior:=⟨4640,1,3504⟩::prior2043) (dest:=prior1273) (by decide +kernel) p1273),(by simp)⟩)
def prior2044 : List Block := [⟨1154,1,2883⟩,⟨16384,2,12288⟩,⟨67869,1,100083⟩]
private def next2044 : List Block := [⟨4640,1,3504⟩,⟨176736,1,114096⟩]
theorem p2044 : CoverBook.AtBlocks record.model prior2044 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2044) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GBAction4.act GBAction16.act) (prior:=⟨4640,1,3504⟩::prior2044) (dest:=prior1274) (by decide +kernel) p1274),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨176736,1,114096⟩::prior2044) (dest:=prior1304) (by decide +kernel) p1304),(by simp)⟩)⟩)
end PolygonDissection.ExteriorPortWords.Search.HeavyB.Pivots
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyB.Pivots.p2044
