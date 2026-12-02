import PolygonDissection.ExteriorFamilyAction
import PolygonDissection.ExteriorHeavyParts.BData
import PolygonDissection.ExteriorHeavyParts.BPivotCut3
import PolygonDissection.ExteriorHeavyParts.BPivotN310G923b58523a8dCut
import PolygonDissection.ExteriorHeavyParts.BPivotN361G5b416853f4ffCut
import PolygonDissection.ExteriorHeavyParts.BPivotN414G7897c8f296bbCut
import PolygonDissection.ExteriorHeavyParts.BU448To463
import PolygonDissection.ExteriorHeavyParts.BU464To479
import PolygonDissection.ExteriorHeavyParts.BU480To495
import PolygonDissection.ExteriorHeavyParts.BU496To511
import PolygonDissection.ExteriorHeavyParts.GBAction1
import PolygonDissection.ExteriorHeavyParts.GBAction16
import PolygonDissection.ExteriorHeavyParts.GBAction2
import PolygonDissection.ExteriorHeavyParts.GBAction4
import PolygonDissection.ExteriorHeavyParts.GBAction8
namespace PolygonDissection.ExteriorPortWords.Search.HeavyB.Pivots
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def prior1560 : List Block := [⟨2327,1,1788⟩,⟨5128,1,3852⟩,⟨81920,2,110592⟩,⟨172768,1,113136⟩]
theorem p1560 : CoverBook.AtBlocks record.model prior1560 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyB.Cut3.t2.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut3.t2 (by exact fun _ h => h))
def prior1561 : List Block := [⟨2327,1,1788⟩,⟨5128,1,3852⟩,⟨82592,1,113136⟩,⟨172096,2,110592⟩]
theorem p1561 : CoverBook.AtBlocks record.model prior1561 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyB.Cut3.t2.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut3.t2 (by exact fun _ h => h))
def prior1562 : List Block := [⟨2327,1,1788⟩,⟨5184,1,28416⟩,⟨8200,2,196620⟩,⟨246432,1,223728⟩]
private def terminal1562 : RejectedPartition record.model := ⟨HeavyB.U448To463.c461,HeavyB.U448To463.rejects _ (by decide +kernel)⟩
theorem p1562 : CoverBook.AtBlocks record.model prior1562 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=terminal1562.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1562 (by exact fun _ h => h))
def prior1563 : List Block := [⟨2327,1,1788⟩,⟨5184,1,28416⟩,⟨8872,1,199164⟩,⟨245760,2,221184⟩]
private def terminal1563 : RejectedPartition record.model := ⟨HeavyB.U464To479.c464,HeavyB.U464To479.rejects _ (by decide +kernel)⟩
theorem p1563 : CoverBook.AtBlocks record.model prior1563 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=terminal1563.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1563 (by exact fun _ h => h))
def prior1564 : List Block := [⟨2327,1,1788⟩,⟨5184,1,28416⟩,⟨65536,2,98304⟩,⟨189096,1,125436⟩]
private def terminal1564 : RejectedPartition record.model := ⟨HeavyB.U496To511.c502,HeavyB.U496To511.rejects _ (by decide +kernel)⟩
theorem p1564 : CoverBook.AtBlocks record.model prior1564 :=
  FamilyAction.fromSubset GBAction1.act (dest:=terminal1564.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1564 (by exact fun _ h => h))
