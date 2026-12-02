import PolygonDissection.ExteriorFamilyAction
import PolygonDissection.ExteriorHeavyParts.BData
import PolygonDissection.ExteriorHeavyParts.BPivotN310G923b58523a8dCut
import PolygonDissection.ExteriorHeavyParts.BPivotN361G5b416853f4ffCut
import PolygonDissection.ExteriorHeavyParts.BU400To415
import PolygonDissection.ExteriorHeavyParts.BU416To431
import PolygonDissection.ExteriorHeavyParts.GBAction1
import PolygonDissection.ExteriorHeavyParts.GBAction16
import PolygonDissection.ExteriorHeavyParts.GBAction2
import PolygonDissection.ExteriorHeavyParts.GBAction8
namespace PolygonDissection.ExteriorPortWords.Search.HeavyB.Pivots
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def prior1230 : List Block := [⟨1154,1,2883⟩,⟨2333,1,1779⟩,⟨8224,2,196656⟩,⟨217664,1,220544⟩]
private def next1230 : List Block := [⟨32768,2,20480⟩]
theorem p1230 : CoverBook.AtBlocks record.model prior1230 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 15)) (next:=next1230) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction2.act (prior:=⟨32768,2,20480⟩::prior1230) (dest:=prior359) (by decide +kernel) p359),(by simp)⟩)
def prior1231 : List Block := [⟨1154,1,2883⟩,⟨2333,1,1779⟩,⟨8224,2,196656⟩,⟨245760,2,221184⟩]
private def next1231 : List Block := [⟨4672,1,28032⟩]
theorem p1231 : CoverBook.AtBlocks record.model prior1231 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 6)) (next:=next1231) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨4672,1,28032⟩::prior1231) (dest:=prior357) (by decide +kernel) p357),(by simp)⟩)
def prior1232 : List Block := [⟨1154,1,2883⟩,⟨2333,1,1779⟩,⟨8224,2,196656⟩,⟨250432,1,200064⟩]
private def terminal1232 : RejectedPartition record.model := ⟨HeavyB.U400To415.c414,HeavyB.U400To415.rejects _ (by decide +kernel)⟩
theorem p1232 : CoverBook.AtBlocks record.model prior1232 :=
  FamilyAction.fromSubset (FamilyAction.comp GBAction16.act GBAction8.act) (dest:=terminal1232.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1232 (by exact fun _ h => h))
def prior1233 : List Block := [⟨1154,1,2883⟩,⟨2333,1,1779⟩,⟨8256,2,221184⟩,⟨86560,1,114096⟩]
private def next1233 : List Block := [⟨163840,2,184320⟩]
theorem p1233 : CoverBook.AtBlocks record.model prior1233 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 15)) (next:=next1233) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GBAction1.act GBAction2.act) (prior:=⟨163840,2,184320⟩::prior1233) (dest:=prior360) (by decide +kernel) p360),(by simp)⟩)
def prior1234 : List Block := [⟨1154,1,2883⟩,⟨2333,1,1779⟩,⟨8256,2,221184⟩,⟨250400,1,224688⟩]
private def terminal1234 : RejectedPartition record.model := ⟨HeavyB.U416To431.c431,HeavyB.U416To431.rejects _ (by decide +kernel)⟩
theorem p1234 : CoverBook.AtBlocks record.model prior1234 :=
  FamilyAction.fromSubset (FamilyAction.comp GBAction16.act GBAction8.act) (dest:=terminal1234.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1234 (by exact fun _ h => h))
def prior1235 : List Block := [⟨1154,1,2883⟩,⟨2333,1,1779⟩,⟨12896,1,224688⟩,⟨81920,2,110592⟩]
private def next1235 : List Block := [⟨163840,2,184320⟩]
theorem p1235 : CoverBook.AtBlocks record.model prior1235 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 15)) (next:=next1235) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨163840,2,184320⟩::prior1235) (dest:=prior361) (by decide +kernel) p361),(by simp)⟩)
def prior1236 : List Block := [⟨1154,1,2883⟩,⟨2333,1,1779⟩,⟨12896,1,224688⟩,⟨245760,2,221184⟩]
private def terminal1236 : RejectedPartition record.model := ⟨HeavyB.U416To431.c416,HeavyB.U416To431.rejects _ (by decide +kernel)⟩
theorem p1236 : CoverBook.AtBlocks record.model prior1236 :=
  FamilyAction.fromSubset (FamilyAction.comp GBAction16.act GBAction8.act) (dest:=terminal1236.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1236 (by exact fun _ h => h))
