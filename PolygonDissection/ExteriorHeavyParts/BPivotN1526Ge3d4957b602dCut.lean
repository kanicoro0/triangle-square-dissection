import PolygonDissection.ExteriorFamilyAction
import PolygonDissection.ExteriorHeavyParts.BData
import PolygonDissection.ExteriorHeavyParts.BPivotCut3
import PolygonDissection.ExteriorHeavyParts.BPivotN164Ga5551b3f2b4aCut
import PolygonDissection.ExteriorHeavyParts.BPivotN361G5b416853f4ffCut
import PolygonDissection.ExteriorHeavyParts.BU352To367
import PolygonDissection.ExteriorHeavyParts.GBAction1
import PolygonDissection.ExteriorHeavyParts.GBAction8
namespace PolygonDissection.ExteriorPortWords.Search.HeavyB.Pivots
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def prior1526 : List Block := [⟨2069,1,1599⟩,⟨24842,2,209103⟩,⟨66240,1,125376⟩,⟨163840,2,184320⟩]
private def next1526 : List Block := [⟨5152,1,3888⟩]
theorem p1526 : CoverBook.AtBlocks record.model prior1526 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next1526) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction8.act (prior:=⟨5152,1,3888⟩::prior1526) (dest:=prior399) (by decide +kernel) p399),(by simp)⟩)
def prior1527 : List Block := [⟨2069,1,1599⟩,⟨24842,2,209103⟩,⟨66240,1,125376⟩,⟨168992,1,188208⟩]
private def terminal1527 : RejectedPartition record.model := ⟨HeavyB.U352To367.c352,HeavyB.U352To367.rejects _ (by decide +kernel)⟩
theorem p1527 : CoverBook.AtBlocks record.model prior1527 :=
  FamilyAction.fromSubset GBAction1.act (dest:=terminal1527.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1527 (by exact fun _ h => h))
def prior1532 : List Block := [⟨2069,1,1599⟩,⟨25514,1,211263⟩,⟨70720,1,126720⟩,⟨163840,2,184320⟩]
private def terminal1532 : RejectedPartition record.model := ⟨HeavyB.U352To367.c356,HeavyB.U352To367.rejects _ (by decide +kernel)⟩
theorem p1532 : CoverBook.AtBlocks record.model prior1532 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=terminal1532.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1532 (by exact fun _ h => h))
def prior1534 : List Block := [⟨2069,1,1599⟩,⟨29706,1,212751⟩,⟨66240,1,125376⟩,⟨163840,2,184320⟩]
private def next1534 : List Block := [⟨288,2,240⟩]
theorem p1534 : CoverBook.AtBlocks record.model prior1534 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next1534) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction8.act (prior:=⟨288,2,240⟩::prior1534) (dest:=prior182) (by decide +kernel) p182),(by simp)⟩)
def prior1535 : List Block := [⟨2069,1,1599⟩,⟨29706,1,212751⟩,⟨66240,1,125376⟩,⟨164128,2,184560⟩]
private def terminal1535 : RejectedPartition record.model := ⟨HeavyB.U352To367.c358,HeavyB.U352To367.rejects _ (by decide +kernel)⟩
theorem p1535 : CoverBook.AtBlocks record.model prior1535 :=
  FamilyAction.fromSubset GBAction1.act (dest:=terminal1535.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1535 (by exact fun _ h => h))
