import PolygonDissection.ExteriorFamilyAction
import PolygonDissection.ExteriorHeavyParts.BData
import PolygonDissection.ExteriorHeavyParts.BPivotCut4
import PolygonDissection.ExteriorHeavyParts.BPivotCut6
import PolygonDissection.ExteriorHeavyParts.BPivotCut7
import PolygonDissection.ExteriorHeavyParts.BPivotN164Ga5551b3f2b4aCut
import PolygonDissection.ExteriorHeavyParts.BU560To575
import PolygonDissection.ExteriorHeavyParts.BU592To607
import PolygonDissection.ExteriorHeavyParts.BU688To703
import PolygonDissection.ExteriorHeavyParts.BU752To767
import PolygonDissection.ExteriorHeavyParts.BU816To831
import PolygonDissection.ExteriorHeavyParts.BU848To863
import PolygonDissection.ExteriorHeavyParts.GBAction1
import PolygonDissection.ExteriorHeavyParts.GBAction16
import PolygonDissection.ExteriorHeavyParts.GBAction2
import PolygonDissection.ExteriorHeavyParts.GBAction8
namespace PolygonDissection.ExteriorPortWords.Search.HeavyB.Pivots
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def prior621 : List Block := [⟨258,2,195⟩,⟨5128,1,3852⟩,⟨82592,1,113136⟩,⟨174165,1,112191⟩]
theorem p621 : CoverBook.AtBlocks record.model prior621 :=
  FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp (FamilyAction.comp GBAction1.act GBAction2.act) GBAction16.act) GBAction16.act) (dest:=HeavyB.Cut7.t1.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut7.t1 (by exact fun _ h => h))
def prior622 : List Block := [⟨258,2,195⟩,⟨5128,1,3852⟩,⟨83989,1,112191⟩,⟨172768,1,113136⟩]
theorem p622 : CoverBook.AtBlocks record.model prior622 :=
  FamilyAction.fromSubset (FamilyAction.comp GBAction16.act GBAction16.act) (dest:=HeavyB.Cut6.t3.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut6.t3 (by exact fun _ h => h))
def prior625 : List Block := [⟨258,2,195⟩,⟨5184,1,28416⟩,⟨66184,1,100812⟩,⟨190517,1,124431⟩]
private def terminal625 : RejectedPartition record.model := ⟨HeavyB.U848To863.c857,HeavyB.U848To863.rejects _ (by decide +kernel)⟩
theorem p625 : CoverBook.AtBlocks record.model prior625 :=
  FamilyAction.fromSubset (FamilyAction.comp GBAction1.act GBAction16.act) (dest:=terminal625.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal625 (by exact fun _ h => h))
