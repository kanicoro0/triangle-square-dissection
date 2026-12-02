import PolygonDissection.ExteriorFamilyAction
import PolygonDissection.ExteriorHeavyParts.BData
import PolygonDissection.ExteriorHeavyParts.BU544To559
import PolygonDissection.ExteriorHeavyParts.BU576To591
import PolygonDissection.ExteriorHeavyParts.BU624To639
import PolygonDissection.ExteriorHeavyParts.BU640To655
import PolygonDissection.ExteriorHeavyParts.BU672To687
import PolygonDissection.ExteriorHeavyParts.BU720To727
import PolygonDissection.ExteriorHeavyParts.BU729To735
import PolygonDissection.ExteriorHeavyParts.BU736To751
import PolygonDissection.ExteriorHeavyParts.BU784To799
import PolygonDissection.ExteriorHeavyParts.BU832To847
import PolygonDissection.ExteriorHeavyParts.GBAction1
import PolygonDissection.ExteriorHeavyParts.GBAction2
import PolygonDissection.ExteriorHeavyParts.GBAction4
import PolygonDissection.ExteriorHeavyParts.GBAction8
namespace PolygonDissection.ExteriorPortWords.Search.HeavyB.Pivots
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def prior1686 : List Block := [⟨5386,1,4047⟩,⟨16384,2,12288⟩,⟨67605,1,99903⟩,⟨172768,1,113136⟩]
private def terminal1686 : RejectedPartition record.model := ⟨HeavyB.U720To727.c722,HeavyB.U720To727.rejects _ (by decide +kernel)⟩
theorem p1686 : CoverBook.AtBlocks record.model prior1686 :=
  FamilyAction.fromSubset GBAction2.act (dest:=terminal1686.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1686 (by exact fun _ h => h))
def prior1687 : List Block := [⟨5386,1,4047⟩,⟨17056,1,14832⟩,⟨65536,2,98304⟩,⟨174165,1,112191⟩]
private def terminal1687 : RejectedPartition record.model := ⟨HeavyB.U832To847.c841,HeavyB.U832To847.rejects _ (by decide +kernel)⟩
theorem p1687 : CoverBook.AtBlocks record.model prior1687 :=
  FamilyAction.fromSubset (FamilyAction.comp GBAction1.act GBAction2.act) (dest:=terminal1687.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1687 (by exact fun _ h => h))
def prior1688 : List Block := [⟨5386,1,4047⟩,⟨17056,1,14832⟩,⟨67605,1,99903⟩,⟨172096,2,110592⟩]
private def terminal1688 : RejectedPartition record.model := ⟨HeavyB.U720To727.c721,HeavyB.U720To727.rejects _ (by decide +kernel)⟩
theorem p1688 : CoverBook.AtBlocks record.model prior1688 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=terminal1688.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1688 (by exact fun _ h => h))
def prior1689 : List Block := [⟨5386,1,4047⟩,⟨18453,1,13887⟩,⟨65536,2,98304⟩,⟨172768,1,113136⟩]
private def terminal1689 : RejectedPartition record.model := ⟨HeavyB.U624To639.c636,HeavyB.U624To639.rejects _ (by decide +kernel)⟩
theorem p1689 : CoverBook.AtBlocks record.model prior1689 :=
  FamilyAction.fromSubset GBAction1.act (dest:=terminal1689.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1689 (by exact fun _ h => h))
def prior1690 : List Block := [⟨5386,1,4047⟩,⟨18453,1,13887⟩,⟨66208,1,100848⟩,⟨172096,2,110592⟩]
private def terminal1690 : RejectedPartition record.model := ⟨HeavyB.U624To639.c635,HeavyB.U624To639.rejects _ (by decide +kernel)⟩
theorem p1690 : CoverBook.AtBlocks record.model prior1690 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=terminal1690.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1690 (by exact fun _ h => h))
def prior1691 : List Block := [⟨5386,1,4047⟩,⟨24608,2,208944⟩,⟨66240,1,125376⟩,⟨165909,1,185919⟩]
private def terminal1691 : RejectedPartition record.model := ⟨HeavyB.U784To799.c795,HeavyB.U784To799.rejects _ (by decide +kernel)⟩
theorem p1691 : CoverBook.AtBlocks record.model prior1691 :=
  FamilyAction.fromSubset (FamilyAction.comp GBAction1.act GBAction2.act) (dest:=terminal1691.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1691 (by exact fun _ h => h))
def prior1692 : List Block := [⟨5386,1,4047⟩,⟨26677,1,210447⟩,⟨66240,1,125376⟩,⟨163840,2,184320⟩]
private def terminal1692 : RejectedPartition record.model := ⟨HeavyB.U672To687.c676,HeavyB.U672To687.rejects _ (by decide +kernel)⟩
theorem p1692 : CoverBook.AtBlocks record.model prior1692 :=
  FamilyAction.fromSubset GBAction8.act (dest:=terminal1692.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1692 (by exact fun _ h => h))
