import PolygonDissection.ExteriorFamilyAction
import PolygonDissection.ExteriorHeavyParts.BData
import PolygonDissection.ExteriorHeavyParts.BPivotCut0
import PolygonDissection.ExteriorHeavyParts.BPivotN164Ga5551b3f2b4aCut
import PolygonDissection.ExteriorHeavyParts.BPivotN361G5b416853f4ffCut
import PolygonDissection.ExteriorHeavyParts.BU272To287
import PolygonDissection.ExteriorHeavyParts.BU288To303
import PolygonDissection.ExteriorHeavyParts.BU304To319
import PolygonDissection.ExteriorHeavyParts.BU320To335
import PolygonDissection.ExteriorHeavyParts.BU352To367
import PolygonDissection.ExteriorHeavyParts.BU368To383
import PolygonDissection.ExteriorHeavyParts.GBAction1
import PolygonDissection.ExteriorHeavyParts.GBAction16
import PolygonDissection.ExteriorHeavyParts.GBAction2
import PolygonDissection.ExteriorHeavyParts.GBAction8
namespace PolygonDissection.ExteriorPortWords.Search.HeavyB.Pivots
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def prior1409 : List Block := [⟨2069,1,1599⟩,⟨5122,1,3843⟩,⟨81920,2,110592⟩,⟨173032,1,112956⟩]
theorem p1409 : CoverBook.AtBlocks record.model prior1409 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyB.Cut0.t3.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut0.t3 (by exact fun _ h => h))
def prior1414 : List Block := [⟨2069,1,1599⟩,⟨5122,1,3843⟩,⟨82856,1,112956⟩,⟨172096,2,110592⟩]
theorem p1414 : CoverBook.AtBlocks record.model prior1414 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyB.Cut0.t3.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut0.t3 (by exact fun _ h => h))
def prior1415 : List Block := [⟨2069,1,1599⟩,⟨5184,1,28416⟩,⟨8194,2,196611⟩,⟨246696,1,223548⟩]
private def terminal1415 : RejectedPartition record.model := ⟨HeavyB.U304To319.c306,HeavyB.U304To319.rejects _ (by decide +kernel)⟩
theorem p1415 : CoverBook.AtBlocks record.model prior1415 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=terminal1415.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1415 (by exact fun _ h => h))
def prior1418 : List Block := [⟨2069,1,1599⟩,⟨5184,1,28416⟩,⟨9130,1,198975⟩,⟨245760,2,221184⟩]
private def terminal1418 : RejectedPartition record.model := ⟨HeavyB.U320To335.c320,HeavyB.U320To335.rejects _ (by decide +kernel)⟩
theorem p1418 : CoverBook.AtBlocks record.model prior1418 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=terminal1418.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1418 (by exact fun _ h => h))
def prior1419 : List Block := [⟨2069,1,1599⟩,⟨5184,1,28416⟩,⟨65536,2,98304⟩,⟨189354,1,125247⟩]
private def terminal1419 : RejectedPartition record.model := ⟨HeavyB.U368To383.c375,HeavyB.U368To383.rejects _ (by decide +kernel)⟩
theorem p1419 : CoverBook.AtBlocks record.model prior1419 :=
  FamilyAction.fromSubset GBAction1.act (dest:=terminal1419.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1419 (by exact fun _ h => h))
