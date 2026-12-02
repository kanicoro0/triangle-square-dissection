import PolygonDissection.ExteriorFamilyAction
import PolygonDissection.ExteriorHeavyParts.BData
import PolygonDissection.ExteriorHeavyParts.BPivotCut0
import PolygonDissection.ExteriorHeavyParts.BPivotN310G923b58523a8dCut
import PolygonDissection.ExteriorHeavyParts.BU448To463
import PolygonDissection.ExteriorHeavyParts.BU464To479
import PolygonDissection.ExteriorHeavyParts.BU480To495
import PolygonDissection.ExteriorHeavyParts.BU496To511
import PolygonDissection.ExteriorHeavyParts.BU624To639
import PolygonDissection.ExteriorHeavyParts.BU640To655
import PolygonDissection.ExteriorHeavyParts.BU672To687
import PolygonDissection.ExteriorHeavyParts.BU784To799
import PolygonDissection.ExteriorHeavyParts.BU800To815
import PolygonDissection.ExteriorHeavyParts.GBAction1
import PolygonDissection.ExteriorHeavyParts.GBAction16
import PolygonDissection.ExteriorHeavyParts.GBAction2
import PolygonDissection.ExteriorHeavyParts.GBAction4
namespace PolygonDissection.ExteriorPortWords.Search.HeavyB.Pivots
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def prior1315 : List Block := [⟨1216,1,27456⟩,⟨2327,1,1788⟩,⟨8200,2,196620⟩,⟨245760,2,221184⟩]
private def next1315 : List Block := [⟨4640,1,3504⟩]
theorem p1315 : CoverBook.AtBlocks record.model prior1315 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next1315) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GBAction4.act GBAction16.act) (prior:=⟨4640,1,3504⟩::prior1315) (dest:=prior357) (by decide +kernel) p357),(by simp)⟩)
def prior1316 : List Block := [⟨1216,1,27456⟩,⟨2327,1,1788⟩,⟨8200,2,196620⟩,⟨250400,1,224688⟩]
private def terminal1316 : RejectedPartition record.model := ⟨HeavyB.U448To463.c462,HeavyB.U448To463.rejects _ (by decide +kernel)⟩
theorem p1316 : CoverBook.AtBlocks record.model prior1316 :=
  FamilyAction.fromSubset GBAction4.act (dest:=terminal1316.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1316 (by exact fun _ h => h))
def prior1317 : List Block := [⟨1216,1,27456⟩,⟨2327,1,1788⟩,⟨12840,1,200124⟩,⟨245760,2,221184⟩]
private def terminal1317 : RejectedPartition record.model := ⟨HeavyB.U464To479.c467,HeavyB.U464To479.rejects _ (by decide +kernel)⟩
theorem p1317 : CoverBook.AtBlocks record.model prior1317 :=
  FamilyAction.fromSubset GBAction4.act (dest:=terminal1317.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1317 (by exact fun _ h => h))
def prior1318 : List Block := [⟨1216,1,27456⟩,⟨2327,1,1788⟩,⟨65536,2,98304⟩,⟨188424,2,122892⟩]
private def next1318 : List Block := [⟨4640,1,3504⟩]
theorem p1318 : CoverBook.AtBlocks record.model prior1318 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next1318) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GBAction4.act GBAction16.act) (prior:=⟨4640,1,3504⟩::prior1318) (dest:=prior358) (by decide +kernel) p358),(by simp)⟩)
def prior1319 : List Block := [⟨1216,1,27456⟩,⟨2327,1,1788⟩,⟨65536,2,98304⟩,⟨193064,1,126396⟩]
private def terminal1319 : RejectedPartition record.model := ⟨HeavyB.U496To511.c503,HeavyB.U496To511.rejects _ (by decide +kernel)⟩
theorem p1319 : CoverBook.AtBlocks record.model prior1319 :=
  FamilyAction.fromSubset (FamilyAction.comp GBAction1.act GBAction4.act) (dest:=terminal1319.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1319 (by exact fun _ h => h))
