import PolygonDissection.ExteriorFamilyAction
import PolygonDissection.ExteriorHeavyParts.BData
import PolygonDissection.ExteriorHeavyParts.BPivotN361G5b416853f4ffCut
import PolygonDissection.ExteriorHeavyParts.BPivotN414G7897c8f296bbCut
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
def prior1584 : List Block := [⟨2327,1,1788⟩,⟨13352,1,200508⟩,⟨16384,2,12288⟩,⟨230080,1,211392⟩]
private def terminal1584 : RejectedPartition record.model := ⟨HeavyB.U464To479.c471,HeavyB.U464To479.rejects _ (by decide +kernel)⟩
theorem p1584 : CoverBook.AtBlocks record.model prior1584 :=
  FamilyAction.fromSubset GBAction2.act (dest:=terminal1584.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1584 (by exact fun _ h => h))
def prior1585 : List Block := [⟨2327,1,1788⟩,⟨13384,1,225036⟩,⟨81920,2,110592⟩,⟨164512,1,186864⟩]
private def terminal1585 : RejectedPartition record.model := ⟨HeavyB.U464To479.c472,HeavyB.U464To479.rejects _ (by decide +kernel)⟩
theorem p1585 : CoverBook.AtBlocks record.model prior1585 :=
  FamilyAction.fromSubset (FamilyAction.comp GBAction1.act GBAction2.act) (dest:=terminal1585.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1585 (by exact fun _ h => h))
def prior1586 : List Block := [⟨2327,1,1788⟩,⟨16384,2,12288⟩,⟨34368,1,12928⟩,⟨77992,1,164988⟩]
private def next1586 : List Block := [⟨131072,2,163840⟩]
theorem p1586 : CoverBook.AtBlocks record.model prior1586 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 17)) (next:=next1586) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction1.act (prior:=⟨131072,2,163840⟩::prior1586) (dest:=prior416) (by decide +kernel) p416),(by simp)⟩)
def prior1587 : List Block := [⟨2327,1,1788⟩,⟨16384,2,12288⟩,⟨34368,1,12928⟩,⟨200840,1,197708⟩]
private def next1587 : List Block := [⟨8224,2,196656⟩]
theorem p1587 : CoverBook.AtBlocks record.model prior1587 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next1587) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GBAction8.act GBAction16.act) (prior:=⟨8224,2,196656⟩::prior1587) (dest:=prior415) (by decide +kernel) p415),(by simp)⟩)
def prior1588 : List Block := [⟨2327,1,1788⟩,⟨16384,2,12288⟩,⟨34368,1,12928⟩,⟨209064,1,1148⟩]
private def terminal1588 : RejectedPartition record.model := ⟨HeavyB.U496To511.c505,HeavyB.U496To511.rejects _ (by decide +kernel)⟩
theorem p1588 : CoverBook.AtBlocks record.model prior1588 :=
  FamilyAction.fromSubset (FamilyAction.comp GBAction2.act GBAction4.act) (dest:=terminal1588.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1588 (by exact fun _ h => h))
def prior1589 : List Block := [⟨2327,1,1788⟩,⟨16384,2,12288⟩,⟨42568,1,209548⟩,⟨200864,1,197744⟩]
private def terminal1589 : RejectedPartition record.model := ⟨HeavyB.U480To495.c485,HeavyB.U480To495.rejects _ (by decide +kernel)⟩
theorem p1589 : CoverBook.AtBlocks record.model prior1589 :=
  FamilyAction.fromSubset GBAction2.act (dest:=terminal1589.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1589 (by exact fun _ h => h))
def prior1590 : List Block := [⟨2327,1,1788⟩,⟨16384,2,12288⟩,⟨66184,1,100812⟩,⟨177248,1,114480⟩]
private def terminal1590 : RejectedPartition record.model := ⟨HeavyB.U480To495.c489,HeavyB.U480To495.rejects _ (by decide +kernel)⟩
theorem p1590 : CoverBook.AtBlocks record.model prior1590 :=
  FamilyAction.fromSubset GBAction2.act (dest:=terminal1590.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1590 (by exact fun _ h => h))
def prior1591 : List Block := [⟨2327,1,1788⟩,⟨16384,2,12288⟩,⟨66696,1,101196⟩,⟨176736,1,114096⟩]
private def terminal1591 : RejectedPartition record.model := ⟨HeavyB.U480To495.c491,HeavyB.U480To495.rejects _ (by decide +kernel)⟩
theorem p1591 : CoverBook.AtBlocks record.model prior1591 :=
  FamilyAction.fromSubset GBAction2.act (dest:=terminal1591.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1591 (by exact fun _ h => h))