def prior1422 : List Block := [⟨2069,1,1599⟩,⟨5184,1,28416⟩,⟨66442,1,100623⟩,⟨188448,2,122928⟩]
private def terminal1422 : RejectedPartition record.model := ⟨HeavyB.U352To367.c367,HeavyB.U352To367.rejects _ (by decide +kernel)⟩
theorem p1422 : CoverBook.AtBlocks record.model prior1422 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=terminal1422.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1422 (by exact fun _ h => h))
def prior1423 : List Block := [⟨2069,1,1599⟩,⟨5386,1,4047⟩,⟨8224,2,196656⟩,⟨213696,1,219584⟩]
private def next1423 : List Block := [⟨32768,2,20480⟩]
theorem p1423 : CoverBook.AtBlocks record.model prior1423 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 15)) (next:=next1423) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction2.act (prior:=⟨32768,2,20480⟩::prior1423) (dest:=prior401) (by decide +kernel) p401),(by simp)⟩)
def prior1424 : List Block := [⟨2069,1,1599⟩,⟨5386,1,4047⟩,⟨8224,2,196656⟩,⟨246464,1,199104⟩]
private def terminal1424 : RejectedPartition record.model := ⟨HeavyB.U272To287.c279,HeavyB.U272To287.rejects _ (by decide +kernel)⟩
theorem p1424 : CoverBook.AtBlocks record.model prior1424 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=terminal1424.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1424 (by exact fun _ h => h))
def prior1431 : List Block := [⟨2069,1,1599⟩,⟨5386,1,4047⟩,⟨16384,2,12288⟩,⟨230080,1,211392⟩]
private def next1431 : List Block := [⟨8224,2,196656⟩]
theorem p1431 : CoverBook.AtBlocks record.model prior1431 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next1431) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨8224,2,196656⟩::prior1431) (dest:=prior401) (by decide +kernel) p401),(by simp)⟩)
def prior1432 : List Block := [⟨2069,1,1599⟩,⟨5386,1,4047⟩,⟨16384,2,12288⟩,⟨238304,1,14832⟩]
private def terminal1432 : RejectedPartition record.model := ⟨HeavyB.U288To303.c295,HeavyB.U288To303.rejects _ (by decide +kernel)⟩
theorem p1432 : CoverBook.AtBlocks record.model prior1432 :=
  FamilyAction.fromSubset GBAction2.act (dest:=terminal1432.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1432 (by exact fun _ h => h))
def prior1436 : List Block := [⟨2069,1,1599⟩,⟨5386,1,4047⟩,⟨24608,2,208944⟩,⟨66240,1,125376⟩]
private def next1436 : List Block := [⟨163840,2,184320⟩]
theorem p1436 : CoverBook.AtBlocks record.model prior1436 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 15)) (next:=next1436) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨163840,2,184320⟩::prior1436) (dest:=prior407) (by decide +kernel) p407),(by simp)⟩)
def prior1437 : List Block := [⟨2069,1,1599⟩,⟨5386,1,4047⟩,⟨24608,2,208944⟩,⟨230080,1,211392⟩]
private def terminal1437 : RejectedPartition record.model := ⟨HeavyB.U272To287.c285,HeavyB.U272To287.rejects _ (by decide +kernel)⟩
theorem p1437 : CoverBook.AtBlocks record.model prior1437 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=terminal1437.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1437 (by exact fun _ h => h))
def prior1439 : List Block := [⟨2069,1,1599⟩,⟨5386,1,4047⟩,⟨65536,2,98304⟩,⟨189152,1,100848⟩]
private def terminal1439 : RejectedPartition record.model := ⟨HeavyB.U288To303.c294,HeavyB.U288To303.rejects _ (by decide +kernel)⟩
theorem p1439 : CoverBook.AtBlocks record.model prior1439 :=
  FamilyAction.fromSubset GBAction1.act (dest:=terminal1439.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1439 (by exact fun _ h => h))
def prior1442 : List Block := [⟨2069,1,1599⟩,⟨5386,1,4047⟩,⟨66240,1,125376⟩,⟨147456,2,176128⟩]
private def next1442 : List Block := [⟨40992,2,217136⟩]
theorem p1442 : CoverBook.AtBlocks record.model prior1442 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next1442) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction2.act (prior:=⟨40992,2,217136⟩::prior1442) (dest:=prior407) (by decide +kernel) p407),(by simp)⟩)
def prior1443 : List Block := [⟨2069,1,1599⟩,⟨5386,1,4047⟩,⟨66240,1,125376⟩,⟨188448,2,122928⟩]
private def terminal1443 : RejectedPartition record.model := ⟨HeavyB.U288To303.c293,HeavyB.U288To303.rejects _ (by decide +kernel)⟩
theorem p1443 : CoverBook.AtBlocks record.model prior1443 :=
  FamilyAction.fromSubset GBAction1.act (dest:=terminal1443.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1443 (by exact fun _ h => h))
