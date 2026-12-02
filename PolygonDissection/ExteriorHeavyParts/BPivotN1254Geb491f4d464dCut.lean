import PolygonDissection.ExteriorFamilyAction
import PolygonDissection.ExteriorHeavyParts.BC876To879
import PolygonDissection.ExteriorHeavyParts.BData
import PolygonDissection.ExteriorHeavyParts.BPivotCut4
import PolygonDissection.ExteriorHeavyParts.BPivotN310G923b58523a8dCut
import PolygonDissection.ExteriorHeavyParts.BPivotN361G5b416853f4ffCut
import PolygonDissection.ExteriorHeavyParts.BU416To431
import PolygonDissection.ExteriorHeavyParts.BU512To527
import PolygonDissection.ExteriorHeavyParts.BU576To591
import PolygonDissection.ExteriorHeavyParts.BU640To655
import PolygonDissection.ExteriorHeavyParts.GBAction1
import PolygonDissection.ExteriorHeavyParts.GBAction16
import PolygonDissection.ExteriorHeavyParts.GBAction2
import PolygonDissection.ExteriorHeavyParts.GBAction4
import PolygonDissection.ExteriorHeavyParts.GBAction8
namespace PolygonDissection.ExteriorPortWords.Search.HeavyB.Pivots
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def prior1254 : List Block := [⟨1154,1,2883⟩,⟨2333,1,1779⟩,⟨81920,2,110592⟩,⟨168480,1,187824⟩]
private def next1254 : List Block := [⟨8256,2,221184⟩]
theorem p1254 : CoverBook.AtBlocks record.model prior1254 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 6)) (next:=next1254) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨8256,2,221184⟩::prior1254) (dest:=prior360) (by decide +kernel) p360),(by simp)⟩)
def prior1255 : List Block := [⟨1154,1,2883⟩,⟨2333,1,1779⟩,⟨81920,2,110592⟩,⟨176736,1,114096⟩]
private def terminal1255 : RejectedPartition record.model := ⟨HeavyB.U416To431.c426,HeavyB.U416To431.rejects _ (by decide +kernel)⟩
theorem p1255 : CoverBook.AtBlocks record.model prior1255 :=
  FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp (FamilyAction.comp GBAction1.act GBAction2.act) GBAction16.act) GBAction8.act) (dest:=terminal1255.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1255 (by exact fun _ h => h))
def prior1256 : List Block := [⟨1154,1,2883⟩,⟨2333,1,1779⟩,⟨86560,1,114096⟩,⟨172096,2,110592⟩]
private def terminal1256 : RejectedPartition record.model := ⟨HeavyB.U416To431.c424,HeavyB.U416To431.rejects _ (by decide +kernel)⟩
theorem p1256 : CoverBook.AtBlocks record.model prior1256 :=
  FamilyAction.fromSubset (FamilyAction.comp GBAction16.act GBAction8.act) (dest:=terminal1256.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1256 (by exact fun _ h => h))
