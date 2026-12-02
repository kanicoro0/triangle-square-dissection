import PolygonDissection.ExteriorFamilyAction
import PolygonDissection.ExteriorHeavyParts.BC876To879
import PolygonDissection.ExteriorHeavyParts.BData
import PolygonDissection.ExteriorHeavyParts.BPivotN361G5b416853f4ffCut
import PolygonDissection.ExteriorHeavyParts.BU576To591
import PolygonDissection.ExteriorHeavyParts.BU640To655
import PolygonDissection.ExteriorHeavyParts.BU672To687
import PolygonDissection.ExteriorHeavyParts.BU736To751
import PolygonDissection.ExteriorHeavyParts.BU752To767
import PolygonDissection.ExteriorHeavyParts.BU800To815
import PolygonDissection.ExteriorHeavyParts.BU848To863
import PolygonDissection.ExteriorHeavyParts.GBAction1
import PolygonDissection.ExteriorHeavyParts.GBAction16
import PolygonDissection.ExteriorHeavyParts.GBAction2
import PolygonDissection.ExteriorHeavyParts.GBAction4
import PolygonDissection.ExteriorHeavyParts.GBAction8
namespace PolygonDissection.ExteriorPortWords.Search.HeavyB.Pivots
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def prior1286 : List Block := [⟨1154,1,2883⟩,⟨4616,1,3468⟩,⟨67893,1,100047⟩,⟨188480,2,98304⟩]
private def terminal1286 : RejectedPartition record.model := ⟨HeavyB.U736To751.c737,HeavyB.U736To751.rejects _ (by decide +kernel)⟩
theorem p1286 : CoverBook.AtBlocks record.model prior1286 :=
  FamilyAction.fromSubset (FamilyAction.comp GBAction4.act GBAction8.act) (dest:=terminal1286.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1286 (by exact fun _ h => h))
def prior1287 : List Block := [⟨1154,1,2883⟩,⟨4616,1,3468⟩,⟨67925,1,124671⟩,⟨147456,2,176128⟩]
private def next1287 : List Block := [⟨40992,2,217136⟩]
theorem p1287 : CoverBook.AtBlocks record.model prior1287 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next1287) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction2.act (prior:=⟨40992,2,217136⟩::prior1287) (dest:=prior374) (by decide +kernel) p374),(by simp)⟩)
def prior1288 : List Block := [⟨1154,1,2883⟩,⟨4616,1,3468⟩,⟨67925,1,124671⟩,⟨188448,2,122928⟩]
private def terminal1288 : RejectedPartition record.model := ⟨HeavyB.U736To751.c750,HeavyB.U736To751.rejects _ (by decide +kernel)⟩
theorem p1288 : CoverBook.AtBlocks record.model prior1288 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=terminal1288.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1288 (by exact fun _ h => h))
def prior1289 : List Block := [⟨1154,1,2883⟩,⟨4616,1,3468⟩,⟨81920,2,110592⟩,⟨166197,1,186063⟩]
private def next1289 : List Block := [⟨8256,2,221184⟩]
theorem p1289 : CoverBook.AtBlocks record.model prior1289 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 6)) (next:=next1289) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨8256,2,221184⟩::prior1289) (dest:=prior369) (by decide +kernel) p369),(by simp)⟩)
def prior1290 : List Block := [⟨1154,1,2883⟩,⟨4616,1,3468⟩,⟨81920,2,110592⟩,⟨174453,1,112335⟩]
private def terminal1290 : RejectedPartition record.model := ⟨HeavyB.U848To863.c848,HeavyB.U848To863.rejects _ (by decide +kernel)⟩
theorem p1290 : CoverBook.AtBlocks record.model prior1290 :=
  FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp (FamilyAction.comp GBAction1.act GBAction2.act) GBAction4.act) GBAction8.act) (dest:=terminal1290.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1290 (by exact fun _ h => h))
def prior1291 : List Block := [⟨1154,1,2883⟩,⟨4616,1,3468⟩,⟨84277,1,112335⟩,⟨172096,2,110592⟩]
private def terminal1291 : RejectedPartition record.model := ⟨HeavyB.U800To815.c807,HeavyB.U800To815.rejects _ (by decide +kernel)⟩
theorem p1291 : CoverBook.AtBlocks record.model prior1291 :=
  FamilyAction.fromSubset (FamilyAction.comp GBAction4.act GBAction8.act) (dest:=terminal1291.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1291 (by exact fun _ h => h))
def prior1293 : List Block := [⟨1154,1,2883⟩,⟨4672,1,28032⟩,⟨10557,1,198339⟩,⟨245760,2,221184⟩]
private def terminal1293 : RejectedPartition record.model := ⟨HeavyB.U576To591.c581,HeavyB.U576To591.rejects _ (by decide +kernel)⟩
theorem p1293 : CoverBook.AtBlocks record.model prior1293 :=
  FamilyAction.fromSubset GBAction8.act (dest:=terminal1293.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1293 (by exact fun _ h => h))