def prior1320 : List Block := [⟨1216,1,27456⟩,⟨2327,1,1788⟩,⟨70152,1,101772⟩,⟨188448,2,122928⟩]
private def terminal1320 : RejectedPartition record.model := ⟨HeavyB.U480To495.c492,HeavyB.U480To495.rejects _ (by decide +kernel)⟩
theorem p1320 : CoverBook.AtBlocks record.model prior1320 :=
  FamilyAction.fromSubset GBAction4.act (dest:=terminal1320.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1320 (by exact fun _ h => h))
def prior1321 : List Block := [⟨1216,1,27456⟩,⟨8194,2,196611⟩,⟨18453,1,13887⟩,⟨234280,1,220540⟩]
private def terminal1321 : RejectedPartition record.model := ⟨HeavyB.U624To639.c639,HeavyB.U624To639.rejects _ (by decide +kernel)⟩
theorem p1321 : CoverBook.AtBlocks record.model prior1321 :=
  FamilyAction.fromSubset GBAction4.act (dest:=terminal1321.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1321 (by exact fun _ h => h))
def prior1322 : List Block := [⟨1216,1,27456⟩,⟨12810,1,200079⟩,⟨82208,2,110832⟩,⟨165909,1,185919⟩]
private def terminal1322 : RejectedPartition record.model := ⟨HeavyB.U784To799.c799,HeavyB.U784To799.rejects _ (by decide +kernel)⟩
theorem p1322 : CoverBook.AtBlocks record.model prior1322 :=
  FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp GBAction1.act GBAction2.act) GBAction4.act) (dest:=terminal1322.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1322 (by exact fun _ h => h))
def prior1323 : List Block := [⟨1216,1,27456⟩,⟨18453,1,13887⟩,⟨65536,2,98304⟩,⟨176938,1,122239⟩]
private def terminal1323 : RejectedPartition record.model := ⟨HeavyB.U640To655.c645,HeavyB.U640To655.rejects _ (by decide +kernel)⟩
theorem p1323 : CoverBook.AtBlocks record.model prior1323 :=
  FamilyAction.fromSubset (FamilyAction.comp GBAction1.act GBAction4.act) (dest:=terminal1323.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1323 (by exact fun _ h => h))
def prior1324 : List Block := [⟨1216,1,27456⟩,⟨24842,2,209103⟩,⟨70176,1,101808⟩,⟨165909,1,185919⟩]
private def terminal1324 : RejectedPartition record.model := ⟨HeavyB.U800To815.c800,HeavyB.U800To815.rejects _ (by decide +kernel)⟩
theorem p1324 : CoverBook.AtBlocks record.model prior1324 :=
  FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp GBAction1.act GBAction2.act) GBAction4.act) (dest:=terminal1324.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1324 (by exact fun _ h => h))
def prior1325 : List Block := [⟨1216,1,27456⟩,⟨26647,1,210492⟩,⟨70152,1,101772⟩,⟨164128,2,184560⟩]
private def terminal1325 : RejectedPartition record.model := ⟨HeavyB.U672To687.c678,HeavyB.U672To687.rejects _ (by decide +kernel)⟩
theorem p1325 : CoverBook.AtBlocks record.model prior1325 :=
  FamilyAction.fromSubset GBAction4.act (dest:=terminal1325.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1325 (by exact fun _ h => h))
def prior1326 : List Block := [⟨1858,1,25155⟩,⟨8200,2,196620⟩,⟨18453,1,13887⟩,⟨233632,1,218224⟩]
private def terminal1326 : RejectedPartition record.model := ⟨HeavyB.U624To639.c625,HeavyB.U624To639.rejects _ (by decide +kernel)⟩
theorem p1326 : CoverBook.AtBlocks record.model prior1326 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=terminal1326.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1326 (by exact fun _ h => h))
def prior1327 : List Block := [⟨1858,1,25155⟩,⟨18453,1,13887⟩,⟨65536,2,98304⟩,⟨176296,1,119932⟩]
private def terminal1327 : RejectedPartition record.model := ⟨HeavyB.U624To639.c626,HeavyB.U624To639.rejects _ (by decide +kernel)⟩
theorem p1327 : CoverBook.AtBlocks record.model prior1327 :=
  FamilyAction.fromSubset GBAction1.act (dest:=terminal1327.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1327 (by exact fun _ h => h))