def prior1565 : List Block := [⟨2327,1,1788⟩,⟨5184,1,28416⟩,⟨66184,1,100812⟩,⟨188448,2,122928⟩]
private def terminal1565 : RejectedPartition record.model := ⟨HeavyB.U480To495.c490,HeavyB.U480To495.rejects _ (by decide +kernel)⟩
theorem p1565 : CoverBook.AtBlocks record.model prior1565 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=terminal1565.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1565 (by exact fun _ h => h))
def prior1566 : List Block := [⟨2327,1,1788⟩,⟨8200,2,196620⟩,⟨16384,2,12288⟩,⟨34368,1,12928⟩]
private def next1566 : List Block := [⟨200864,1,197744⟩]
theorem p1566 : CoverBook.AtBlocks record.model prior1566 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next1566) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨200864,1,197744⟩::prior1566) (dest:=prior415) (by decide +kernel) p415),(by simp)⟩)
def prior1567 : List Block := [⟨2327,1,1788⟩,⟨8200,2,196620⟩,⟨16384,2,12288⟩,⟨198176,1,197296⟩]
private def next1567 : List Block := [⟨37056,1,13376⟩]
theorem p1567 : CoverBook.AtBlocks record.model prior1567 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 6)) (next:=next1567) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction4.act (prior:=⟨37056,1,13376⟩::prior1567) (dest:=prior415) (by decide +kernel) p415),(by simp)⟩)
def prior1568 : List Block := [⟨2327,1,1788⟩,⟨8200,2,196620⟩,⟨16384,2,12288⟩,⟨230080,1,211392⟩]
private def next1568 : List Block := [⟨5152,1,3888⟩]
theorem p1568 : CoverBook.AtBlocks record.model prior1568 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next1568) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GBAction8.act GBAction16.act) (prior:=⟨5152,1,3888⟩::prior1568) (dest:=prior408) (by decide +kernel) p408),(by simp)⟩)
def prior1569 : List Block := [⟨2327,1,1788⟩,⟨8200,2,196620⟩,⟨16384,2,12288⟩,⟨230592,1,211776⟩]
private def next1569 : List Block := [⟨4640,1,3504⟩]
theorem p1569 : CoverBook.AtBlocks record.model prior1569 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next1569) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GBAction4.act GBAction16.act) (prior:=⟨4640,1,3504⟩::prior1569) (dest:=prior359) (by decide +kernel) p359),(by simp)⟩)
def prior1570 : List Block := [⟨2327,1,1788⟩,⟨8200,2,196620⟩,⟨17056,1,14832⟩,⟨234560,1,212736⟩]
private def terminal1570 : RejectedPartition record.model := ⟨HeavyB.U448To463.c454,HeavyB.U448To463.rejects _ (by decide +kernel)⟩
theorem p1570 : CoverBook.AtBlocks record.model prior1570 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=terminal1570.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1570 (by exact fun _ h => h))
def prior1571 : List Block := [⟨2327,1,1788⟩,⟨8200,2,196620⟩,⟨17568,1,15216⟩,⟨234048,1,212352⟩]
private def terminal1571 : RejectedPartition record.model := ⟨HeavyB.U448To463.c455,HeavyB.U448To463.rejects _ (by decide +kernel)⟩
theorem p1571 : CoverBook.AtBlocks record.model prior1571 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=terminal1571.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1571 (by exact fun _ h => h))
def prior1572 : List Block := [⟨2327,1,1788⟩,⟨8200,2,196620⟩,⟨17984,1,21120⟩,⟨200864,1,197744⟩]
private def next1572 : List Block := [⟨32768,2,20480⟩]
theorem p1572 : CoverBook.AtBlocks record.model prior1572 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 15)) (next:=next1572) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction2.act (prior:=⟨32768,2,20480⟩::prior1572) (dest:=prior415) (by decide +kernel) p415),(by simp)⟩)
def prior1573 : List Block := [⟨2327,1,1788⟩,⟨8200,2,196620⟩,⟨17984,1,21120⟩,⟨233632,1,218224⟩]
private def terminal1573 : RejectedPartition record.model := ⟨HeavyB.U448To463.c460,HeavyB.U448To463.rejects _ (by decide +kernel)⟩
theorem p1573 : CoverBook.AtBlocks record.model prior1573 :=
  FamilyAction.fromSubset (FamilyAction.comp GBAction2.act GBAction4.act) (dest:=terminal1573.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1573 (by exact fun _ h => h))
def prior1574 : List Block := [⟨2327,1,1788⟩,⟨8200,2,196620⟩,⟨21536,1,16176⟩,⟨230080,1,211392⟩]
private def terminal1574 : RejectedPartition record.model := ⟨HeavyB.U448To463.c456,HeavyB.U448To463.rejects _ (by decide +kernel)⟩
theorem p1574 : CoverBook.AtBlocks record.model prior1574 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=terminal1574.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1574 (by exact fun _ h => h))
def prior1575 : List Block := [⟨2327,1,1788⟩,⟨8200,2,196620⟩,⟨50720,1,25264⟩,⟨200896,1,222272⟩]
private def terminal1575 : RejectedPartition record.model := ⟨HeavyB.U448To463.c457,HeavyB.U448To463.rejects _ (by decide +kernel)⟩
theorem p1575 : CoverBook.AtBlocks record.model prior1575 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=terminal1575.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1575 (by exact fun _ h => h))
def prior1576 : List Block := [⟨2327,1,1788⟩,⟨8200,2,196620⟩,⟨50752,1,640⟩,⟨200864,1,197744⟩]
private def terminal1576 : RejectedPartition record.model := ⟨HeavyB.U448To463.c459,HeavyB.U448To463.rejects _ (by decide +kernel)⟩
theorem p1576 : CoverBook.AtBlocks record.model prior1576 :=
  FamilyAction.fromSubset GBAction4.act (dest:=terminal1576.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1576 (by exact fun _ h => h))
