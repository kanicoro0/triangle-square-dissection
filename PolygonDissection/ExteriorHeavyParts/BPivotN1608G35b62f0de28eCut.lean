import PolygonDissection.ExteriorFamilyAction
import PolygonDissection.ExteriorHeavyParts.BData
import PolygonDissection.ExteriorHeavyParts.BPivotCut5
import PolygonDissection.ExteriorHeavyParts.BPivotCut6
import PolygonDissection.ExteriorHeavyParts.BPivotN164Ga5551b3f2b4aCut
import PolygonDissection.ExteriorHeavyParts.BU464To479
import PolygonDissection.ExteriorHeavyParts.BU480To495
import PolygonDissection.ExteriorHeavyParts.BU496To511
import PolygonDissection.ExteriorHeavyParts.BU512To527
import PolygonDissection.ExteriorHeavyParts.BU544To559
import PolygonDissection.ExteriorHeavyParts.BU800To815
import PolygonDissection.ExteriorHeavyParts.GBAction1
import PolygonDissection.ExteriorHeavyParts.GBAction16
import PolygonDissection.ExteriorHeavyParts.GBAction2
import PolygonDissection.ExteriorHeavyParts.GBAction4
import PolygonDissection.ExteriorHeavyParts.GBAction8
namespace PolygonDissection.ExteriorPortWords.Search.HeavyB.Pivots
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def prior1608 : List Block := [⟨2327,1,1788⟩,⟨24584,2,208908⟩,⟨70720,1,126720⟩,⟨164512,1,186864⟩]
private def terminal1608 : RejectedPartition record.model := ⟨HeavyB.U464To479.c479,HeavyB.U464To479.rejects _ (by decide +kernel)⟩
theorem p1608 : CoverBook.AtBlocks record.model prior1608 :=
  FamilyAction.fromSubset GBAction1.act (dest:=terminal1608.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1608 (by exact fun _ h => h))
def prior1609 : List Block := [⟨2327,1,1788⟩,⟨25256,1,211452⟩,⟨70720,1,126720⟩,⟨163840,2,184320⟩]
private def terminal1609 : RejectedPartition record.model := ⟨HeavyB.U480To495.c483,HeavyB.U480To495.rejects _ (by decide +kernel)⟩
theorem p1609 : CoverBook.AtBlocks record.model prior1609 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=terminal1609.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1609 (by exact fun _ h => h))
def prior1610 : List Block := [⟨2327,1,1788⟩,⟨25768,1,211836⟩,⟨70208,1,126336⟩,⟨163840,2,184320⟩]
private def terminal1610 : RejectedPartition record.model := ⟨HeavyB.U480To495.c484,HeavyB.U480To495.rejects _ (by decide +kernel)⟩
theorem p1610 : CoverBook.AtBlocks record.model prior1610 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=terminal1610.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1610 (by exact fun _ h => h))
def prior1611 : List Block := [⟨2327,1,1788⟩,⟨29736,1,212796⟩,⟨66240,1,125376⟩,⟨163840,2,184320⟩]
private def terminal1611 : RejectedPartition record.model := ⟨HeavyB.U480To495.c486,HeavyB.U480To495.rejects _ (by decide +kernel)⟩
theorem p1611 : CoverBook.AtBlocks record.model prior1611 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=terminal1611.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1611 (by exact fun _ h => h))
def prior1612 : List Block := [⟨2327,1,1788⟩,⟨50696,1,25228⟩,⟨65536,2,98304⟩,⟨143584,1,124016⟩]
private def terminal1612 : RejectedPartition record.model := ⟨HeavyB.U480To495.c487,HeavyB.U480To495.rejects _ (by decide +kernel)⟩
theorem p1612 : CoverBook.AtBlocks record.model prior1612 :=
  FamilyAction.fromSubset GBAction1.act (dest:=terminal1612.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1612 (by exact fun _ h => h))
def prior1613 : List Block := [⟨2327,1,1788⟩,⟨50752,1,640⟩,⟨65536,2,98304⟩,⟨143528,1,99452⟩]
private def terminal1613 : RejectedPartition record.model := ⟨HeavyB.U496To511.c497,HeavyB.U496To511.rejects _ (by decide +kernel)⟩
theorem p1613 : CoverBook.AtBlocks record.model prior1613 :=
  FamilyAction.fromSubset (FamilyAction.comp GBAction1.act GBAction4.act) (dest:=terminal1613.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1613 (by exact fun _ h => h))