def prior1257 : List Block := [⟨1154,1,2883⟩,⟨2389,1,26367⟩,⟨4616,1,3468⟩,⟨8224,2,196656⟩]
private def next1257 : List Block := [⟨245760,2,221184⟩]
theorem p1257 : CoverBook.AtBlocks record.model prior1257 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 14)) (next:=next1257) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨245760,2,221184⟩::prior1257) (dest:=prior366) (by decide +kernel) p366),(by simp)⟩)
def prior1258 : List Block := [⟨1154,1,2883⟩,⟨2389,1,26367⟩,⟨4616,1,3468⟩,⟨65536,2,98304⟩]
private def next1258 : List Block := [⟨188448,2,122928⟩]
theorem p1258 : CoverBook.AtBlocks record.model prior1258 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next1258) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨188448,2,122928⟩::prior1258) (dest:=prior367) (by decide +kernel) p367),(by simp)⟩)
def prior1260 : List Block := [⟨1154,1,2883⟩,⟨2389,1,26367⟩,⟨4616,1,3468⟩,⟨245760,2,221184⟩]
private def next1260 : List Block := [⟨8224,2,196656⟩]
theorem p1260 : CoverBook.AtBlocks record.model prior1260 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next1260) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨8224,2,196656⟩::prior1260) (dest:=prior366) (by decide +kernel) p366),(by simp)⟩)
def prior1261 : List Block := [⟨1154,1,2883⟩,⟨2389,1,26367⟩,⟨4616,1,3468⟩,⟨253984,2,24624⟩]
private def terminal1261 : RejectedPartition record.model := ⟨HeavyB.U512To527.c515,HeavyB.U512To527.rejects _ (by decide +kernel)⟩
theorem p1261 : CoverBook.AtBlocks record.model prior1261 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=terminal1261.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1261 (by exact fun _ h => h))
def prior1262 : List Block := [⟨1154,1,2883⟩,⟨2389,1,26367⟩,⟨8200,2,196620⟩,⟨245760,2,221184⟩]
private def next1262 : List Block := [⟨4640,1,3504⟩]
theorem p1262 : CoverBook.AtBlocks record.model prior1262 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next1262) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GBAction4.act GBAction16.act) (prior:=⟨4640,1,3504⟩::prior1262) (dest:=prior366) (by decide +kernel) p366),(by simp)⟩)
def prior1263 : List Block := [⟨1154,1,2883⟩,⟨2389,1,26367⟩,⟨8200,2,196620⟩,⟨250400,1,224688⟩]
private def terminal1263 : RejectedPartition record.model := ⟨HeavyB.U512To527.c516,HeavyB.U512To527.rejects _ (by decide +kernel)⟩
theorem p1263 : CoverBook.AtBlocks record.model prior1263 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=terminal1263.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1263 (by exact fun _ h => h))
def prior1264 : List Block := [⟨1154,1,2883⟩,⟨2389,1,26367⟩,⟨12840,1,200124⟩,⟨245760,2,221184⟩]
private def terminal1264 : RejectedPartition record.model := ⟨HeavyB.U512To527.c517,HeavyB.U512To527.rejects _ (by decide +kernel)⟩
theorem p1264 : CoverBook.AtBlocks record.model prior1264 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=terminal1264.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1264 (by exact fun _ h => h))
def prior1265 : List Block := [⟨1154,1,2883⟩,⟨2389,1,26367⟩,⟨65536,2,98304⟩,⟨188424,2,122892⟩]
theorem p1265 : CoverBook.AtBlocks record.model prior1265 :=
  FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp GBAction1.act GBAction16.act) GBAction16.act) (dest:=HeavyB.Cut4.t0.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut4.t0 (by exact fun _ h => h))
def prior1266 : List Block := [⟨1154,1,2883⟩,⟨2389,1,26367⟩,⟨65536,2,98304⟩,⟨193064,1,126396⟩]
private def terminal1266 : RejectedPartition record.model := ⟨HeavyB.U512To527.c519,HeavyB.U512To527.rejects _ (by decide +kernel)⟩
theorem p1266 : CoverBook.AtBlocks record.model prior1266 :=
  FamilyAction.fromSubset GBAction1.act (dest:=terminal1266.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1266 (by exact fun _ h => h))
def prior1270 : List Block := [⟨1154,1,2883⟩,⟨4616,1,3468⟩,⟨8256,2,221184⟩,⟨84277,1,112335⟩]
private def next1270 : List Block := [⟨163840,2,184320⟩]
theorem p1270 : CoverBook.AtBlocks record.model prior1270 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 15)) (next:=next1270) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GBAction1.act GBAction2.act) (prior:=⟨163840,2,184320⟩::prior1270) (dest:=prior369) (by decide +kernel) p369),(by simp)⟩)
def prior1272 : List Block := [⟨1154,1,2883⟩,⟨4616,1,3468⟩,⟨10613,1,222927⟩,⟨81920,2,110592⟩]
private def next1272 : List Block := [⟨163840,2,184320⟩]
theorem p1272 : CoverBook.AtBlocks record.model prior1272 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 15)) (next:=next1272) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨163840,2,184320⟩::prior1272) (dest:=prior370) (by decide +kernel) p370),(by simp)⟩)
def prior1273 : List Block := [⟨1154,1,2883⟩,⟨4616,1,3468⟩,⟨10613,1,222927⟩,⟨245760,2,221184⟩]
private def terminal1273 : RejectedPartition record.model := ⟨HeavyB.U576To591.c590,HeavyB.U576To591.rejects _ (by decide +kernel)⟩
theorem p1273 : CoverBook.AtBlocks record.model prior1273 :=
  FamilyAction.fromSubset (FamilyAction.comp GBAction4.act GBAction8.act) (dest:=terminal1273.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1273 (by exact fun _ h => h))
