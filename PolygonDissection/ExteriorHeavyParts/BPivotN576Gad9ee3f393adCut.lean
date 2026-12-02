import PolygonDissection.ExteriorFamilyAction
import PolygonDissection.ExteriorHeavyParts.BData
import PolygonDissection.ExteriorHeavyParts.BPivotCut5
import PolygonDissection.ExteriorHeavyParts.BPivotCut6
import PolygonDissection.ExteriorHeavyParts.BPivotCut7
import PolygonDissection.ExteriorHeavyParts.BPivotN164Ga5551b3f2b4aCut
import PolygonDissection.ExteriorHeavyParts.BPivotN98G9bff7268001fCut
import PolygonDissection.ExteriorHeavyParts.BU560To575
import PolygonDissection.ExteriorHeavyParts.BU64To79
import PolygonDissection.ExteriorHeavyParts.BU80To95
import PolygonDissection.ExteriorHeavyParts.BU848To863
import PolygonDissection.ExteriorHeavyParts.BU864To871
import PolygonDissection.ExteriorHeavyParts.GBAction1
import PolygonDissection.ExteriorHeavyParts.GBAction16
import PolygonDissection.ExteriorHeavyParts.GBAction2
import PolygonDissection.ExteriorHeavyParts.GBAction8
namespace PolygonDissection.ExteriorPortWords.Search.HeavyB.Pivots
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def prior576 : List Block := [⟨258,2,195⟩,⟨2069,1,1599⟩,⟨29736,1,212796⟩,⟨66240,1,125376⟩]
private def next576 : List Block := [⟨163840,2,184320⟩]
theorem p576 : CoverBook.AtBlocks record.model prior576 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 15)) (next:=next576) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨163840,2,184320⟩::prior576) (dest:=prior182) (by decide +kernel) p182),(by simp)⟩)
def prior577 : List Block := [⟨258,2,195⟩,⟨2069,1,1599⟩,⟨29736,1,212796⟩,⟨230080,1,211392⟩]
private def terminal577 : RejectedPartition record.model := ⟨HeavyB.U64To79.c76,HeavyB.U64To79.rejects _ (by decide +kernel)⟩
theorem p577 : CoverBook.AtBlocks record.model prior577 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=terminal577.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal577 (by exact fun _ h => h))
def prior580 : List Block := [⟨258,2,195⟩,⟨2069,1,1599⟩,⟨65536,2,98304⟩,⟨189128,1,100812⟩]
private def next580 : List Block := [⟨5152,1,3888⟩]
theorem p580 : CoverBook.AtBlocks record.model prior580 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next580) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GBAction8.act GBAction16.act) (prior:=⟨5152,1,3888⟩::prior580) (dest:=prior152) (by decide +kernel) p152),(by simp)⟩)
def prior586 : List Block := [⟨258,2,195⟩,⟨2069,1,1599⟩,⟨66240,1,125376⟩,⟨147456,2,176128⟩]
private def next586 : List Block := [⟨5128,1,3852⟩,⟨40968,2,217100⟩,⟨46120,1,220988⟩]
theorem p586 : CoverBook.AtBlocks record.model prior586 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 3)) (next:=next586) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨5128,1,3852⟩::prior586) (dest:=prior155) (by decide +kernel) p155),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction2.act (prior:=⟨40968,2,217100⟩::prior586) (dest:=prior178) (by decide +kernel) p178),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction2.act (prior:=⟨46120,1,220988⟩::prior586) (dest:=prior182) (by decide +kernel) p182),(by simp)⟩)⟩)⟩)
def prior587 : List Block := [⟨258,2,195⟩,⟨2069,1,1599⟩,⟨66240,1,125376⟩,⟨152584,1,179980⟩]
private def next587 : List Block := [⟨40992,2,217136⟩]
theorem p587 : CoverBook.AtBlocks record.model prior587 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next587) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp GBAction2.act GBAction8.act) GBAction16.act) (prior:=⟨40992,2,217136⟩::prior587) (dest:=prior179) (by decide +kernel) p179),(by simp)⟩)
def prior588 : List Block := [⟨258,2,195⟩,⟨2069,1,1599⟩,⟨66240,1,125376⟩,⟨188424,2,122892⟩]
private def next588 : List Block := [⟨5152,1,3888⟩]
theorem p588 : CoverBook.AtBlocks record.model prior588 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next588) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GBAction8.act GBAction16.act) (prior:=⟨5152,1,3888⟩::prior588) (dest:=prior156) (by decide +kernel) p156),(by simp)⟩)
def prior589 : List Block := [⟨258,2,195⟩,⟨2069,1,1599⟩,⟨66240,1,125376⟩,⟨193576,1,126780⟩]
private def terminal589 : RejectedPartition record.model := ⟨HeavyB.U80To95.c89,HeavyB.U80To95.rejects _ (by decide +kernel)⟩
theorem p589 : CoverBook.AtBlocks record.model prior589 :=
  FamilyAction.fromSubset GBAction1.act (dest:=terminal589.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal589 (by exact fun _ h => h))