def prior1237 : List Block := [⟨1154,1,2883⟩,⟨2333,1,1779⟩,⟨16384,2,12288⟩,⟨70176,1,101808⟩]
private def next1237 : List Block := [⟨172096,2,110592⟩]
theorem p1237 : CoverBook.AtBlocks record.model prior1237 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 6)) (next:=next1237) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨172096,2,110592⟩::prior1237) (dest:=prior363) (by decide +kernel) p363),(by simp)⟩)
def prior1238 : List Block := [⟨1154,1,2883⟩,⟨2333,1,1779⟩,⟨16384,2,12288⟩,⟨111200,1,179632⟩]
private def next1238 : List Block := [⟨131072,2,163840⟩]
theorem p1238 : CoverBook.AtBlocks record.model prior1238 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 17)) (next:=next1238) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction1.act (prior:=⟨131072,2,163840⟩::prior1238) (dest:=prior362) (by decide +kernel) p362),(by simp)⟩)
def prior1239 : List Block := [⟨1154,1,2883⟩,⟨2333,1,1779⟩,⟨16384,2,12288⟩,⟨234048,1,212352⟩]
private def next1239 : List Block := [⟨8224,2,196656⟩]
theorem p1239 : CoverBook.AtBlocks record.model prior1239 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next1239) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨8224,2,196656⟩::prior1239) (dest:=prior359) (by decide +kernel) p359),(by simp)⟩)
def prior1240 : List Block := [⟨1154,1,2883⟩,⟨2333,1,1779⟩,⟨16384,2,12288⟩,⟨242272,1,15792⟩]
private def terminal1240 : RejectedPartition record.model := ⟨HeavyB.U416To431.c430,HeavyB.U416To431.rejects _ (by decide +kernel)⟩
theorem p1240 : CoverBook.AtBlocks record.model prior1240 :=
  FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp GBAction2.act GBAction16.act) GBAction8.act) (dest:=terminal1240.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1240 (by exact fun _ h => h))
def prior1241 : List Block := [⟨1154,1,2883⟩,⟨2333,1,1779⟩,⟨21024,1,15792⟩,⟨65536,2,98304⟩]
private def next1241 : List Block := [⟨172096,2,110592⟩]
theorem p1241 : CoverBook.AtBlocks record.model prior1241 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 6)) (next:=next1241) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨172096,2,110592⟩::prior1241) (dest:=prior364) (by decide +kernel) p364),(by simp)⟩)
def prior1242 : List Block := [⟨1154,1,2883⟩,⟨2333,1,1779⟩,⟨21024,1,15792⟩,⟨106560,2,176128⟩]
private def next1242 : List Block := [⟨131072,2,163840⟩]
theorem p1242 : CoverBook.AtBlocks record.model prior1242 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 17)) (next:=next1242) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction1.act (prior:=⟨131072,2,163840⟩::prior1242) (dest:=prior364) (by decide +kernel) p364),(by simp)⟩)
def prior1243 : List Block := [⟨1154,1,2883⟩,⟨2333,1,1779⟩,⟨21024,1,15792⟩,⟨237632,2,12288⟩]
private def terminal1243 : RejectedPartition record.model := ⟨HeavyB.U416To431.c418,HeavyB.U416To431.rejects _ (by decide +kernel)⟩
theorem p1243 : CoverBook.AtBlocks record.model prior1243 :=
  FamilyAction.fromSubset (FamilyAction.comp GBAction16.act GBAction8.act) (dest:=terminal1243.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1243 (by exact fun _ h => h))
def prior1244 : List Block := [⟨1154,1,2883⟩,⟨2333,1,1779⟩,⟨24608,2,208944⟩,⟨70208,1,126336⟩]
private def next1244 : List Block := [⟨163840,2,184320⟩]
theorem p1244 : CoverBook.AtBlocks record.model prior1244 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 15)) (next:=next1244) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨163840,2,184320⟩::prior1244) (dest:=prior365) (by decide +kernel) p365),(by simp)⟩)
def prior1245 : List Block := [⟨1154,1,2883⟩,⟨2333,1,1779⟩,⟨24608,2,208944⟩,⟨98304,2,118784⟩]
private def next1245 : List Block := [⟨135744,1,191872⟩]
theorem p1245 : CoverBook.AtBlocks record.model prior1245 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 6)) (next:=next1245) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction1.act (prior:=⟨135744,1,191872⟩::prior1245) (dest:=prior365) (by decide +kernel) p365),(by simp)⟩)
def prior1246 : List Block := [⟨1154,1,2883⟩,⟨2333,1,1779⟩,⟨24608,2,208944⟩,⟨234048,1,212352⟩]
private def terminal1246 : RejectedPartition record.model := ⟨HeavyB.U416To431.c420,HeavyB.U416To431.rejects _ (by decide +kernel)⟩
theorem p1246 : CoverBook.AtBlocks record.model prior1246 :=
  FamilyAction.fromSubset (FamilyAction.comp GBAction16.act GBAction8.act) (dest:=terminal1246.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1246 (by exact fun _ h => h))