def prior1274 : List Block := [⟨1154,1,2883⟩,⟨4616,1,3468⟩,⟨16384,2,12288⟩,⟨67893,1,100047⟩]
private def next1274 : List Block := [⟨172096,2,110592⟩]
theorem p1274 : CoverBook.AtBlocks record.model prior1274 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 6)) (next:=next1274) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨172096,2,110592⟩::prior1274) (dest:=prior372) (by decide +kernel) p372),(by simp)⟩)
def prior1275 : List Block := [⟨1154,1,2883⟩,⟨4616,1,3468⟩,⟨16384,2,12288⟩,⟨108917,1,177871⟩]
private def next1275 : List Block := [⟨131072,2,163840⟩]
theorem p1275 : CoverBook.AtBlocks record.model prior1275 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 17)) (next:=next1275) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction1.act (prior:=⟨131072,2,163840⟩::prior1275) (dest:=prior371) (by decide +kernel) p371),(by simp)⟩)
def prior1278 : List Block := [⟨1154,1,2883⟩,⟨4616,1,3468⟩,⟨18741,1,14031⟩,⟨65536,2,98304⟩]
private def next1278 : List Block := [⟨172096,2,110592⟩]
theorem p1278 : CoverBook.AtBlocks record.model prior1278 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 6)) (next:=next1278) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨172096,2,110592⟩::prior1278) (dest:=prior373) (by decide +kernel) p373),(by simp)⟩)
def prior1279 : List Block := [⟨1154,1,2883⟩,⟨4616,1,3468⟩,⟨18741,1,14031⟩,⟨106560,2,176128⟩]
private def next1279 : List Block := [⟨131072,2,163840⟩]
theorem p1279 : CoverBook.AtBlocks record.model prior1279 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 17)) (next:=next1279) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction1.act (prior:=⟨131072,2,163840⟩::prior1279) (dest:=prior373) (by decide +kernel) p373),(by simp)⟩)
def prior1280 : List Block := [⟨1154,1,2883⟩,⟨4616,1,3468⟩,⟨18741,1,14031⟩,⟨237632,2,12288⟩]
private def terminal1280 : RejectedPartition record.model := ⟨HeavyB.U640To655.c652,HeavyB.U640To655.rejects _ (by decide +kernel)⟩
theorem p1280 : CoverBook.AtBlocks record.model prior1280 :=
  FamilyAction.fromSubset (FamilyAction.comp GBAction4.act GBAction8.act) (dest:=terminal1280.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1280 (by exact fun _ h => h))
def prior1281 : List Block := [⟨1154,1,2883⟩,⟨4616,1,3468⟩,⟨24608,2,208944⟩,⟨67925,1,124671⟩]
private def next1281 : List Block := [⟨163840,2,184320⟩]
theorem p1281 : CoverBook.AtBlocks record.model prior1281 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 15)) (next:=next1281) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨163840,2,184320⟩::prior1281) (dest:=prior374) (by decide +kernel) p374),(by simp)⟩)
def prior1283 : List Block := [⟨1154,1,2883⟩,⟨4616,1,3468⟩,⟨65536,2,98304⟩,⟨158069,1,120527⟩]
private def next1283 : List Block := [⟨32768,2,20480⟩]
theorem p1283 : CoverBook.AtBlocks record.model prior1283 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 15)) (next:=next1283) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction2.act (prior:=⟨32768,2,20480⟩::prior1283) (dest:=prior371) (by decide +kernel) p371),(by simp)⟩)
def prior1284 : List Block := [⟨1154,1,2883⟩,⟨4616,1,3468⟩,⟨65536,2,98304⟩,⟨190837,1,100047⟩]
private def terminal1284 : RejectedPartition record.model := ⟨HeavyB.C876To879.c879,HeavyB.C876To879.rejects _ (by decide +kernel)⟩
theorem p1284 : CoverBook.AtBlocks record.model prior1284 :=
  FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp GBAction1.act GBAction4.act) GBAction8.act) (dest:=terminal1284.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1284 (by exact fun _ h => h))
def prior1285 : List Block := [⟨1154,1,2883⟩,⟨4616,1,3468⟩,⟨67893,1,100047⟩,⟨155712,2,118784⟩]
private def next1285 : List Block := [⟨32768,2,20480⟩]
theorem p1285 : CoverBook.AtBlocks record.model prior1285 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 15)) (next:=next1285) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction2.act (prior:=⟨32768,2,20480⟩::prior1285) (dest:=prior372) (by decide +kernel) p372),(by simp)⟩)
end PolygonDissection.ExteriorPortWords.Search.HeavyB.Pivots
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyB.Pivots.p1285