def prior1592 : List Block := [⟨2327,1,1788⟩,⟨16384,2,12288⟩,⟨70664,1,102156⟩,⟨172768,1,113136⟩]
private def terminal1592 : RejectedPartition record.model := ⟨HeavyB.U480To495.c493,HeavyB.U480To495.rejects _ (by decide +kernel)⟩
theorem p1592 : CoverBook.AtBlocks record.model prior1592 :=
  FamilyAction.fromSubset GBAction2.act (dest:=terminal1592.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1592 (by exact fun _ h => h))
def prior1593 : List Block := [⟨2327,1,1788⟩,⟨16384,2,12288⟩,⟨75304,1,164540⟩,⟨168128,1,177216⟩]
private def terminal1593 : RejectedPartition record.model := ⟨HeavyB.U496To511.c498,HeavyB.U496To511.rejects _ (by decide +kernel)⟩
theorem p1593 : CoverBook.AtBlocks record.model prior1593 :=
  FamilyAction.fromSubset GBAction2.act (dest:=terminal1593.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1593 (by exact fun _ h => h))
def prior1594 : List Block := [⟨2327,1,1788⟩,⟨17032,1,14796⟩,⟨65536,2,98304⟩,⟨177248,1,114480⟩]
private def terminal1594 : RejectedPartition record.model := ⟨HeavyB.U464To479.c474,HeavyB.U464To479.rejects _ (by decide +kernel)⟩
theorem p1594 : CoverBook.AtBlocks record.model prior1594 :=
  FamilyAction.fromSubset GBAction1.act (dest:=terminal1594.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1594 (by exact fun _ h => h))
def prior1595 : List Block := [⟨2327,1,1788⟩,⟨17032,1,14796⟩,⟨70688,1,102192⟩,⟨172096,2,110592⟩]
private def terminal1595 : RejectedPartition record.model := ⟨HeavyB.U464To479.c473,HeavyB.U464To479.rejects _ (by decide +kernel)⟩
theorem p1595 : CoverBook.AtBlocks record.model prior1595 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=terminal1595.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1595 (by exact fun _ h => h))
def prior1596 : List Block := [⟨2327,1,1788⟩,⟨17544,1,15180⟩,⟨65536,2,98304⟩,⟨176736,1,114096⟩]
private def terminal1596 : RejectedPartition record.model := ⟨HeavyB.U464To479.c476,HeavyB.U464To479.rejects _ (by decide +kernel)⟩
theorem p1596 : CoverBook.AtBlocks record.model prior1596 :=
  FamilyAction.fromSubset GBAction1.act (dest:=terminal1596.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1596 (by exact fun _ h => h))
def prior1597 : List Block := [⟨2327,1,1788⟩,⟨17544,1,15180⟩,⟨70176,1,101808⟩,⟨172096,2,110592⟩]
private def terminal1597 : RejectedPartition record.model := ⟨HeavyB.U464To479.c475,HeavyB.U464To479.rejects _ (by decide +kernel)⟩
theorem p1597 : CoverBook.AtBlocks record.model prior1597 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=terminal1597.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1597 (by exact fun _ h => h))
def prior1598 : List Block := [⟨2327,1,1788⟩,⟨17984,1,21120⟩,⟨40968,2,217100⟩,⟨200864,1,197744⟩]
private def terminal1598 : RejectedPartition record.model := ⟨HeavyB.U480To495.c482,HeavyB.U480To495.rejects _ (by decide +kernel)⟩
theorem p1598 : CoverBook.AtBlocks record.model prior1598 :=
  FamilyAction.fromSubset (FamilyAction.comp GBAction2.act GBAction4.act) (dest:=terminal1598.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1598 (by exact fun _ h => h))