def prior1614 : List Block := [⟨2389,1,26367⟩,⟨5122,1,3843⟩,⟨8200,2,196620⟩,⟨246432,1,223728⟩]
private def terminal1614 : RejectedPartition record.model := ⟨HeavyB.U512To527.c520,HeavyB.U512To527.rejects _ (by decide +kernel)⟩
theorem p1614 : CoverBook.AtBlocks record.model prior1614 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=terminal1614.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1614 (by exact fun _ h => h))
def prior1615 : List Block := [⟨2389,1,26367⟩,⟨5122,1,3843⟩,⟨8872,1,199164⟩,⟨245760,2,221184⟩]
private def terminal1615 : RejectedPartition record.model := ⟨HeavyB.U512To527.c521,HeavyB.U512To527.rejects _ (by decide +kernel)⟩
theorem p1615 : CoverBook.AtBlocks record.model prior1615 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=terminal1615.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1615 (by exact fun _ h => h))
def prior1616 : List Block := [⟨2389,1,26367⟩,⟨5122,1,3843⟩,⟨65536,2,98304⟩,⟨189096,1,125436⟩]
private def terminal1616 : RejectedPartition record.model := ⟨HeavyB.U512To527.c523,HeavyB.U512To527.rejects _ (by decide +kernel)⟩
theorem p1616 : CoverBook.AtBlocks record.model prior1616 :=
  FamilyAction.fromSubset GBAction1.act (dest:=terminal1616.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1616 (by exact fun _ h => h))
def prior1618 : List Block := [⟨2389,1,26367⟩,⟨8194,2,196611⟩,⟨50696,1,25228⟩,⟨200864,1,197744⟩]
private def terminal1618 : RejectedPartition record.model := ⟨HeavyB.U512To527.c524,HeavyB.U512To527.rejects _ (by decide +kernel)⟩
theorem p1618 : CoverBook.AtBlocks record.model prior1618 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=terminal1618.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1618 (by exact fun _ h => h))
def prior1619 : List Block := [⟨2389,1,26367⟩,⟨50690,1,25219⟩,⟨65536,2,98304⟩,⟨143528,1,99452⟩]
private def terminal1619 : RejectedPartition record.model := ⟨HeavyB.U512To527.c525,HeavyB.U512To527.rejects _ (by decide +kernel)⟩
theorem p1619 : CoverBook.AtBlocks record.model prior1619 :=
  FamilyAction.fromSubset GBAction1.act (dest:=terminal1619.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1619 (by exact fun _ h => h))
def prior1621 : List Block := [⟨5122,1,3843⟩,⟨8200,2,196620⟩,⟨18453,1,13887⟩,⟨230080,1,211392⟩]
theorem p1621 : CoverBook.AtBlocks record.model prior1621 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyB.Cut5.t1.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut5.t1 (by exact fun _ h => h))
def prior1622 : List Block := [⟨5122,1,3843⟩,⟨8200,2,196620⟩,⟨18453,1,13887⟩,⟨230368,1,211248⟩]
theorem p1622 : CoverBook.AtBlocks record.model prior1622 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyB.Cut5.t1.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut5.t1 (by exact fun _ h => h))
def prior1624 : List Block := [⟨5122,1,3843⟩,⟨8256,2,221184⟩,⟨82568,1,113100⟩,⟨165909,1,185919⟩]
theorem p1624 : CoverBook.AtBlocks record.model prior1624 :=
  FamilyAction.fromSubset (FamilyAction.comp GBAction1.act GBAction2.act) (dest:=HeavyB.Cut6.t3.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut6.t3 (by exact fun _ h => h))
def prior1625 : List Block := [⟨5122,1,3843⟩,⟨8256,2,221184⟩,⟨82568,1,113100⟩,⟨166197,1,186063⟩]
private def terminal1625 : RejectedPartition record.model := ⟨HeavyB.U800To815.c813,HeavyB.U800To815.rejects _ (by decide +kernel)⟩
theorem p1625 : CoverBook.AtBlocks record.model prior1625 :=
  FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp GBAction1.act GBAction2.act) GBAction16.act) (dest:=terminal1625.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1625 (by exact fun _ h => h))