def prior1294 : List Block := [⟨1154,1,2883⟩,⟨4672,1,28032⟩,⟨65536,2,98304⟩,⟨190781,1,124611⟩]
private def terminal1294 : RejectedPartition record.model := ⟨HeavyB.C876To879.c876,HeavyB.C876To879.rejects _ (by decide +kernel)⟩
theorem p1294 : CoverBook.AtBlocks record.model prior1294 :=
  FamilyAction.fromSubset (FamilyAction.comp GBAction1.act GBAction8.act) (dest:=terminal1294.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1294 (by exact fun _ h => h))
def prior1295 : List Block := [⟨1154,1,2883⟩,⟨4672,1,28032⟩,⟨67869,1,100083⟩,⟨188448,2,122928⟩]
private def terminal1295 : RejectedPartition record.model := ⟨HeavyB.U736To751.c740,HeavyB.U736To751.rejects _ (by decide +kernel)⟩
theorem p1295 : CoverBook.AtBlocks record.model prior1295 :=
  FamilyAction.fromSubset (FamilyAction.comp GBAction16.act GBAction8.act) (dest:=terminal1295.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1295 (by exact fun _ h => h))
def prior1299 : List Block := [⟨1154,1,2883⟩,⟨8256,2,221184⟩,⟨84253,1,112371⟩,⟨168480,1,187824⟩]
private def terminal1299 : RejectedPartition record.model := ⟨HeavyB.U800To815.c810,HeavyB.U800To815.rejects _ (by decide +kernel)⟩
theorem p1299 : CoverBook.AtBlocks record.model prior1299 :=
  FamilyAction.fromSubset (FamilyAction.comp GBAction16.act GBAction8.act) (dest:=terminal1299.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1299 (by exact fun _ h => h))
def prior1300 : List Block := [⟨1154,1,2883⟩,⟨10557,1,198339⟩,⟨16384,2,12288⟩,⟨234048,1,212352⟩]
private def terminal1300 : RejectedPartition record.model := ⟨HeavyB.U576To591.c582,HeavyB.U576To591.rejects _ (by decide +kernel)⟩
theorem p1300 : CoverBook.AtBlocks record.model prior1300 :=
  FamilyAction.fromSubset (FamilyAction.comp GBAction2.act GBAction8.act) (dest:=terminal1300.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1300 (by exact fun _ h => h))
def prior1301 : List Block := [⟨1154,1,2883⟩,⟨10589,1,222963⟩,⟨81920,2,110592⟩,⟨168480,1,187824⟩]
private def terminal1301 : RejectedPartition record.model := ⟨HeavyB.U576To591.c591,HeavyB.U576To591.rejects _ (by decide +kernel)⟩
theorem p1301 : CoverBook.AtBlocks record.model prior1301 :=
  FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp (FamilyAction.comp GBAction1.act GBAction2.act) GBAction16.act) GBAction8.act) (dest:=terminal1301.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1301 (by exact fun _ h => h))
def prior1303 : List Block := [⟨1154,1,2883⟩,⟨12872,1,224652⟩,⟨81920,2,110592⟩,⟨166197,1,186063⟩]
private def terminal1303 : RejectedPartition record.model := ⟨HeavyB.U800To815.c808,HeavyB.U800To815.rejects _ (by decide +kernel)⟩
theorem p1303 : CoverBook.AtBlocks record.model prior1303 :=
  FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp GBAction1.act GBAction2.act) GBAction16.act) (dest:=terminal1303.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1303 (by exact fun _ h => h))
def prior1304 : List Block := [⟨1154,1,2883⟩,⟨16384,2,12288⟩,⟨67869,1,100083⟩,⟨176736,1,114096⟩]
private def terminal1304 : RejectedPartition record.model := ⟨HeavyB.U736To751.c739,HeavyB.U736To751.rejects _ (by decide +kernel)⟩
theorem p1304 : CoverBook.AtBlocks record.model prior1304 :=
  FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp GBAction2.act GBAction16.act) GBAction8.act) (dest:=terminal1304.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1304 (by exact fun _ h => h))
def prior1305 : List Block := [⟨1154,1,2883⟩,⟨16384,2,12288⟩,⟨70152,1,101772⟩,⟨174453,1,112335⟩]
private def terminal1305 : RejectedPartition record.model := ⟨HeavyB.U848To863.c850,HeavyB.U848To863.rejects _ (by decide +kernel)⟩
theorem p1305 : CoverBook.AtBlocks record.model prior1305 :=
  FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp GBAction1.act GBAction2.act) GBAction16.act) (dest:=terminal1305.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1305 (by exact fun _ h => h))