def prior1599 : List Block := [⟨2327,1,1788⟩,⟨17984,1,21120⟩,⟨65536,2,98304⟩,⟨143528,1,99452⟩]
private def next1599 : List Block := [⟨32768,2,20480⟩]
theorem p1599 : CoverBook.AtBlocks record.model prior1599 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 15)) (next:=next1599) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction2.act (prior:=⟨32768,2,20480⟩::prior1599) (dest:=prior416) (by decide +kernel) p416),(by simp)⟩)
def prior1600 : List Block := [⟨2327,1,1788⟩,⟨17984,1,21120⟩,⟨65536,2,98304⟩,⟨176296,1,119932⟩]
private def terminal1600 : RejectedPartition record.model := ⟨HeavyB.U496To511.c501,HeavyB.U496To511.rejects _ (by decide +kernel)⟩
theorem p1600 : CoverBook.AtBlocks record.model prior1600 :=
  FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp GBAction1.act GBAction2.act) GBAction4.act) (dest:=terminal1600.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1600 (by exact fun _ h => h))
def prior1601 : List Block := [⟨2327,1,1788⟩,⟨17984,1,21120⟩,⟨77992,1,164988⟩,⟨163840,2,184320⟩]
private def terminal1601 : RejectedPartition record.model := ⟨HeavyB.U496To511.c496,HeavyB.U496To511.rejects _ (by decide +kernel)⟩
theorem p1601 : CoverBook.AtBlocks record.model prior1601 :=
  FamilyAction.fromSubset GBAction4.act (dest:=terminal1601.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1601 (by exact fun _ h => h))
def prior1602 : List Block := [⟨2327,1,1788⟩,⟨21512,1,16140⟩,⟨65536,2,98304⟩,⟨172768,1,113136⟩]
private def terminal1602 : RejectedPartition record.model := ⟨HeavyB.U464To479.c478,HeavyB.U464To479.rejects _ (by decide +kernel)⟩
theorem p1602 : CoverBook.AtBlocks record.model prior1602 :=
  FamilyAction.fromSubset GBAction1.act (dest:=terminal1602.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1602 (by exact fun _ h => h))
def prior1603 : List Block := [⟨2327,1,1788⟩,⟨21512,1,16140⟩,⟨66208,1,100848⟩,⟨172096,2,110592⟩]
private def terminal1603 : RejectedPartition record.model := ⟨HeavyB.U464To479.c477,HeavyB.U464To479.rejects _ (by decide +kernel)⟩
theorem p1603 : CoverBook.AtBlocks record.model prior1603 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=terminal1603.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1603 (by exact fun _ h => h))
def prior1604 : List Block := [⟨2327,1,1788⟩,⟨24584,2,208908⟩,⟨66240,1,125376⟩,⟨163840,2,184320⟩]
private def next1604 : List Block := [⟨5152,1,3888⟩]
theorem p1604 : CoverBook.AtBlocks record.model prior1604 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next1604) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GBAction8.act GBAction16.act) (prior:=⟨5152,1,3888⟩::prior1604) (dest:=prior414) (by decide +kernel) p414),(by simp)⟩)
def prior1605 : List Block := [⟨2327,1,1788⟩,⟨24584,2,208908⟩,⟨66240,1,125376⟩,⟨168992,1,188208⟩]
private def terminal1605 : RejectedPartition record.model := ⟨HeavyB.U480To495.c481,HeavyB.U480To495.rejects _ (by decide +kernel)⟩
theorem p1605 : CoverBook.AtBlocks record.model prior1605 :=
  FamilyAction.fromSubset GBAction1.act (dest:=terminal1605.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1605 (by exact fun _ h => h))
def prior1606 : List Block := [⟨2327,1,1788⟩,⟨24584,2,208908⟩,⟨66752,1,125760⟩,⟨163840,2,184320⟩]
private def next1606 : List Block := [⟨4640,1,3504⟩]
theorem p1606 : CoverBook.AtBlocks record.model prior1606 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next1606) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GBAction4.act GBAction16.act) (prior:=⟨4640,1,3504⟩::prior1606) (dest:=prior365) (by decide +kernel) p365),(by simp)⟩)
def prior1607 : List Block := [⟨2327,1,1788⟩,⟨24584,2,208908⟩,⟨66752,1,125760⟩,⟨168480,1,187824⟩]
private def terminal1607 : RejectedPartition record.model := ⟨HeavyB.U480To495.c480,HeavyB.U480To495.rejects _ (by decide +kernel)⟩
theorem p1607 : CoverBook.AtBlocks record.model prior1607 :=
  FamilyAction.fromSubset (FamilyAction.comp GBAction1.act GBAction4.act) (dest:=terminal1607.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1607 (by exact fun _ h => h))
end PolygonDissection.ExteriorPortWords.Search.HeavyB.Pivots
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyB.Pivots.p1607
