import PolygonDissection.ExteriorFamilyAction
import PolygonDissection.ExteriorHeavyParts.BData
import PolygonDissection.ExteriorHeavyParts.BPivotCut5
import PolygonDissection.ExteriorHeavyParts.BPivotCut6
import PolygonDissection.ExteriorHeavyParts.BPivotCut7
import PolygonDissection.ExteriorHeavyParts.BPivotN164Ga5551b3f2b4aCut
import PolygonDissection.ExteriorHeavyParts.BU544To559
import PolygonDissection.ExteriorHeavyParts.BU560To575
import PolygonDissection.ExteriorHeavyParts.BU576To591
import PolygonDissection.ExteriorHeavyParts.BU592To607
import PolygonDissection.ExteriorHeavyParts.BU736To751
import PolygonDissection.ExteriorHeavyParts.BU848To863
import PolygonDissection.ExteriorHeavyParts.GBAction1
import PolygonDissection.ExteriorHeavyParts.GBAction16
import PolygonDissection.ExteriorHeavyParts.GBAction2
import PolygonDissection.ExteriorHeavyParts.GBAction8
namespace PolygonDissection.ExteriorPortWords.Search.HeavyB.Pivots
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def prior1637 : List Block := [⟨5122,1,3843⟩,⟨10269,1,198195⟩,⟨16672,2,12528⟩,⟨230080,1,211392⟩]
private def terminal1637 : RejectedPartition record.model := ⟨HeavyB.U544To559.c548,HeavyB.U544To559.rejects _ (by decide +kernel)⟩
theorem p1637 : CoverBook.AtBlocks record.model prior1637 :=
  FamilyAction.fromSubset (FamilyAction.comp GBAction16.act GBAction8.act) (dest:=terminal1637.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1637 (by exact fun _ h => h))
def prior1638 : List Block := [⟨5122,1,3843⟩,⟨10269,1,198195⟩,⟨17056,1,14832⟩,⟨229696,2,209088⟩]
private def terminal1638 : RejectedPartition record.model := ⟨HeavyB.U544To559.c549,HeavyB.U544To559.rejects _ (by decide +kernel)⟩
theorem p1638 : CoverBook.AtBlocks record.model prior1638 :=
  FamilyAction.fromSubset (FamilyAction.comp GBAction16.act GBAction8.act) (dest:=terminal1638.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1638 (by exact fun _ h => h))
def prior1639 : List Block := [⟨5122,1,3843⟩,⟨10325,1,222783⟩,⟨81920,2,110592⟩,⟨164488,1,186828⟩]
private def next1639 : List Block := [⟨288,2,240⟩]
theorem p1639 : CoverBook.AtBlocks record.model prior1639 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next1639) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction16.act (prior:=⟨288,2,240⟩::prior1639) (dest:=prior187) (by decide +kernel) p187),(by simp)⟩)
def prior1640 : List Block := [⟨5122,1,3843⟩,⟨10325,1,222783⟩,⟨81920,2,110592⟩,⟨164776,1,186684⟩]
private def terminal1640 : RejectedPartition record.model := ⟨HeavyB.U576To591.c576,HeavyB.U576To591.rejects _ (by decide +kernel)⟩
theorem p1640 : CoverBook.AtBlocks record.model prior1640 :=
  FamilyAction.fromSubset (FamilyAction.comp GBAction1.act GBAction2.act) (dest:=terminal1640.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1640 (by exact fun _ h => h))
def prior1641 : List Block := [⟨5122,1,3843⟩,⟨10325,1,222783⟩,⟨82184,2,110796⟩,⟨164512,1,186864⟩]
private def terminal1641 : RejectedPartition record.model := ⟨HeavyB.U560To575.c575,HeavyB.U560To575.rejects _ (by decide +kernel)⟩
theorem p1641 : CoverBook.AtBlocks record.model prior1641 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=terminal1641.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1641 (by exact fun _ h => h))
def prior1642 : List Block := [⟨5122,1,3843⟩,⟨10557,1,198339⟩,⟨16384,2,12288⟩,⟨230080,1,211392⟩]
private def terminal1642 : RejectedPartition record.model := ⟨HeavyB.U576To591.c584,HeavyB.U576To591.rejects _ (by decide +kernel)⟩
theorem p1642 : CoverBook.AtBlocks record.model prior1642 :=
  FamilyAction.fromSubset (FamilyAction.comp GBAction2.act GBAction8.act) (dest:=terminal1642.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1642 (by exact fun _ h => h))