def prior626 : List Block := [⟨258,2,195⟩,⟨5184,1,28416⟩,⟨67605,1,99903⟩,⟨189096,1,125436⟩]
private def terminal626 : RejectedPartition record.model := ⟨HeavyB.U688To703.c694,HeavyB.U688To703.rejects _ (by decide +kernel)⟩
theorem p626 : CoverBook.AtBlocks record.model prior626 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=terminal626.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal626 (by exact fun _ h => h))
def prior627 : List Block := [⟨258,2,195⟩,⟨8200,2,196620⟩,⟨18453,1,13887⟩,⟨230080,1,211392⟩]
private def next627 : List Block := [⟨5152,1,3888⟩]
theorem p627 : CoverBook.AtBlocks record.model prior627 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next627) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GBAction8.act GBAction16.act) (prior:=⟨5152,1,3888⟩::prior627) (dest:=prior183) (by decide +kernel) p183),(by simp)⟩)
def prior628 : List Block := [⟨258,2,195⟩,⟨8256,2,221184⟩,⟨82568,1,113100⟩,⟨165909,1,185919⟩]
private def next628 : List Block := [⟨5152,1,3888⟩]
theorem p628 : CoverBook.AtBlocks record.model prior628 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next628) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GBAction8.act GBAction16.act) (prior:=⟨5152,1,3888⟩::prior628) (dest:=prior184) (by decide +kernel) p184),(by simp)⟩)
def prior629 : List Block := [⟨258,2,195⟩,⟨8872,1,199164⟩,⟨18453,1,13887⟩,⟨234560,1,212736⟩]
private def terminal629 : RejectedPartition record.model := ⟨HeavyB.U592To607.c603,HeavyB.U592To607.rejects _ (by decide +kernel)⟩
theorem p629 : CoverBook.AtBlocks record.model prior629 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=terminal629.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal629 (by exact fun _ h => h))
def prior630 : List Block := [⟨258,2,195⟩,⟨8904,1,223692⟩,⟨81920,2,110592⟩,⟨165909,1,185919⟩]
private def next630 : List Block := [⟨5152,1,3888⟩]
theorem p630 : CoverBook.AtBlocks record.model prior630 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next630) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GBAction8.act GBAction16.act) (prior:=⟨5152,1,3888⟩::prior630) (dest:=prior185) (by decide +kernel) p185),(by simp)⟩)
def prior631 : List Block := [⟨258,2,195⟩,⟨8904,1,223692⟩,⟨83989,1,112191⟩,⟨168992,1,188208⟩]
private def terminal631 : RejectedPartition record.model := ⟨HeavyB.U752To767.c765,HeavyB.U752To767.rejects _ (by decide +kernel)⟩
theorem p631 : CoverBook.AtBlocks record.model prior631 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=terminal631.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal631 (by exact fun _ h => h))
def prior632 : List Block := [⟨258,2,195⟩,⟨10269,1,198195⟩,⟨16384,2,12288⟩,⟨230080,1,211392⟩]
theorem p632 : CoverBook.AtBlocks record.model prior632 :=
  FamilyAction.fromSubset (FamilyAction.comp GBAction16.act GBAction8.act) (dest:=HeavyB.Cut4.t1.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut4.t1 (by exact fun _ h => h))
def prior635 : List Block := [⟨258,2,195⟩,⟨10325,1,222783⟩,⟨81920,2,110592⟩,⟨164488,1,186828⟩]
private def next635 : List Block := [⟨5152,1,3888⟩]
theorem p635 : CoverBook.AtBlocks record.model prior635 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next635) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GBAction8.act GBAction16.act) (prior:=⟨5152,1,3888⟩::prior635) (dest:=prior187) (by decide +kernel) p187),(by simp)⟩)
def prior636 : List Block := [⟨258,2,195⟩,⟨10325,1,222783⟩,⟨82568,1,113100⟩,⟨168992,1,188208⟩]
private def terminal636 : RejectedPartition record.model := ⟨HeavyB.U560To575.c565,HeavyB.U560To575.rejects _ (by decide +kernel)⟩
theorem p636 : CoverBook.AtBlocks record.model prior636 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=terminal636.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal636 (by exact fun _ h => h))
def prior637 : List Block := [⟨258,2,195⟩,⟨13352,1,200508⟩,⟨18453,1,13887⟩,⟨230080,1,211392⟩]
private def terminal637 : RejectedPartition record.model := ⟨HeavyB.U592To607.c604,HeavyB.U592To607.rejects _ (by decide +kernel)⟩
theorem p637 : CoverBook.AtBlocks record.model prior637 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=terminal637.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal637 (by exact fun _ h => h))
def prior638 : List Block := [⟨258,2,195⟩,⟨13384,1,225036⟩,⟨82592,1,113136⟩,⟨165909,1,185919⟩]
private def terminal638 : RejectedPartition record.model := ⟨HeavyB.U752To767.c766,HeavyB.U752To767.rejects _ (by decide +kernel)⟩
theorem p638 : CoverBook.AtBlocks record.model prior638 :=
  FamilyAction.fromSubset (FamilyAction.comp GBAction1.act GBAction2.act) (dest:=terminal638.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal638 (by exact fun _ h => h))