def prior591 : List Block := [⟨258,2,195⟩,⟨2069,1,1599⟩,⟨70664,1,102156⟩,⟨189152,1,100848⟩]
private def terminal591 : RejectedPartition record.model := ⟨HeavyB.U80To95.c82,HeavyB.U80To95.rejects _ (by decide +kernel)⟩
theorem p591 : CoverBook.AtBlocks record.model prior591 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=terminal591.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal591 (by exact fun _ h => h))
def prior599 : List Block := [⟨258,2,195⟩,⟨5128,1,3852⟩,⟨8928,1,223728⟩,⟨83989,1,112191⟩]
theorem p599 : CoverBook.AtBlocks record.model prior599 :=
  FamilyAction.fromSubset (FamilyAction.comp GBAction16.act GBAction16.act) (dest:=HeavyB.Cut6.t3.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut6.t3 (by exact fun _ h => h))
def prior603 : List Block := [⟨258,2,195⟩,⟨5128,1,3852⟩,⟨10325,1,222783⟩,⟨82592,1,113136⟩]
private def next603 : List Block := [⟨163840,2,184320⟩]
theorem p603 : CoverBook.AtBlocks record.model prior603 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 15)) (next:=next603) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GBAction1.act GBAction2.act) (prior:=⟨163840,2,184320⟩::prior603) (dest:=prior187) (by decide +kernel) p187),(by simp)⟩)
def prior604 : List Block := [⟨258,2,195⟩,⟨5128,1,3852⟩,⟨10325,1,222783⟩,⟨246432,1,223728⟩]
private def terminal604 : RejectedPartition record.model := ⟨HeavyB.U560To575.c564,HeavyB.U560To575.rejects _ (by decide +kernel)⟩
theorem p604 : CoverBook.AtBlocks record.model prior604 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=terminal604.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal604 (by exact fun _ h => h))
def prior605 : List Block := [⟨258,2,195⟩,⟨5128,1,3852⟩,⟨17056,1,14832⟩,⟨67605,1,99903⟩]
theorem p605 : CoverBook.AtBlocks record.model prior605 :=
  FamilyAction.fromSubset (FamilyAction.comp GBAction16.act GBAction16.act) (dest:=HeavyB.Cut6.t1.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut6.t1 (by exact fun _ h => h))
def prior606 : List Block := [⟨258,2,195⟩,⟨5128,1,3852⟩,⟨17056,1,14832⟩,⟨108629,1,177727⟩]
theorem p606 : CoverBook.AtBlocks record.model prior606 :=
  FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp GBAction2.act GBAction16.act) GBAction16.act) (dest:=HeavyB.Cut7.t1.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut7.t1 (by exact fun _ h => h))
def prior608 : List Block := [⟨258,2,195⟩,⟨5128,1,3852⟩,⟨18453,1,13887⟩,⟨66208,1,100848⟩]
theorem p608 : CoverBook.AtBlocks record.model prior608 :=
  FamilyAction.fromSubset (FamilyAction.comp GBAction16.act GBAction16.act) (dest:=HeavyB.Cut5.t1.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut5.t1 (by exact fun _ h => h))
def prior609 : List Block := [⟨258,2,195⟩,⟨5128,1,3852⟩,⟨18453,1,13887⟩,⟨107232,1,178672⟩]
theorem p609 : CoverBook.AtBlocks record.model prior609 :=
  FamilyAction.fromSubset (FamilyAction.comp GBAction16.act GBAction16.act) (dest:=HeavyB.Cut5.t1.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut5.t1 (by exact fun _ h => h))
