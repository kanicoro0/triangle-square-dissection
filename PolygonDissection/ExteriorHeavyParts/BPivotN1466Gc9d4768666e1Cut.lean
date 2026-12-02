import PolygonDissection.ExteriorFamilyAction
import PolygonDissection.ExteriorHeavyParts.BData
import PolygonDissection.ExteriorHeavyParts.BPivotCut1
import PolygonDissection.ExteriorHeavyParts.BPivotCut2
import PolygonDissection.ExteriorHeavyParts.BPivotN164Ga5551b3f2b4aCut
import PolygonDissection.ExteriorHeavyParts.BPivotN361G5b416853f4ffCut
import PolygonDissection.ExteriorHeavyParts.BU304To319
import PolygonDissection.ExteriorHeavyParts.BU320To335
import PolygonDissection.ExteriorHeavyParts.BU336To351
import PolygonDissection.ExteriorHeavyParts.BU352To367
import PolygonDissection.ExteriorHeavyParts.BU368To383
import PolygonDissection.ExteriorHeavyParts.GBAction1
import PolygonDissection.ExteriorHeavyParts.GBAction16
import PolygonDissection.ExteriorHeavyParts.GBAction2
import PolygonDissection.ExteriorHeavyParts.GBAction8
namespace PolygonDissection.ExteriorPortWords.Search.HeavyB.Pivots
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def prior1466 : List Block := [⟨2069,1,1599⟩,⟨8458,2,196815⟩,⟨21536,1,16176⟩,⟨230080,1,211392⟩]
private def terminal1466 : RejectedPartition record.model := ⟨HeavyB.U304To319.c309,HeavyB.U304To319.rejects _ (by decide +kernel)⟩
theorem p1466 : CoverBook.AtBlocks record.model prior1466 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=terminal1466.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1466 (by exact fun _ h => h))
def prior1468 : List Block := [⟨2069,1,1599⟩,⟨8514,2,221379⟩,⟨82568,1,113100⟩,⟨168992,1,188208⟩]
theorem p1468 : CoverBook.AtBlocks record.model prior1468 :=
  FamilyAction.fromSubset (FamilyAction.comp GBAction16.act GBAction16.act) (dest:=HeavyB.Cut2.t1.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut2.t1 (by exact fun _ h => h))
def prior1476 : List Block := [⟨2069,1,1599⟩,⟨9130,1,198975⟩,⟨16384,2,12288⟩,⟨234560,1,212736⟩]
private def terminal1476 : RejectedPartition record.model := ⟨HeavyB.U320To335.c321,HeavyB.U320To335.rejects _ (by decide +kernel)⟩
theorem p1476 : CoverBook.AtBlocks record.model prior1476 :=
  FamilyAction.fromSubset GBAction2.act (dest:=terminal1476.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1476 (by exact fun _ h => h))
def prior1477 : List Block := [⟨2069,1,1599⟩,⟨9162,1,223503⟩,⟨81920,2,110592⟩,⟨168992,1,188208⟩]
private def terminal1477 : RejectedPartition record.model := ⟨HeavyB.U320To335.c322,HeavyB.U320To335.rejects _ (by decide +kernel)⟩
theorem p1477 : CoverBook.AtBlocks record.model prior1477 :=
  FamilyAction.fromSubset (FamilyAction.comp GBAction1.act GBAction2.act) (dest:=terminal1477.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1477 (by exact fun _ h => h))
def prior1478 : List Block := [⟨2069,1,1599⟩,⟨13322,1,200463⟩,⟨16384,2,12288⟩,⟨230080,1,211392⟩]
private def next1478 : List Block := [⟨288,2,240⟩]
theorem p1478 : CoverBook.AtBlocks record.model prior1478 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next1478) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction8.act (prior:=⟨288,2,240⟩::prior1478) (dest:=prior170) (by decide +kernel) p170),(by simp)⟩)
def prior1479 : List Block := [⟨2069,1,1599⟩,⟨13322,1,200463⟩,⟨16384,2,12288⟩,⟨230368,1,211248⟩]
private def terminal1479 : RejectedPartition record.model := ⟨HeavyB.U320To335.c325,HeavyB.U320To335.rejects _ (by decide +kernel)⟩
theorem p1479 : CoverBook.AtBlocks record.model prior1479 :=
  FamilyAction.fromSubset GBAction2.act (dest:=terminal1479.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1479 (by exact fun _ h => h))