def prior1329 : List Block := [⟨2069,1,1599⟩,⟨5122,1,3843⟩,⟨8200,2,196620⟩,⟨213696,1,219584⟩]
theorem p1329 : CoverBook.AtBlocks record.model prior1329 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyB.Cut0.t3.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut0.t3 (by exact fun _ h => h))
def prior1330 : List Block := [⟨2069,1,1599⟩,⟨5122,1,3843⟩,⟨8200,2,196620⟩,⟨213984,1,219440⟩]
theorem p1330 : CoverBook.AtBlocks record.model prior1330 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyB.Cut0.t3.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut0.t3 (by exact fun _ h => h))
def prior1332 : List Block := [⟨2069,1,1599⟩,⟨5122,1,3843⟩,⟨8200,2,196620⟩,⟨246464,1,199104⟩]
theorem p1332 : CoverBook.AtBlocks record.model prior1332 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyB.Cut0.t3.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut0.t3 (by exact fun _ h => h))
def prior1333 : List Block := [⟨2069,1,1599⟩,⟨5122,1,3843⟩,⟨8200,2,196620⟩,⟨246752,1,198960⟩]
theorem p1333 : CoverBook.AtBlocks record.model prior1333 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyB.Cut0.t3.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut0.t3 (by exact fun _ h => h))
def prior1335 : List Block := [⟨2069,1,1599⟩,⟨5122,1,3843⟩,⟨8256,2,221184⟩,⟨82856,1,112956⟩]
theorem p1335 : CoverBook.AtBlocks record.model prior1335 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyB.Cut0.t3.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut0.t3 (by exact fun _ h => h))
def prior1337 : List Block := [⟨2069,1,1599⟩,⟨5122,1,3843⟩,⟨8256,2,221184⟩,⟨246696,1,223548⟩]
theorem p1337 : CoverBook.AtBlocks record.model prior1337 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyB.Cut0.t3.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut0.t3 (by exact fun _ h => h))
def prior1350 : List Block := [⟨2069,1,1599⟩,⟨5122,1,3843⟩,⟨9192,1,223548⟩,⟨81920,2,110592⟩]
theorem p1350 : CoverBook.AtBlocks record.model prior1350 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyB.Cut0.t3.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut0.t3 (by exact fun _ h => h))
def prior1351 : List Block := [⟨2069,1,1599⟩,⟨5122,1,3843⟩,⟨9192,1,223548⟩,⟨245760,2,221184⟩]
theorem p1351 : CoverBook.AtBlocks record.model prior1351 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyB.Cut0.t3.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut0.t3 (by exact fun _ h => h))
def prior1353 : List Block := [⟨2069,1,1599⟩,⟨5122,1,3843⟩,⟨16384,2,12288⟩,⟨66472,1,100668⟩]
theorem p1353 : CoverBook.AtBlocks record.model prior1353 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyB.Cut0.t3.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut0.t3 (by exact fun _ h => h))
def prior1355 : List Block := [⟨2069,1,1599⟩,⟨5122,1,3843⟩,⟨16384,2,12288⟩,⟨107496,1,178492⟩]
theorem p1355 : CoverBook.AtBlocks record.model prior1355 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyB.Cut0.t3.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut0.t3 (by exact fun _ h => h))
def prior1356 : List Block := [⟨2069,1,1599⟩,⟨5122,1,3843⟩,⟨16384,2,12288⟩,⟨230080,1,211392⟩]
theorem p1356 : CoverBook.AtBlocks record.model prior1356 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyB.Cut0.t3.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut0.t3 (by exact fun _ h => h))
end PolygonDissection.ExteriorPortWords.Search.HeavyB.Pivots
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyB.Pivots.p1356
