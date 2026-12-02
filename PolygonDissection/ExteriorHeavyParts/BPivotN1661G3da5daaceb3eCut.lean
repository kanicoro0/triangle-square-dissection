import PolygonDissection.ExteriorFamilyAction
import PolygonDissection.ExteriorHeavyParts.BData
import PolygonDissection.ExteriorHeavyParts.BPivotCut5
import PolygonDissection.ExteriorHeavyParts.BPivotCut6
import PolygonDissection.ExteriorHeavyParts.BPivotN164Ga5551b3f2b4aCut
import PolygonDissection.ExteriorHeavyParts.BU544To559
import PolygonDissection.ExteriorHeavyParts.BU576To591
import PolygonDissection.ExteriorHeavyParts.BU624To639
import PolygonDissection.ExteriorHeavyParts.BU656To671
import PolygonDissection.ExteriorHeavyParts.BU672To687
import PolygonDissection.ExteriorHeavyParts.BU752To767
import PolygonDissection.ExteriorHeavyParts.BU784To799
import PolygonDissection.ExteriorHeavyParts.BU800To815
import PolygonDissection.ExteriorHeavyParts.BU832To847
import PolygonDissection.ExteriorHeavyParts.GBAction1
import PolygonDissection.ExteriorHeavyParts.GBAction16
import PolygonDissection.ExteriorHeavyParts.GBAction2
import PolygonDissection.ExteriorHeavyParts.GBAction8
namespace PolygonDissection.ExteriorPortWords.Search.HeavyB.Pivots
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def prior1661 : List Block := [⟨5122,1,3843⟩,⟨18453,1,13887⟩,⟨65536,2,98304⟩,⟨173032,1,112956⟩]
theorem p1661 : CoverBook.AtBlocks record.model prior1661 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyB.Cut5.t1.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut5.t1 (by exact fun _ h => h))
def prior1662 : List Block := [⟨5122,1,3843⟩,⟨18453,1,13887⟩,⟨65800,2,98508⟩,⟨172768,1,113136⟩]
theorem p1662 : CoverBook.AtBlocks record.model prior1662 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyB.Cut5.t1.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut5.t1 (by exact fun _ h => h))
def prior1663 : List Block := [⟨5122,1,3843⟩,⟨18453,1,13887⟩,⟨66184,1,100812⟩,⟨172096,2,110592⟩]
theorem p1663 : CoverBook.AtBlocks record.model prior1663 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyB.Cut5.t1.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut5.t1 (by exact fun _ h => h))
def prior1664 : List Block := [⟨5122,1,3843⟩,⟨18453,1,13887⟩,⟨66184,1,100812⟩,⟨172384,2,110832⟩]
theorem p1664 : CoverBook.AtBlocks record.model prior1664 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyB.Cut5.t1.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut5.t1 (by exact fun _ h => h))
def prior1665 : List Block := [⟨5122,1,3843⟩,⟨18453,1,13887⟩,⟨66472,1,100668⟩,⟨172096,2,110592⟩]
theorem p1665 : CoverBook.AtBlocks record.model prior1665 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyB.Cut5.t1.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut5.t1 (by exact fun _ h => h))
def prior1666 : List Block := [⟨5122,1,3843⟩,⟨18717,1,14067⟩,⟨65536,2,98304⟩,⟨172768,1,113136⟩]
private def terminal1666 : RejectedPartition record.model := ⟨HeavyB.U656To671.c658,HeavyB.U656To671.rejects _ (by decide +kernel)⟩
theorem p1666 : CoverBook.AtBlocks record.model prior1666 :=
  FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp GBAction1.act GBAction16.act) GBAction8.act) (dest:=terminal1666.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1666 (by exact fun _ h => h))
def prior1667 : List Block := [⟨5122,1,3843⟩,⟨18717,1,14067⟩,⟨66208,1,100848⟩,⟨172096,2,110592⟩]
private def terminal1667 : RejectedPartition record.model := ⟨HeavyB.U656To671.c657,HeavyB.U656To671.rejects _ (by decide +kernel)⟩
theorem p1667 : CoverBook.AtBlocks record.model prior1667 :=
  FamilyAction.fromSubset (FamilyAction.comp GBAction16.act GBAction8.act) (dest:=terminal1667.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1667 (by exact fun _ h => h))