def prior639 : List Block := [⟨258,2,195⟩,⟨16384,2,12288⟩,⟨66184,1,100812⟩,⟨174165,1,112191⟩]
private def next639 : List Block := [⟨5152,1,3888⟩]
theorem p639 : CoverBook.AtBlocks record.model prior639 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next639) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GBAction8.act GBAction16.act) (prior:=⟨5152,1,3888⟩::prior639) (dest:=prior188) (by decide +kernel) p188),(by simp)⟩)
def prior640 : List Block := [⟨258,2,195⟩,⟨16384,2,12288⟩,⟨67605,1,99903⟩,⟨172744,1,113100⟩]
private def next640 : List Block := [⟨5152,1,3888⟩]
theorem p640 : CoverBook.AtBlocks record.model prior640 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next640) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GBAction8.act GBAction16.act) (prior:=⟨5152,1,3888⟩::prior640) (dest:=prior189) (by decide +kernel) p189),(by simp)⟩)
def prior641 : List Block := [⟨258,2,195⟩,⟨17032,1,14796⟩,⟨65536,2,98304⟩,⟨174165,1,112191⟩]
private def next641 : List Block := [⟨5152,1,3888⟩]
theorem p641 : CoverBook.AtBlocks record.model prior641 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next641) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GBAction8.act GBAction16.act) (prior:=⟨5152,1,3888⟩::prior641) (dest:=prior190) (by decide +kernel) p190),(by simp)⟩)
def prior642 : List Block := [⟨258,2,195⟩,⟨17032,1,14796⟩,⟨67605,1,99903⟩,⟨172096,2,110592⟩]
private def next642 : List Block := [⟨5152,1,3888⟩]
theorem p642 : CoverBook.AtBlocks record.model prior642 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next642) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GBAction8.act GBAction16.act) (prior:=⟨5152,1,3888⟩::prior642) (dest:=prior191) (by decide +kernel) p191),(by simp)⟩)
def prior643 : List Block := [⟨258,2,195⟩,⟨17032,1,14796⟩,⟨67605,1,99903⟩,⟨177248,1,114480⟩]
private def terminal643 : RejectedPartition record.model := ⟨HeavyB.U688To703.c692,HeavyB.U688To703.rejects _ (by decide +kernel)⟩
theorem p643 : CoverBook.AtBlocks record.model prior643 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=terminal643.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal643 (by exact fun _ h => h))
def prior644 : List Block := [⟨258,2,195⟩,⟨17032,1,14796⟩,⟨70688,1,102192⟩,⟨174165,1,112191⟩]
private def terminal644 : RejectedPartition record.model := ⟨HeavyB.U816To831.c822,HeavyB.U816To831.rejects _ (by decide +kernel)⟩
theorem p644 : CoverBook.AtBlocks record.model prior644 :=
  FamilyAction.fromSubset (FamilyAction.comp GBAction1.act GBAction2.act) (dest:=terminal644.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal644 (by exact fun _ h => h))
def prior645 : List Block := [⟨258,2,195⟩,⟨18453,1,13887⟩,⟨65536,2,98304⟩,⟨172744,1,113100⟩]
private def next645 : List Block := [⟨5152,1,3888⟩]
theorem p645 : CoverBook.AtBlocks record.model prior645 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next645) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GBAction8.act GBAction16.act) (prior:=⟨5152,1,3888⟩::prior645) (dest:=prior192) (by decide +kernel) p192),(by simp)⟩)
def prior646 : List Block := [⟨258,2,195⟩,⟨18453,1,13887⟩,⟨66184,1,100812⟩,⟨172096,2,110592⟩]
private def next646 : List Block := [⟨5152,1,3888⟩]
theorem p646 : CoverBook.AtBlocks record.model prior646 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next646) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GBAction8.act GBAction16.act) (prior:=⟨5152,1,3888⟩::prior646) (dest:=prior193) (by decide +kernel) p193),(by simp)⟩)
def prior647 : List Block := [⟨258,2,195⟩,⟨18453,1,13887⟩,⟨66184,1,100812⟩,⟨177248,1,114480⟩]
private def terminal647 : RejectedPartition record.model := ⟨HeavyB.U592To607.c605,HeavyB.U592To607.rejects _ (by decide +kernel)⟩
theorem p647 : CoverBook.AtBlocks record.model prior647 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=terminal647.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal647 (by exact fun _ h => h))
def prior648 : List Block := [⟨258,2,195⟩,⟨18453,1,13887⟩,⟨70664,1,102156⟩,⟨172768,1,113136⟩]
private def terminal648 : RejectedPartition record.model := ⟨HeavyB.U592To607.c606,HeavyB.U592To607.rejects _ (by decide +kernel)⟩
theorem p648 : CoverBook.AtBlocks record.model prior648 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=terminal648.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal648 (by exact fun _ h => h))
end PolygonDissection.ExteriorPortWords.Search.HeavyB.Pivots
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyB.Pivots.p648