def prior1643 : List Block := [⟨5122,1,3843⟩,⟨10589,1,222963⟩,⟨81920,2,110592⟩,⟨164512,1,186864⟩]
private def terminal1643 : RejectedPartition record.model := ⟨HeavyB.U592To607.c592,HeavyB.U592To607.rejects _ (by decide +kernel)⟩
theorem p1643 : CoverBook.AtBlocks record.model prior1643 :=
  FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp (FamilyAction.comp GBAction1.act GBAction2.act) GBAction16.act) GBAction8.act) (dest:=terminal1643.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1643 (by exact fun _ h => h))
def prior1644 : List Block := [⟨5122,1,3843⟩,⟨16384,2,12288⟩,⟨66184,1,100812⟩,⟨174165,1,112191⟩]
theorem p1644 : CoverBook.AtBlocks record.model prior1644 :=
  FamilyAction.fromSubset (FamilyAction.comp GBAction1.act GBAction2.act) (dest:=HeavyB.Cut7.t1.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut7.t1 (by exact fun _ h => h))
def prior1645 : List Block := [⟨5122,1,3843⟩,⟨16384,2,12288⟩,⟨66184,1,100812⟩,⟨174453,1,112335⟩]
private def terminal1645 : RejectedPartition record.model := ⟨HeavyB.U848To863.c852,HeavyB.U848To863.rejects _ (by decide +kernel)⟩
theorem p1645 : CoverBook.AtBlocks record.model prior1645 :=
  FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp GBAction1.act GBAction2.act) GBAction16.act) (dest:=terminal1645.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1645 (by exact fun _ h => h))
def prior1646 : List Block := [⟨5122,1,3843⟩,⟨16384,2,12288⟩,⟨66472,1,100668⟩,⟨174165,1,112191⟩]
theorem p1646 : CoverBook.AtBlocks record.model prior1646 :=
  FamilyAction.fromSubset (FamilyAction.comp GBAction1.act GBAction2.act) (dest:=HeavyB.Cut7.t1.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut7.t1 (by exact fun _ h => h))
def prior1647 : List Block := [⟨5122,1,3843⟩,⟨16384,2,12288⟩,⟨67605,1,99903⟩,⟨172744,1,113100⟩]
theorem p1647 : CoverBook.AtBlocks record.model prior1647 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyB.Cut6.t1.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut6.t1 (by exact fun _ h => h))
def prior1648 : List Block := [⟨5122,1,3843⟩,⟨16384,2,12288⟩,⟨67605,1,99903⟩,⟨173032,1,112956⟩]
theorem p1648 : CoverBook.AtBlocks record.model prior1648 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyB.Cut6.t1.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut6.t1 (by exact fun _ h => h))
def prior1649 : List Block := [⟨5122,1,3843⟩,⟨16384,2,12288⟩,⟨67869,1,100083⟩,⟨172768,1,113136⟩]
private def terminal1649 : RejectedPartition record.model := ⟨HeavyB.U736To751.c742,HeavyB.U736To751.rejects _ (by decide +kernel)⟩
theorem p1649 : CoverBook.AtBlocks record.model prior1649 :=
  FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp GBAction2.act GBAction16.act) GBAction8.act) (dest:=terminal1649.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1649 (by exact fun _ h => h))
def prior1650 : List Block := [⟨5122,1,3843⟩,⟨16648,2,12492⟩,⟨66208,1,100848⟩,⟨174165,1,112191⟩]
theorem p1650 : CoverBook.AtBlocks record.model prior1650 :=
  FamilyAction.fromSubset (FamilyAction.comp GBAction1.act GBAction2.act) (dest:=HeavyB.Cut7.t1.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut7.t1 (by exact fun _ h => h))