def prior1536 : List Block := [⟨2069,1,1599⟩,⟨29706,1,212751⟩,⟨66528,1,125232⟩,⟨163840,2,184320⟩]
private def terminal1536 : RejectedPartition record.model := ⟨HeavyB.U352To367.c357,HeavyB.U352To367.rejects _ (by decide +kernel)⟩
theorem p1536 : CoverBook.AtBlocks record.model prior1536 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=terminal1536.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1536 (by exact fun _ h => h))
def prior1537 : List Block := [⟨2069,1,1599⟩,⟨29994,1,212991⟩,⟨66240,1,125376⟩,⟨163840,2,184320⟩]
private def terminal1537 : RejectedPartition record.model := ⟨HeavyB.U352To367.c360,HeavyB.U352To367.rejects _ (by decide +kernel)⟩
theorem p1537 : CoverBook.AtBlocks record.model prior1537 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=terminal1537.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1537 (by exact fun _ h => h))
def prior1540 : List Block := [⟨2327,1,1788⟩,⟨5128,1,3852⟩,⟨8256,2,221184⟩,⟨82592,1,113136⟩]
theorem p1540 : CoverBook.AtBlocks record.model prior1540 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyB.Cut3.t2.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut3.t2 (by exact fun _ h => h))
def prior1541 : List Block := [⟨2327,1,1788⟩,⟨5128,1,3852⟩,⟨8256,2,221184⟩,⟨246432,1,223728⟩]
theorem p1541 : CoverBook.AtBlocks record.model prior1541 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyB.Cut3.t2.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut3.t2 (by exact fun _ h => h))
def prior1542 : List Block := [⟨2327,1,1788⟩,⟨5128,1,3852⟩,⟨8928,1,223728⟩,⟨81920,2,110592⟩]
theorem p1542 : CoverBook.AtBlocks record.model prior1542 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyB.Cut3.t2.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut3.t2 (by exact fun _ h => h))
def prior1543 : List Block := [⟨2327,1,1788⟩,⟨5128,1,3852⟩,⟨8928,1,223728⟩,⟨245760,2,221184⟩]
theorem p1543 : CoverBook.AtBlocks record.model prior1543 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyB.Cut3.t2.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut3.t2 (by exact fun _ h => h))
def prior1544 : List Block := [⟨2327,1,1788⟩,⟨5128,1,3852⟩,⟨16384,2,12288⟩,⟨66208,1,100848⟩]
theorem p1544 : CoverBook.AtBlocks record.model prior1544 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyB.Cut3.t2.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut3.t2 (by exact fun _ h => h))
def prior1545 : List Block := [⟨2327,1,1788⟩,⟨5128,1,3852⟩,⟨16384,2,12288⟩,⟨107232,1,178672⟩]
theorem p1545 : CoverBook.AtBlocks record.model prior1545 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyB.Cut3.t2.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut3.t2 (by exact fun _ h => h))
def prior1546 : List Block := [⟨2327,1,1788⟩,⟨5128,1,3852⟩,⟨16384,2,12288⟩,⟨230080,1,211392⟩]
theorem p1546 : CoverBook.AtBlocks record.model prior1546 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyB.Cut3.t2.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut3.t2 (by exact fun _ h => h))
def prior1547 : List Block := [⟨2327,1,1788⟩,⟨5128,1,3852⟩,⟨16384,2,12288⟩,⟨238304,1,14832⟩]
theorem p1547 : CoverBook.AtBlocks record.model prior1547 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyB.Cut3.t2.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut3.t2 (by exact fun _ h => h))
def prior1548 : List Block := [⟨2327,1,1788⟩,⟨5128,1,3852⟩,⟨17056,1,14832⟩,⟨65536,2,98304⟩]
theorem p1548 : CoverBook.AtBlocks record.model prior1548 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyB.Cut3.t2.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut3.t2 (by exact fun _ h => h))
def prior1549 : List Block := [⟨2327,1,1788⟩,⟨5128,1,3852⟩,⟨17056,1,14832⟩,⟨106560,2,176128⟩]
theorem p1549 : CoverBook.AtBlocks record.model prior1549 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyB.Cut3.t2.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut3.t2 (by exact fun _ h => h))
def prior1550 : List Block := [⟨2327,1,1788⟩,⟨5128,1,3852⟩,⟨17056,1,14832⟩,⟨237632,2,12288⟩]
theorem p1550 : CoverBook.AtBlocks record.model prior1550 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyB.Cut3.t2.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut3.t2 (by exact fun _ h => h))
def prior1553 : List Block := [⟨2327,1,1788⟩,⟨5128,1,3852⟩,⟨65536,2,98304⟩,⟨156384,1,121328⟩]
theorem p1553 : CoverBook.AtBlocks record.model prior1553 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyB.Cut3.t2.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut3.t2 (by exact fun _ h => h))
def prior1554 : List Block := [⟨2327,1,1788⟩,⟨5128,1,3852⟩,⟨65536,2,98304⟩,⟨189152,1,100848⟩]
theorem p1554 : CoverBook.AtBlocks record.model prior1554 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyB.Cut3.t2.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut3.t2 (by exact fun _ h => h))
def prior1555 : List Block := [⟨2327,1,1788⟩,⟨5128,1,3852⟩,⟨66208,1,100848⟩,⟨155712,2,118784⟩]
theorem p1555 : CoverBook.AtBlocks record.model prior1555 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyB.Cut3.t2.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut3.t2 (by exact fun _ h => h))
def prior1556 : List Block := [⟨2327,1,1788⟩,⟨5128,1,3852⟩,⟨66208,1,100848⟩,⟨188480,2,98304⟩]
theorem p1556 : CoverBook.AtBlocks record.model prior1556 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyB.Cut3.t2.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut3.t2 (by exact fun _ h => h))
def prior1557 : List Block := [⟨2327,1,1788⟩,⟨5128,1,3852⟩,⟨66240,1,125376⟩,⟨147456,2,176128⟩]
theorem p1557 : CoverBook.AtBlocks record.model prior1557 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyB.Cut3.t2.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut3.t2 (by exact fun _ h => h))
def prior1559 : List Block := [⟨2327,1,1788⟩,⟨5128,1,3852⟩,⟨81920,2,110592⟩,⟨164512,1,186864⟩]
theorem p1559 : CoverBook.AtBlocks record.model prior1559 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyB.Cut3.t2.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut3.t2 (by exact fun _ h => h))
end PolygonDissection.ExteriorPortWords.Search.HeavyB.Pivots
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyB.Pivots.p1559