def prior1693 : List Block := [⟨8194,2,196611⟩,⟨17544,1,15180⟩,⟨34837,1,22079⟩,⟨201568,1,224624⟩]
private def terminal1693 : RejectedPartition record.model := ⟨HeavyB.U624To639.c637,HeavyB.U624To639.rejects _ (by decide +kernel)⟩
theorem p1693 : CoverBook.AtBlocks record.model prior1693 :=
  FamilyAction.fromSubset GBAction2.act (dest:=terminal1693.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1693 (by exact fun _ h => h))
def prior1695 : List Block := [⟨8194,2,196611⟩,⟨18216,1,12924⟩,⟨34837,1,22079⟩,⟨200896,1,222272⟩]
private def terminal1695 : RejectedPartition record.model := ⟨HeavyB.U624To639.c638,HeavyB.U624To639.rejects _ (by decide +kernel)⟩
theorem p1695 : CoverBook.AtBlocks record.model prior1695 :=
  FamilyAction.fromSubset GBAction2.act (dest:=terminal1695.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1695 (by exact fun _ h => h))
def prior1696 : List Block := [⟨8458,2,196815⟩,⟨18453,1,13887⟩,⟨66752,1,125760⟩,⟨168480,1,187824⟩]
private def terminal1696 : RejectedPartition record.model := ⟨HeavyB.U640To655.c640,HeavyB.U640To655.rejects _ (by decide +kernel)⟩
theorem p1696 : CoverBook.AtBlocks record.model prior1696 :=
  FamilyAction.fromSubset (FamilyAction.comp GBAction1.act GBAction4.act) (dest:=terminal1696.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1696 (by exact fun _ h => h))
def prior1697 : List Block := [⟨8514,2,221379⟩,⟨17544,1,15180⟩,⟨70176,1,101808⟩,⟨165909,1,185919⟩]
private def terminal1697 : RejectedPartition record.model := ⟨HeavyB.U784To799.c797,HeavyB.U784To799.rejects _ (by decide +kernel)⟩
theorem p1697 : CoverBook.AtBlocks record.model prior1697 :=
  FamilyAction.fromSubset (FamilyAction.comp GBAction1.act GBAction2.act) (dest:=terminal1697.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1697 (by exact fun _ h => h))
def prior1698 : List Block := [⟨9354,1,199503⟩,⟨16384,2,12288⟩,⟨67605,1,99903⟩,⟨168800,1,179568⟩]
private def terminal1698 : RejectedPartition record.model := ⟨HeavyB.U720To727.c724,HeavyB.U720To727.rejects _ (by decide +kernel)⟩
theorem p1698 : CoverBook.AtBlocks record.model prior1698 :=
  FamilyAction.fromSubset GBAction2.act (dest:=terminal1698.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1698 (by exact fun _ h => h))
def prior1699 : List Block := [⟨9354,1,199503⟩,⟨21024,1,15792⟩,⟨65856,2,123072⟩,⟨165909,1,185919⟩]
private def terminal1699 : RejectedPartition record.model := ⟨HeavyB.U784To799.c798,HeavyB.U784To799.rejects _ (by decide +kernel)⟩
theorem p1699 : CoverBook.AtBlocks record.model prior1699 :=
  FamilyAction.fromSubset (FamilyAction.comp GBAction1.act GBAction2.act) (dest:=terminal1699.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1699 (by exact fun _ h => h))
def prior1700 : List Block := [⟨9410,1,224067⟩,⟨16648,2,12492⟩,⟨67605,1,99903⟩,⟨168480,1,187824⟩]
private def terminal1700 : RejectedPartition record.model := ⟨HeavyB.U720To727.c725,HeavyB.U720To727.rejects _ (by decide +kernel)⟩
theorem p1700 : CoverBook.AtBlocks record.model prior1700 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=terminal1700.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1700 (by exact fun _ h => h))
def prior1701 : List Block := [⟨9410,1,224067⟩,⟨18453,1,13887⟩,⟨65800,2,98508⟩,⟨168480,1,187824⟩]
private def terminal1701 : RejectedPartition record.model := ⟨HeavyB.U640To655.c641,HeavyB.U640To655.rejects _ (by decide +kernel)⟩
theorem p1701 : CoverBook.AtBlocks record.model prior1701 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=terminal1701.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1701 (by exact fun _ h => h))
def prior1702 : List Block := [⟨10026,1,197247⟩,⟨16384,2,12288⟩,⟨67605,1,99903⟩,⟨168128,1,177216⟩]
private def terminal1702 : RejectedPartition record.model := ⟨HeavyB.U720To727.c726,HeavyB.U720To727.rejects _ (by decide +kernel)⟩
theorem p1702 : CoverBook.AtBlocks record.model prior1702 :=
  FamilyAction.fromSubset GBAction2.act (dest:=terminal1702.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1702 (by exact fun _ h => h))