def prior1651 : List Block := [⟨5122,1,3843⟩,⟨16648,2,12492⟩,⟨67605,1,99903⟩,⟨172768,1,113136⟩]
theorem p1651 : CoverBook.AtBlocks record.model prior1651 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyB.Cut6.t1.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut6.t1 (by exact fun _ h => h))
def prior1652 : List Block := [⟨5122,1,3843⟩,⟨17032,1,14796⟩,⟨65536,2,98304⟩,⟨174165,1,112191⟩]
theorem p1652 : CoverBook.AtBlocks record.model prior1652 :=
  FamilyAction.fromSubset (FamilyAction.comp GBAction1.act GBAction2.act) (dest:=HeavyB.Cut7.t1.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut7.t1 (by exact fun _ h => h))
def prior1653 : List Block := [⟨5122,1,3843⟩,⟨17032,1,14796⟩,⟨65536,2,98304⟩,⟨174453,1,112335⟩]
private def terminal1653 : RejectedPartition record.model := ⟨HeavyB.U848To863.c851,HeavyB.U848To863.rejects _ (by decide +kernel)⟩
theorem p1653 : CoverBook.AtBlocks record.model prior1653 :=
  FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp GBAction1.act GBAction2.act) GBAction16.act) (dest:=terminal1653.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1653 (by exact fun _ h => h))
def prior1654 : List Block := [⟨5122,1,3843⟩,⟨17032,1,14796⟩,⟨65824,2,98544⟩,⟨174165,1,112191⟩]
theorem p1654 : CoverBook.AtBlocks record.model prior1654 :=
  FamilyAction.fromSubset (FamilyAction.comp GBAction1.act GBAction2.act) (dest:=HeavyB.Cut7.t1.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut7.t1 (by exact fun _ h => h))
def prior1655 : List Block := [⟨5122,1,3843⟩,⟨17032,1,14796⟩,⟨67605,1,99903⟩,⟨172096,2,110592⟩]
theorem p1655 : CoverBook.AtBlocks record.model prior1655 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyB.Cut6.t1.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut6.t1 (by exact fun _ h => h))
def prior1656 : List Block := [⟨5122,1,3843⟩,⟨17032,1,14796⟩,⟨67605,1,99903⟩,⟨172384,2,110832⟩]
theorem p1656 : CoverBook.AtBlocks record.model prior1656 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyB.Cut6.t1.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut6.t1 (by exact fun _ h => h))
def prior1657 : List Block := [⟨5122,1,3843⟩,⟨17032,1,14796⟩,⟨67893,1,100047⟩,⟨172096,2,110592⟩]
private def terminal1657 : RejectedPartition record.model := ⟨HeavyB.U736To751.c741,HeavyB.U736To751.rejects _ (by decide +kernel)⟩
theorem p1657 : CoverBook.AtBlocks record.model prior1657 :=
  FamilyAction.fromSubset GBAction16.act (dest:=terminal1657.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1657 (by exact fun _ h => h))
def prior1658 : List Block := [⟨5122,1,3843⟩,⟨17320,1,14652⟩,⟨65536,2,98304⟩,⟨174165,1,112191⟩]
theorem p1658 : CoverBook.AtBlocks record.model prior1658 :=
  FamilyAction.fromSubset (FamilyAction.comp GBAction1.act GBAction2.act) (dest:=HeavyB.Cut7.t1.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut7.t1 (by exact fun _ h => h))
def prior1659 : List Block := [⟨5122,1,3843⟩,⟨17320,1,14652⟩,⟨67605,1,99903⟩,⟨172096,2,110592⟩]
theorem p1659 : CoverBook.AtBlocks record.model prior1659 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyB.Cut6.t1.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut6.t1 (by exact fun _ h => h))
def prior1660 : List Block := [⟨5122,1,3843⟩,⟨18453,1,13887⟩,⟨65536,2,98304⟩,⟨172744,1,113100⟩]
theorem p1660 : CoverBook.AtBlocks record.model prior1660 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyB.Cut5.t1.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut5.t1 (by exact fun _ h => h))
end PolygonDissection.ExteriorPortWords.Search.HeavyB.Pivots
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyB.Pivots.p1660