def prior1577 : List Block := [⟨2327,1,1788⟩,⟨8256,2,221184⟩,⟨50696,1,25228⟩,⟨200864,1,197744⟩]
private def terminal1577 : RejectedPartition record.model := ⟨HeavyB.U480To495.c488,HeavyB.U480To495.rejects _ (by decide +kernel)⟩
theorem p1577 : CoverBook.AtBlocks record.model prior1577 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=terminal1577.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1577 (by exact fun _ h => h))
def prior1578 : List Block := [⟨2327,1,1788⟩,⟨8256,2,221184⟩,⟨82568,1,113100⟩,⟨168992,1,188208⟩]
private def terminal1578 : RejectedPartition record.model := ⟨HeavyB.U496To511.c499,HeavyB.U496To511.rejects _ (by decide +kernel)⟩
theorem p1578 : CoverBook.AtBlocks record.model prior1578 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=terminal1578.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1578 (by exact fun _ h => h))
def prior1579 : List Block := [⟨2327,1,1788⟩,⟨8256,2,221184⟩,⟨83080,1,113484⟩,⟨168480,1,187824⟩]
private def terminal1579 : RejectedPartition record.model := ⟨HeavyB.U496To511.c500,HeavyB.U496To511.rejects _ (by decide +kernel)⟩
theorem p1579 : CoverBook.AtBlocks record.model prior1579 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=terminal1579.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1579 (by exact fun _ h => h))
def prior1580 : List Block := [⟨2327,1,1788⟩,⟨8872,1,199164⟩,⟨16384,2,12288⟩,⟨234560,1,212736⟩]
private def terminal1580 : RejectedPartition record.model := ⟨HeavyB.U464To479.c465,HeavyB.U464To479.rejects _ (by decide +kernel)⟩
theorem p1580 : CoverBook.AtBlocks record.model prior1580 :=
  FamilyAction.fromSubset GBAction2.act (dest:=terminal1580.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1580 (by exact fun _ h => h))
def prior1581 : List Block := [⟨2327,1,1788⟩,⟨8904,1,223692⟩,⟨81920,2,110592⟩,⟨168992,1,188208⟩]
private def terminal1581 : RejectedPartition record.model := ⟨HeavyB.U464To479.c466,HeavyB.U464To479.rejects _ (by decide +kernel)⟩
theorem p1581 : CoverBook.AtBlocks record.model prior1581 :=
  FamilyAction.fromSubset (FamilyAction.comp GBAction1.act GBAction2.act) (dest:=terminal1581.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1581 (by exact fun _ h => h))
def prior1582 : List Block := [⟨2327,1,1788⟩,⟨9384,1,199548⟩,⟨16384,2,12288⟩,⟨234048,1,212352⟩]
private def terminal1582 : RejectedPartition record.model := ⟨HeavyB.U464To479.c468,HeavyB.U464To479.rejects _ (by decide +kernel)⟩
theorem p1582 : CoverBook.AtBlocks record.model prior1582 :=
  FamilyAction.fromSubset GBAction2.act (dest:=terminal1582.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1582 (by exact fun _ h => h))
def prior1583 : List Block := [⟨2327,1,1788⟩,⟨9416,1,224076⟩,⟨81920,2,110592⟩,⟨168480,1,187824⟩]
private def terminal1583 : RejectedPartition record.model := ⟨HeavyB.U464To479.c469,HeavyB.U464To479.rejects _ (by decide +kernel)⟩
theorem p1583 : CoverBook.AtBlocks record.model prior1583 :=
  FamilyAction.fromSubset (FamilyAction.comp GBAction1.act GBAction2.act) (dest:=terminal1583.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1583 (by exact fun _ h => h))
end PolygonDissection.ExteriorPortWords.Search.HeavyB.Pivots
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyB.Pivots.p1583