def prior610 : List Block := [⟨258,2,195⟩,⟨5128,1,3852⟩,⟨18453,1,13887⟩,⟨230080,1,211392⟩]
theorem p610 : CoverBook.AtBlocks record.model prior610 :=
  FamilyAction.fromSubset (FamilyAction.comp GBAction16.act GBAction16.act) (dest:=HeavyB.Cut5.t1.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut5.t1 (by exact fun _ h => h))
def prior611 : List Block := [⟨258,2,195⟩,⟨5128,1,3852⟩,⟨18453,1,13887⟩,⟨238304,1,14832⟩]
theorem p611 : CoverBook.AtBlocks record.model prior611 :=
  FamilyAction.fromSubset (FamilyAction.comp GBAction16.act GBAction16.act) (dest:=HeavyB.Cut5.t1.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut5.t1 (by exact fun _ h => h))
def prior614 : List Block := [⟨258,2,195⟩,⟨5128,1,3852⟩,⟨66208,1,100848⟩,⟨157781,1,120383⟩]
theorem p614 : CoverBook.AtBlocks record.model prior614 :=
  FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp GBAction1.act GBAction16.act) GBAction16.act) (dest:=HeavyB.Cut7.t1.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut7.t1 (by exact fun _ h => h))
def prior615 : List Block := [⟨258,2,195⟩,⟨5128,1,3852⟩,⟨66208,1,100848⟩,⟨190549,1,99903⟩]
private def terminal615 : RejectedPartition record.model := ⟨HeavyB.U864To871.c871,HeavyB.U864To871.rejects _ (by decide +kernel)⟩
theorem p615 : CoverBook.AtBlocks record.model prior615 :=
  FamilyAction.fromSubset GBAction1.act (dest:=terminal615.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal615 (by exact fun _ h => h))
def prior616 : List Block := [⟨258,2,195⟩,⟨5128,1,3852⟩,⟨66240,1,125376⟩,⟨149525,1,177727⟩]
theorem p616 : CoverBook.AtBlocks record.model prior616 :=
  FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp GBAction1.act GBAction16.act) GBAction16.act) (dest:=HeavyB.Cut6.t3.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut6.t3 (by exact fun _ h => h))
def prior617 : List Block := [⟨258,2,195⟩,⟨5128,1,3852⟩,⟨66240,1,125376⟩,⟨190517,1,124431⟩]
private def terminal617 : RejectedPartition record.model := ⟨HeavyB.U848To863.c856,HeavyB.U848To863.rejects _ (by decide +kernel)⟩
theorem p617 : CoverBook.AtBlocks record.model prior617 :=
  FamilyAction.fromSubset (FamilyAction.comp GBAction1.act GBAction16.act) (dest:=terminal617.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal617 (by exact fun _ h => h))
def prior618 : List Block := [⟨258,2,195⟩,⟨5128,1,3852⟩,⟨67605,1,99903⟩,⟨156384,1,121328⟩]
theorem p618 : CoverBook.AtBlocks record.model prior618 :=
  FamilyAction.fromSubset (FamilyAction.comp GBAction16.act GBAction16.act) (dest:=HeavyB.Cut6.t1.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut6.t1 (by exact fun _ h => h))
def prior619 : List Block := [⟨258,2,195⟩,⟨5128,1,3852⟩,⟨67605,1,99903⟩,⟨189152,1,100848⟩]
theorem p619 : CoverBook.AtBlocks record.model prior619 :=
  FamilyAction.fromSubset (FamilyAction.comp GBAction16.act GBAction16.act) (dest:=HeavyB.Cut6.t1.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut6.t1 (by exact fun _ h => h))
def prior620 : List Block := [⟨258,2,195⟩,⟨5128,1,3852⟩,⟨82592,1,113136⟩,⟨165909,1,185919⟩]
theorem p620 : CoverBook.AtBlocks record.model prior620 :=
  FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp (FamilyAction.comp GBAction1.act GBAction2.act) GBAction16.act) GBAction16.act) (dest:=HeavyB.Cut6.t3.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut6.t3 (by exact fun _ h => h))
end PolygonDissection.ExteriorPortWords.Search.HeavyB.Pivots
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyB.Pivots.p620