def prior1668 : List Block := [⟨5122,1,3843⟩,⟨24584,2,208908⟩,⟨66240,1,125376⟩,⟨165909,1,185919⟩]
theorem p1668 : CoverBook.AtBlocks record.model prior1668 :=
  FamilyAction.fromSubset (FamilyAction.comp GBAction1.act GBAction2.act) (dest:=HeavyB.Cut6.t3.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut6.t3 (by exact fun _ h => h))
def prior1669 : List Block := [⟨5122,1,3843⟩,⟨24584,2,208908⟩,⟨66240,1,125376⟩,⟨166197,1,186063⟩]
private def terminal1669 : RejectedPartition record.model := ⟨HeavyB.U800To815.c812,HeavyB.U800To815.rejects _ (by decide +kernel)⟩
theorem p1669 : CoverBook.AtBlocks record.model prior1669 :=
  FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp GBAction1.act GBAction2.act) GBAction16.act) (dest:=terminal1669.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1669 (by exact fun _ h => h))
def prior1670 : List Block := [⟨5122,1,3843⟩,⟨24584,2,208908⟩,⟨66528,1,125232⟩,⟨165909,1,185919⟩]
theorem p1670 : CoverBook.AtBlocks record.model prior1670 :=
  FamilyAction.fromSubset (FamilyAction.comp GBAction1.act GBAction2.act) (dest:=HeavyB.Cut6.t3.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut6.t3 (by exact fun _ h => h))
def prior1671 : List Block := [⟨5122,1,3843⟩,⟨24584,2,208908⟩,⟨67925,1,124671⟩,⟨164512,1,186864⟩]
private def terminal1671 : RejectedPartition record.model := ⟨HeavyB.U752To767.c753,HeavyB.U752To767.rejects _ (by decide +kernel)⟩
theorem p1671 : CoverBook.AtBlocks record.model prior1671 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=terminal1671.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1671 (by exact fun _ h => h))
def prior1673 : List Block := [⟨5122,1,3843⟩,⟨25256,1,211452⟩,⟨65856,2,123072⟩,⟨165909,1,185919⟩]
theorem p1673 : CoverBook.AtBlocks record.model prior1673 :=
  FamilyAction.fromSubset (FamilyAction.comp GBAction1.act GBAction2.act) (dest:=HeavyB.Cut6.t3.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut6.t3 (by exact fun _ h => h))
def prior1674 : List Block := [⟨5122,1,3843⟩,⟨25256,1,211452⟩,⟨67925,1,124671⟩,⟨163840,2,184320⟩]
private def terminal1674 : RejectedPartition record.model := ⟨HeavyB.U752To767.c754,HeavyB.U752To767.rejects _ (by decide +kernel)⟩
theorem p1674 : CoverBook.AtBlocks record.model prior1674 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=terminal1674.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1674 (by exact fun _ h => h))
def prior1675 : List Block := [⟨5122,1,3843⟩,⟨26653,1,210483⟩,⟨65856,2,123072⟩,⟨164512,1,186864⟩]
private def terminal1675 : RejectedPartition record.model := ⟨HeavyB.U672To687.c675,HeavyB.U672To687.rejects _ (by decide +kernel)⟩
theorem p1675 : CoverBook.AtBlocks record.model prior1675 :=
  FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp GBAction1.act GBAction16.act) GBAction8.act) (dest:=terminal1675.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1675 (by exact fun _ h => h))
def prior1676 : List Block := [⟨5122,1,3843⟩,⟨26653,1,210483⟩,⟨66240,1,125376⟩,⟨163840,2,184320⟩]
private def next1676 : List Block := [⟨288,2,240⟩]
theorem p1676 : CoverBook.AtBlocks record.model prior1676 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next1676) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction16.act (prior:=⟨288,2,240⟩::prior1676) (dest:=prior195) (by decide +kernel) p195),(by simp)⟩)
def prior1677 : List Block := [⟨5122,1,3843⟩,⟨26653,1,210483⟩,⟨66240,1,125376⟩,⟨164128,2,184560⟩]
private def terminal1677 : RejectedPartition record.model := ⟨HeavyB.U672To687.c674,HeavyB.U672To687.rejects _ (by decide +kernel)⟩
theorem p1677 : CoverBook.AtBlocks record.model prior1677 :=
  FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp GBAction1.act GBAction16.act) GBAction8.act) (dest:=terminal1677.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1677 (by exact fun _ h => h))