def prior1480 : List Block := [⟨2069,1,1599⟩,⟨13322,1,200463⟩,⟨16672,2,12528⟩,⟨230080,1,211392⟩]
private def terminal1480 : RejectedPartition record.model := ⟨HeavyB.U320To335.c323,HeavyB.U320To335.rejects _ (by decide +kernel)⟩
theorem p1480 : CoverBook.AtBlocks record.model prior1480 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=terminal1480.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1480 (by exact fun _ h => h))
def prior1483 : List Block := [⟨2069,1,1599⟩,⟨13378,1,225027⟩,⟨81920,2,110592⟩,⟨164776,1,186684⟩]
private def terminal1483 : RejectedPartition record.model := ⟨HeavyB.U320To335.c329,HeavyB.U320To335.rejects _ (by decide +kernel)⟩
theorem p1483 : CoverBook.AtBlocks record.model prior1483 :=
  FamilyAction.fromSubset (FamilyAction.comp GBAction1.act GBAction2.act) (dest:=terminal1483.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1483 (by exact fun _ h => h))
def prior1485 : List Block := [⟨2069,1,1599⟩,⟨13610,1,200703⟩,⟨16384,2,12288⟩,⟨230080,1,211392⟩]
private def terminal1485 : RejectedPartition record.model := ⟨HeavyB.U320To335.c331,HeavyB.U320To335.rejects _ (by decide +kernel)⟩
theorem p1485 : CoverBook.AtBlocks record.model prior1485 :=
  FamilyAction.fromSubset GBAction2.act (dest:=terminal1485.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1485 (by exact fun _ h => h))
def prior1491 : List Block := [⟨2069,1,1599⟩,⟨16384,2,12288⟩,⟨66442,1,100623⟩,⟨177248,1,114480⟩]
private def terminal1491 : RejectedPartition record.model := ⟨HeavyB.U352To367.c366,HeavyB.U352To367.rejects _ (by decide +kernel)⟩
theorem p1491 : CoverBook.AtBlocks record.model prior1491 :=
  FamilyAction.fromSubset GBAction2.act (dest:=terminal1491.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1491 (by exact fun _ h => h))
def prior1493 : List Block := [⟨2069,1,1599⟩,⟨16384,2,12288⟩,⟨70658,1,102147⟩,⟨173032,1,112956⟩]
private def terminal1493 : RejectedPartition record.model := ⟨HeavyB.U368To383.c368,HeavyB.U368To383.rejects _ (by decide +kernel)⟩
theorem p1493 : CoverBook.AtBlocks record.model prior1493 :=
  FamilyAction.fromSubset GBAction2.act (dest:=terminal1493.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1493 (by exact fun _ h => h))
def prior1505 : List Block := [⟨2069,1,1599⟩,⟨17026,1,14787⟩,⟨70664,1,102156⟩,⟨172384,2,110832⟩]
theorem p1505 : CoverBook.AtBlocks record.model prior1505 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyB.Cut1.t2.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut1.t2 (by exact fun _ h => h))
def prior1507 : List Block := [⟨2069,1,1599⟩,⟨17290,1,14607⟩,⟨65536,2,98304⟩,⟨177248,1,114480⟩]
private def terminal1507 : RejectedPartition record.model := ⟨HeavyB.U336To351.c340,HeavyB.U336To351.rejects _ (by decide +kernel)⟩
theorem p1507 : CoverBook.AtBlocks record.model prior1507 :=
  FamilyAction.fromSubset GBAction1.act (dest:=terminal1507.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1507 (by exact fun _ h => h))
def prior1508 : List Block := [⟨2069,1,1599⟩,⟨17290,1,14607⟩,⟨70688,1,102192⟩,⟨172096,2,110592⟩]
private def terminal1508 : RejectedPartition record.model := ⟨HeavyB.U336To351.c339,HeavyB.U336To351.rejects _ (by decide +kernel)⟩
theorem p1508 : CoverBook.AtBlocks record.model prior1508 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=terminal1508.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1508 (by exact fun _ h => h))
def prior1510 : List Block := [⟨2069,1,1599⟩,⟨21506,1,16131⟩,⟨65536,2,98304⟩,⟨173032,1,112956⟩]
private def terminal1510 : RejectedPartition record.model := ⟨HeavyB.U336To351.c344,HeavyB.U336To351.rejects _ (by decide +kernel)⟩
theorem p1510 : CoverBook.AtBlocks record.model prior1510 :=
  FamilyAction.fromSubset GBAction1.act (dest:=terminal1510.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1510 (by exact fun _ h => h))
def prior1513 : List Block := [⟨2069,1,1599⟩,⟨21506,1,16131⟩,⟨66184,1,100812⟩,⟨172384,2,110832⟩]
theorem p1513 : CoverBook.AtBlocks record.model prior1513 :=
  FamilyAction.fromSubset (FamilyAction.comp GBAction16.act GBAction16.act) (dest:=HeavyB.Cut2.t0.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut2.t0 (by exact fun _ h => h))