def prior1451 : List Block := [⟨2069,1,1599⟩,⟨8194,2,196611⟩,⟨16384,2,12288⟩,⟨230080,1,211392⟩]
private def next1451 : List Block := [⟨264,2,204⟩,⟨5128,1,3852⟩,⟨5416,1,4092⟩]
theorem p1451 : CoverBook.AtBlocks record.model prior1451 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 3)) (next:=next1451) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GBAction16.act GBAction8.act) (prior:=⟨264,2,204⟩::prior1451) (dest:=prior164) (by decide +kernel) p164),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GBAction16.act GBAction8.act) (prior:=⟨5128,1,3852⟩::prior1451) (dest:=prior375) (by decide +kernel) p375),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction8.act (prior:=⟨5416,1,4092⟩::prior1451) (dest:=prior401) (by decide +kernel) p401),(by simp)⟩)⟩)⟩)
def prior1452 : List Block := [⟨2069,1,1599⟩,⟨8194,2,196611⟩,⟨16384,2,12288⟩,⟨230344,1,211212⟩]
private def next1452 : List Block := [⟨5152,1,3888⟩]
theorem p1452 : CoverBook.AtBlocks record.model prior1452 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next1452) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction16.act (prior:=⟨5152,1,3888⟩::prior1452) (dest:=prior376) (by decide +kernel) p376),(by simp)⟩)
def prior1453 : List Block := [⟨2069,1,1599⟩,⟨8194,2,196611⟩,⟨16648,2,12492⟩,⟨230080,1,211392⟩]
private def next1453 : List Block := [⟨5152,1,3888⟩]
theorem p1453 : CoverBook.AtBlocks record.model prior1453 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next1453) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction16.act (prior:=⟨5152,1,3888⟩::prior1453) (dest:=prior377) (by decide +kernel) p377),(by simp)⟩)
def prior1456 : List Block := [⟨2069,1,1599⟩,⟨8194,2,196611⟩,⟨17320,1,14652⟩,⟨234560,1,212736⟩]
private def terminal1456 : RejectedPartition record.model := ⟨HeavyB.U288To303.c303,HeavyB.U288To303.rejects _ (by decide +kernel)⟩
theorem p1456 : CoverBook.AtBlocks record.model prior1456 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=terminal1456.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1456 (by exact fun _ h => h))
def prior1457 : List Block := [⟨2069,1,1599⟩,⟨8194,2,196611⟩,⟨21512,1,16140⟩,⟨230080,1,211392⟩]
private def next1457 : List Block := [⟨288,2,240⟩]
theorem p1457 : CoverBook.AtBlocks record.model prior1457 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next1457) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction16.act (prior:=⟨288,2,240⟩::prior1457) (dest:=prior166) (by decide +kernel) p166),(by simp)⟩)
def prior1458 : List Block := [⟨2069,1,1599⟩,⟨8194,2,196611⟩,⟨21512,1,16140⟩,⟨230368,1,211248⟩]
private def terminal1458 : RejectedPartition record.model := ⟨HeavyB.U304To319.c304,HeavyB.U304To319.rejects _ (by decide +kernel)⟩
theorem p1458 : CoverBook.AtBlocks record.model prior1458 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=terminal1458.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1458 (by exact fun _ h => h))
def prior1459 : List Block := [⟨2069,1,1599⟩,⟨8194,2,196611⟩,⟨21800,1,16380⟩,⟨230080,1,211392⟩]
private def terminal1459 : RejectedPartition record.model := ⟨HeavyB.U304To319.c305,HeavyB.U304To319.rejects _ (by decide +kernel)⟩
theorem p1459 : CoverBook.AtBlocks record.model prior1459 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=terminal1459.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1459 (by exact fun _ h => h))
def prior1463 : List Block := [⟨2069,1,1599⟩,⟨8256,2,221184⟩,⟨82826,1,112911⟩,⟨168992,1,188208⟩]
private def terminal1463 : RejectedPartition record.model := ⟨HeavyB.U368To383.c374,HeavyB.U368To383.rejects _ (by decide +kernel)⟩
theorem p1463 : CoverBook.AtBlocks record.model prior1463 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=terminal1463.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1463 (by exact fun _ h => h))
def prior1464 : List Block := [⟨2069,1,1599⟩,⟨8458,2,196815⟩,⟨16384,2,12288⟩,⟨230080,1,211392⟩]
private def next1464 : List Block := [⟨5152,1,3888⟩]
theorem p1464 : CoverBook.AtBlocks record.model prior1464 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next1464) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction8.act (prior:=⟨5152,1,3888⟩::prior1464) (dest:=prior381) (by decide +kernel) p381),(by simp)⟩)
end PolygonDissection.ExteriorPortWords.Search.HeavyB.Pivots
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyB.Pivots.p1464