def prior1678 : List Block := [⟨5122,1,3843⟩,⟨26653,1,210483⟩,⟨66528,1,125232⟩,⟨163840,2,184320⟩]
private def terminal1678 : RejectedPartition record.model := ⟨HeavyB.U672To687.c673,HeavyB.U672To687.rejects _ (by decide +kernel)⟩
theorem p1678 : CoverBook.AtBlocks record.model prior1678 :=
  FamilyAction.fromSubset (FamilyAction.comp GBAction16.act GBAction8.act) (dest:=terminal1678.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1678 (by exact fun _ h => h))
def prior1679 : List Block := [⟨5122,1,3843⟩,⟨26941,1,210627⟩,⟨66240,1,125376⟩,⟨163840,2,184320⟩]
private def terminal1679 : RejectedPartition record.model := ⟨HeavyB.U672To687.c681,HeavyB.U672To687.rejects _ (by decide +kernel)⟩
theorem p1679 : CoverBook.AtBlocks record.model prior1679 :=
  FamilyAction.fromSubset GBAction8.act (dest:=terminal1679.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1679 (by exact fun _ h => h))
def prior1680 : List Block := [⟨5386,1,4047⟩,⟨8224,2,196656⟩,⟨18453,1,13887⟩,⟨230080,1,211392⟩]
private def terminal1680 : RejectedPartition record.model := ⟨HeavyB.U624To639.c634,HeavyB.U624To639.rejects _ (by decide +kernel)⟩
theorem p1680 : CoverBook.AtBlocks record.model prior1680 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=terminal1680.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1680 (by exact fun _ h => h))
def prior1681 : List Block := [⟨5386,1,4047⟩,⟨8256,2,221184⟩,⟨82592,1,113136⟩,⟨165909,1,185919⟩]
private def terminal1681 : RejectedPartition record.model := ⟨HeavyB.U784To799.c796,HeavyB.U784To799.rejects _ (by decide +kernel)⟩
theorem p1681 : CoverBook.AtBlocks record.model prior1681 :=
  FamilyAction.fromSubset (FamilyAction.comp GBAction1.act GBAction2.act) (dest:=terminal1681.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1681 (by exact fun _ h => h))
def prior1682 : List Block := [⟨5386,1,4047⟩,⟨8928,1,223728⟩,⟨81920,2,110592⟩,⟨165909,1,185919⟩]
private def terminal1682 : RejectedPartition record.model := ⟨HeavyB.U784To799.c794,HeavyB.U784To799.rejects _ (by decide +kernel)⟩
theorem p1682 : CoverBook.AtBlocks record.model prior1682 :=
  FamilyAction.fromSubset (FamilyAction.comp GBAction1.act GBAction2.act) (dest:=terminal1682.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1682 (by exact fun _ h => h))
def prior1683 : List Block := [⟨5386,1,4047⟩,⟨10293,1,198159⟩,⟨16384,2,12288⟩,⟨230080,1,211392⟩]
private def terminal1683 : RejectedPartition record.model := ⟨HeavyB.U544To559.c554,HeavyB.U544To559.rejects _ (by decide +kernel)⟩
theorem p1683 : CoverBook.AtBlocks record.model prior1683 :=
  FamilyAction.fromSubset (FamilyAction.comp GBAction2.act GBAction8.act) (dest:=terminal1683.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1683 (by exact fun _ h => h))
def prior1684 : List Block := [⟨5386,1,4047⟩,⟨10325,1,222783⟩,⟨81920,2,110592⟩,⟨164512,1,186864⟩]
private def terminal1684 : RejectedPartition record.model := ⟨HeavyB.U576To591.c577,HeavyB.U576To591.rejects _ (by decide +kernel)⟩
theorem p1684 : CoverBook.AtBlocks record.model prior1684 :=
  FamilyAction.fromSubset (FamilyAction.comp GBAction1.act GBAction2.act) (dest:=terminal1684.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1684 (by exact fun _ h => h))
def prior1685 : List Block := [⟨5386,1,4047⟩,⟨16384,2,12288⟩,⟨66208,1,100848⟩,⟨174165,1,112191⟩]
private def terminal1685 : RejectedPartition record.model := ⟨HeavyB.U832To847.c842,HeavyB.U832To847.rejects _ (by decide +kernel)⟩
theorem p1685 : CoverBook.AtBlocks record.model prior1685 :=
  FamilyAction.fromSubset (FamilyAction.comp GBAction1.act GBAction2.act) (dest:=terminal1685.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1685 (by exact fun _ h => h))
end PolygonDissection.ExteriorPortWords.Search.HeavyB.Pivots
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyB.Pivots.p1685