def prior1514 : List Block := [⟨2069,1,1599⟩,⟨21506,1,16131⟩,⟨66472,1,100668⟩,⟨172096,2,110592⟩]
private def terminal1514 : RejectedPartition record.model := ⟨HeavyB.U336To351.c343,HeavyB.U336To351.rejects _ (by decide +kernel)⟩
theorem p1514 : CoverBook.AtBlocks record.model prior1514 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=terminal1514.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1514 (by exact fun _ h => h))
def prior1518 : List Block := [⟨2069,1,1599⟩,⟨24578,2,208899⟩,⟨66240,1,125376⟩,⟨163840,2,184320⟩]
private def next1518 : List Block := [⟨264,2,204⟩,⟨5128,1,3852⟩,⟨5416,1,4092⟩]
theorem p1518 : CoverBook.AtBlocks record.model prior1518 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 3)) (next:=next1518) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GBAction16.act GBAction8.act) (prior:=⟨264,2,204⟩::prior1518) (dest:=prior178) (by decide +kernel) p178),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GBAction16.act GBAction8.act) (prior:=⟨5128,1,3852⟩::prior1518) (dest:=prior396) (by decide +kernel) p396),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction8.act (prior:=⟨5416,1,4092⟩::prior1518) (dest:=prior407) (by decide +kernel) p407),(by simp)⟩)⟩)⟩)
def prior1519 : List Block := [⟨2069,1,1599⟩,⟨24578,2,208899⟩,⟨66240,1,125376⟩,⟨164104,2,184524⟩]
private def next1519 : List Block := [⟨5152,1,3888⟩]
theorem p1519 : CoverBook.AtBlocks record.model prior1519 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next1519) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction16.act (prior:=⟨5152,1,3888⟩::prior1519) (dest:=prior397) (by decide +kernel) p397),(by simp)⟩)
def prior1520 : List Block := [⟨2069,1,1599⟩,⟨24578,2,208899⟩,⟨66240,1,125376⟩,⟨168968,1,188172⟩]
private def next1520 : List Block := [⟨288,2,240⟩]
theorem p1520 : CoverBook.AtBlocks record.model prior1520 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next1520) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction16.act (prior:=⟨288,2,240⟩::prior1520) (dest:=prior179) (by decide +kernel) p179),(by simp)⟩)
def prior1521 : List Block := [⟨2069,1,1599⟩,⟨24578,2,208899⟩,⟨66240,1,125376⟩,⟨169256,1,188412⟩]
private def terminal1521 : RejectedPartition record.model := ⟨HeavyB.U336To351.c350,HeavyB.U336To351.rejects _ (by decide +kernel)⟩
theorem p1521 : CoverBook.AtBlocks record.model prior1521 :=
  FamilyAction.fromSubset GBAction1.act (dest:=terminal1521.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1521 (by exact fun _ h => h))
def prior1522 : List Block := [⟨2069,1,1599⟩,⟨24578,2,208899⟩,⟨66504,1,125196⟩,⟨163840,2,184320⟩]
private def next1522 : List Block := [⟨5152,1,3888⟩]
theorem p1522 : CoverBook.AtBlocks record.model prior1522 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next1522) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction16.act (prior:=⟨5152,1,3888⟩::prior1522) (dest:=prior398) (by decide +kernel) p398),(by simp)⟩)
def prior1523 : List Block := [⟨2069,1,1599⟩,⟨24578,2,208899⟩,⟨66504,1,125196⟩,⟨168992,1,188208⟩]
private def terminal1523 : RejectedPartition record.model := ⟨HeavyB.U336To351.c347,HeavyB.U336To351.rejects _ (by decide +kernel)⟩
theorem p1523 : CoverBook.AtBlocks record.model prior1523 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=terminal1523.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1523 (by exact fun _ h => h))
def prior1524 : List Block := [⟨2069,1,1599⟩,⟨24578,2,208899⟩,⟨70720,1,126720⟩,⟨164776,1,186684⟩]
private def terminal1524 : RejectedPartition record.model := ⟨HeavyB.U336To351.c349,HeavyB.U336To351.rejects _ (by decide +kernel)⟩
theorem p1524 : CoverBook.AtBlocks record.model prior1524 :=
  FamilyAction.fromSubset GBAction1.act (dest:=terminal1524.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1524 (by exact fun _ h => h))
end PolygonDissection.ExteriorPortWords.Search.HeavyB.Pivots
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyB.Pivots.p1524