def prior1306 : List Block := [⟨1154,1,2883⟩,⟨18717,1,14067⟩,⟨65536,2,98304⟩,⟨176736,1,114096⟩]
private def terminal1306 : RejectedPartition record.model := ⟨HeavyB.U640To655.c655,HeavyB.U640To655.rejects _ (by decide +kernel)⟩
theorem p1306 : CoverBook.AtBlocks record.model prior1306 :=
  FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp GBAction1.act GBAction16.act) GBAction8.act) (dest:=terminal1306.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1306 (by exact fun _ h => h))
def prior1307 : List Block := [⟨1154,1,2883⟩,⟨18717,1,14067⟩,⟨70176,1,101808⟩,⟨172096,2,110592⟩]
private def terminal1307 : RejectedPartition record.model := ⟨HeavyB.U640To655.c654,HeavyB.U640To655.rejects _ (by decide +kernel)⟩
theorem p1307 : CoverBook.AtBlocks record.model prior1307 :=
  FamilyAction.fromSubset (FamilyAction.comp GBAction16.act GBAction8.act) (dest:=terminal1307.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1307 (by exact fun _ h => h))
def prior1308 : List Block := [⟨1154,1,2883⟩,⟨21000,1,15756⟩,⟨65536,2,98304⟩,⟨174453,1,112335⟩]
private def terminal1308 : RejectedPartition record.model := ⟨HeavyB.U848To863.c849,HeavyB.U848To863.rejects _ (by decide +kernel)⟩
theorem p1308 : CoverBook.AtBlocks record.model prior1308 :=
  FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp GBAction1.act GBAction2.act) GBAction16.act) (dest:=terminal1308.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1308 (by exact fun _ h => h))
def prior1309 : List Block := [⟨1154,1,2883⟩,⟨21000,1,15756⟩,⟨67893,1,100047⟩,⟨172096,2,110592⟩]
private def terminal1309 : RejectedPartition record.model := ⟨HeavyB.U736To751.c738,HeavyB.U736To751.rejects _ (by decide +kernel)⟩
theorem p1309 : CoverBook.AtBlocks record.model prior1309 :=
  FamilyAction.fromSubset GBAction16.act (dest:=terminal1309.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1309 (by exact fun _ h => h))
def prior1310 : List Block := [⟨1154,1,2883⟩,⟨24584,2,208908⟩,⟨67925,1,124671⟩,⟨163840,2,184320⟩]
private def next1310 : List Block := [⟨4640,1,3504⟩]
theorem p1310 : CoverBook.AtBlocks record.model prior1310 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next1310) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GBAction4.act GBAction16.act) (prior:=⟨4640,1,3504⟩::prior1310) (dest:=prior374) (by decide +kernel) p374),(by simp)⟩)
def prior1311 : List Block := [⟨1154,1,2883⟩,⟨24584,2,208908⟩,⟨67925,1,124671⟩,⟨168480,1,187824⟩]
private def terminal1311 : RejectedPartition record.model := ⟨HeavyB.U736To751.c751,HeavyB.U736To751.rejects _ (by decide +kernel)⟩
theorem p1311 : CoverBook.AtBlocks record.model prior1311 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=terminal1311.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1311 (by exact fun _ h => h))
def prior1312 : List Block := [⟨1154,1,2883⟩,⟨24584,2,208908⟩,⟨70208,1,126336⟩,⟨166197,1,186063⟩]
private def terminal1312 : RejectedPartition record.model := ⟨HeavyB.U800To815.c809,HeavyB.U800To815.rejects _ (by decide +kernel)⟩
theorem p1312 : CoverBook.AtBlocks record.model prior1312 :=
  FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp GBAction1.act GBAction2.act) GBAction16.act) (dest:=terminal1312.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1312 (by exact fun _ h => h))
def prior1313 : List Block := [⟨1154,1,2883⟩,⟨26941,1,210627⟩,⟨70208,1,126336⟩,⟨163840,2,184320⟩]
private def terminal1313 : RejectedPartition record.model := ⟨HeavyB.U672To687.c680,HeavyB.U672To687.rejects _ (by decide +kernel)⟩
theorem p1313 : CoverBook.AtBlocks record.model prior1313 :=
  FamilyAction.fromSubset GBAction8.act (dest:=terminal1313.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1313 (by exact fun _ h => h))
def prior1314 : List Block := [⟨1154,1,2883⟩,⟨29224,1,212412⟩,⟨67925,1,124671⟩,⟨163840,2,184320⟩]
private def terminal1314 : RejectedPartition record.model := ⟨HeavyB.U752To767.c752,HeavyB.U752To767.rejects _ (by decide +kernel)⟩
theorem p1314 : CoverBook.AtBlocks record.model prior1314 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=terminal1314.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1314 (by exact fun _ h => h))
end PolygonDissection.ExteriorPortWords.Search.HeavyB.Pivots
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyB.Pivots.p1314