def prior1626 : List Block := [⟨5122,1,3843⟩,⟨8256,2,221184⟩,⟨82856,1,112956⟩,⟨165909,1,185919⟩]
theorem p1626 : CoverBook.AtBlocks record.model prior1626 :=
  FamilyAction.fromSubset (FamilyAction.comp GBAction1.act GBAction2.act) (dest:=HeavyB.Cut6.t3.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut6.t3 (by exact fun _ h => h))
def prior1628 : List Block := [⟨5122,1,3843⟩,⟨8520,2,221388⟩,⟨82592,1,113136⟩,⟨165909,1,185919⟩]
theorem p1628 : CoverBook.AtBlocks record.model prior1628 :=
  FamilyAction.fromSubset (FamilyAction.comp GBAction1.act GBAction2.act) (dest:=HeavyB.Cut6.t3.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut6.t3 (by exact fun _ h => h))
def prior1630 : List Block := [⟨5122,1,3843⟩,⟨8872,1,199164⟩,⟨18453,1,13887⟩,⟨229696,2,209088⟩]
theorem p1630 : CoverBook.AtBlocks record.model prior1630 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyB.Cut5.t1.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut5.t1 (by exact fun _ h => h))
def prior1631 : List Block := [⟨5122,1,3843⟩,⟨8904,1,223692⟩,⟨81920,2,110592⟩,⟨165909,1,185919⟩]
theorem p1631 : CoverBook.AtBlocks record.model prior1631 :=
  FamilyAction.fromSubset (FamilyAction.comp GBAction1.act GBAction2.act) (dest:=HeavyB.Cut6.t3.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut6.t3 (by exact fun _ h => h))
def prior1632 : List Block := [⟨5122,1,3843⟩,⟨8904,1,223692⟩,⟨81920,2,110592⟩,⟨166197,1,186063⟩]
private def terminal1632 : RejectedPartition record.model := ⟨HeavyB.U800To815.c811,HeavyB.U800To815.rejects _ (by decide +kernel)⟩
theorem p1632 : CoverBook.AtBlocks record.model prior1632 :=
  FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp GBAction1.act GBAction2.act) GBAction16.act) (dest:=terminal1632.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1632 (by exact fun _ h => h))
def prior1633 : List Block := [⟨5122,1,3843⟩,⟨8904,1,223692⟩,⟨82208,2,110832⟩,⟨165909,1,185919⟩]
theorem p1633 : CoverBook.AtBlocks record.model prior1633 :=
  FamilyAction.fromSubset (FamilyAction.comp GBAction1.act GBAction2.act) (dest:=HeavyB.Cut6.t3.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut6.t3 (by exact fun _ h => h))
def prior1634 : List Block := [⟨5122,1,3843⟩,⟨9192,1,223548⟩,⟨81920,2,110592⟩,⟨165909,1,185919⟩]
theorem p1634 : CoverBook.AtBlocks record.model prior1634 :=
  FamilyAction.fromSubset (FamilyAction.comp GBAction1.act GBAction2.act) (dest:=HeavyB.Cut6.t3.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut6.t3 (by exact fun _ h => h))
def prior1635 : List Block := [⟨5122,1,3843⟩,⟨10269,1,198195⟩,⟨16384,2,12288⟩,⟨230080,1,211392⟩]
private def next1635 : List Block := [⟨288,2,240⟩]
theorem p1635 : CoverBook.AtBlocks record.model prior1635 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next1635) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction16.act (prior:=⟨288,2,240⟩::prior1635) (dest:=prior186) (by decide +kernel) p186),(by simp)⟩)
def prior1636 : List Block := [⟨5122,1,3843⟩,⟨10269,1,198195⟩,⟨16384,2,12288⟩,⟨230368,1,211248⟩]
private def terminal1636 : RejectedPartition record.model := ⟨HeavyB.U544To559.c550,HeavyB.U544To559.rejects _ (by decide +kernel)⟩
theorem p1636 : CoverBook.AtBlocks record.model prior1636 :=
  FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp GBAction2.act GBAction16.act) GBAction8.act) (dest:=terminal1636.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1636 (by exact fun _ h => h))
end PolygonDissection.ExteriorPortWords.Search.HeavyB.Pivots
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyB.Pivots.p1636