def prior1703 : List Block := [⟨10263,1,198204⟩,⟨16384,2,12288⟩,⟨66696,1,101196⟩,⟨168800,1,179568⟩]
private def terminal1703 : RejectedPartition record.model := ⟨HeavyB.U544To559.c556,HeavyB.U544To559.rejects _ (by decide +kernel)⟩
theorem p1703 : CoverBook.AtBlocks record.model prior1703 :=
  FamilyAction.fromSubset GBAction2.act (dest:=terminal1703.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1703 (by exact fun _ h => h))
def prior1704 : List Block := [⟨10263,1,198204⟩,⟨16384,2,12288⟩,⟨67368,1,98940⟩,⟨168128,1,177216⟩]
private def terminal1704 : RejectedPartition record.model := ⟨HeavyB.U544To559.c557,HeavyB.U544To559.rejects _ (by decide +kernel)⟩
theorem p1704 : CoverBook.AtBlocks record.model prior1704 :=
  FamilyAction.fromSubset GBAction2.act (dest:=terminal1704.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1704 (by exact fun _ h => h))
def prior1705 : List Block := [⟨10263,1,198204⟩,⟨16648,2,12492⟩,⟨66752,1,125760⟩,⟨168480,1,187824⟩]
private def terminal1705 : RejectedPartition record.model := ⟨HeavyB.U544To559.c555,HeavyB.U544To559.rejects _ (by decide +kernel)⟩
theorem p1705 : CoverBook.AtBlocks record.model prior1705 :=
  FamilyAction.fromSubset (FamilyAction.comp GBAction1.act GBAction4.act) (dest:=terminal1705.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1705 (by exact fun _ h => h))
def prior1706 : List Block := [⟨10325,1,222783⟩,⟨17538,1,15171⟩,⟨70152,1,101772⟩,⟨164128,2,184560⟩]
private def terminal1706 : RejectedPartition record.model := ⟨HeavyB.U576To591.c578,HeavyB.U576To591.rejects _ (by decide +kernel)⟩
theorem p1706 : CoverBook.AtBlocks record.model prior1706 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=terminal1706.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1706 (by exact fun _ h => h))
def prior1707 : List Block := [⟨10527,1,198384⟩,⟨16384,2,12288⟩,⟨34368,1,12928⟩,⟨200864,1,197744⟩]
private def terminal1707 : RejectedPartition record.model := ⟨HeavyB.U576To591.c585,HeavyB.U576To591.rejects _ (by decide +kernel)⟩
theorem p1707 : CoverBook.AtBlocks record.model prior1707 :=
  FamilyAction.fromSubset (FamilyAction.comp GBAction2.act GBAction4.act) (dest:=terminal1707.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1707 (by exact fun _ h => h))
def prior1708 : List Block := [⟨16384,2,12288⟩,⟨34368,1,12928⟩,⟨67863,1,100092⟩,⟨143528,1,99452⟩]
private def terminal1708 : RejectedPartition record.model := ⟨HeavyB.U736To751.c744,HeavyB.U736To751.rejects _ (by decide +kernel)⟩
theorem p1708 : CoverBook.AtBlocks record.model prior1708 :=
  FamilyAction.fromSubset (FamilyAction.comp GBAction2.act GBAction4.act) (dest:=terminal1708.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1708 (by exact fun _ h => h))
def prior1709 : List Block := [⟨16384,2,12288⟩,⟨42442,1,211855⟩,⟨67605,1,99903⟩,⟨135712,1,167344⟩]
private def terminal1709 : RejectedPartition record.model := ⟨HeavyB.U729To735.c729,HeavyB.U729To735.rejects _ (by decide +kernel)⟩
theorem p1709 : CoverBook.AtBlocks record.model prior1709 :=
  FamilyAction.fromSubset GBAction2.act (dest:=terminal1709.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1709 (by exact fun _ h => h))
def prior1710 : List Block := [⟨16384,2,12288⟩,⟨42562,1,209539⟩,⟨67605,1,99903⟩,⟨135592,1,165052⟩]
private def terminal1710 : RejectedPartition record.model := ⟨HeavyB.U729To735.c730,HeavyB.U729To735.rejects _ (by decide +kernel)⟩
theorem p1710 : CoverBook.AtBlocks record.model prior1710 :=
  FamilyAction.fromSubset GBAction2.act (dest:=terminal1710.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1710 (by exact fun _ h => h))
end PolygonDissection.ExteriorPortWords.Search.HeavyB.Pivots
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyB.Pivots.p1710