def prior1247 : List Block := [⟨1154,1,2883⟩,⟨2333,1,1779⟩,⟨65536,2,98304⟩,⟨160352,1,122288⟩]
private def next1247 : List Block := [⟨32768,2,20480⟩]
theorem p1247 : CoverBook.AtBlocks record.model prior1247 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 15)) (next:=next1247) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction2.act (prior:=⟨32768,2,20480⟩::prior1247) (dest:=prior362) (by decide +kernel) p362),(by simp)⟩)
def prior1248 : List Block := [⟨1154,1,2883⟩,⟨2333,1,1779⟩,⟨65536,2,98304⟩,⟨188448,2,122928⟩]
private def next1248 : List Block := [⟨4672,1,28032⟩]
theorem p1248 : CoverBook.AtBlocks record.model prior1248 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 6)) (next:=next1248) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨4672,1,28032⟩::prior1248) (dest:=prior358) (by decide +kernel) p358),(by simp)⟩)
def prior1249 : List Block := [⟨1154,1,2883⟩,⟨2333,1,1779⟩,⟨65536,2,98304⟩,⟨193120,1,101808⟩]
private def terminal1249 : RejectedPartition record.model := ⟨HeavyB.U416To431.c429,HeavyB.U416To431.rejects _ (by decide +kernel)⟩
theorem p1249 : CoverBook.AtBlocks record.model prior1249 :=
  FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp GBAction1.act GBAction16.act) GBAction8.act) (dest:=terminal1249.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1249 (by exact fun _ h => h))
def prior1250 : List Block := [⟨1154,1,2883⟩,⟨2333,1,1779⟩,⟨70176,1,101808⟩,⟨155712,2,118784⟩]
private def next1250 : List Block := [⟨32768,2,20480⟩]
theorem p1250 : CoverBook.AtBlocks record.model prior1250 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 15)) (next:=next1250) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction2.act (prior:=⟨32768,2,20480⟩::prior1250) (dest:=prior363) (by decide +kernel) p363),(by simp)⟩)
def prior1251 : List Block := [⟨1154,1,2883⟩,⟨2333,1,1779⟩,⟨70176,1,101808⟩,⟨188480,2,98304⟩]
private def terminal1251 : RejectedPartition record.model := ⟨HeavyB.U416To431.c422,HeavyB.U416To431.rejects _ (by decide +kernel)⟩
theorem p1251 : CoverBook.AtBlocks record.model prior1251 :=
  FamilyAction.fromSubset (FamilyAction.comp GBAction16.act GBAction8.act) (dest:=terminal1251.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1251 (by exact fun _ h => h))
def prior1252 : List Block := [⟨1154,1,2883⟩,⟨2333,1,1779⟩,⟨70208,1,126336⟩,⟨147456,2,176128⟩]
private def next1252 : List Block := [⟨40992,2,217136⟩]
theorem p1252 : CoverBook.AtBlocks record.model prior1252 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next1252) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction2.act (prior:=⟨40992,2,217136⟩::prior1252) (dest:=prior365) (by decide +kernel) p365),(by simp)⟩)
def prior1253 : List Block := [⟨1154,1,2883⟩,⟨2333,1,1779⟩,⟨70208,1,126336⟩,⟨188448,2,122928⟩]
private def terminal1253 : RejectedPartition record.model := ⟨HeavyB.U416To431.c428,HeavyB.U416To431.rejects _ (by decide +kernel)⟩
theorem p1253 : CoverBook.AtBlocks record.model prior1253 :=
  FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp GBAction1.act GBAction16.act) GBAction8.act) (dest:=terminal1253.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1253 (by exact fun _ h => h))
end PolygonDissection.ExteriorPortWords.Search.HeavyB.Pivots
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyB.Pivots.p1253
