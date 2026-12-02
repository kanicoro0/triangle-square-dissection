import PolygonDissection.ExteriorFamilyAction
import PolygonDissection.ExteriorHeavyParts.BData
import PolygonDissection.ExteriorHeavyParts.BU880To895
import PolygonDissection.ExteriorHeavyParts.BU896To911
import PolygonDissection.ExteriorHeavyParts.BU912To927
import PolygonDissection.ExteriorHeavyParts.GBAction16
import PolygonDissection.ExteriorHeavyParts.GBAction2
import PolygonDissection.ExteriorHeavyParts.GBAction8
namespace PolygonDissection.ExteriorPortWords.Search.HeavyB.Pivots
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def prior93 : List Block := [⟨258,2,195⟩,⟨648,1,2508⟩,⟨5152,1,3888⟩,⟨16384,2,12288⟩,⟨239701,1,13887⟩]
private def terminal93 : RejectedPartition record.model := ⟨HeavyB.U880To895.c890,HeavyB.U880To895.rejects _ (by decide +kernel)⟩
theorem p93 : CoverBook.AtBlocks record.model prior93 :=
  FamilyAction.fromSubset GBAction2.act (dest:=terminal93.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal93 (by exact fun _ h => h))
def prior132 : List Block := [⟨258,2,195⟩,⟨704,1,27072⟩,⟨5128,1,3852⟩,⟨8224,2,196656⟩,⟨247829,1,222783⟩]
private def terminal132 : RejectedPartition record.model := ⟨HeavyB.U896To911.c901,HeavyB.U896To911.rejects _ (by decide +kernel)⟩
theorem p132 : CoverBook.AtBlocks record.model prior132 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=terminal132.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal132 (by exact fun _ h => h))
def prior292 : List Block := [⟨642,1,2499⟩,⟨5128,1,3852⟩,⟨8224,2,196656⟩,⟨16384,2,12288⟩,⟨231765,1,210687⟩]
private def terminal292 : RejectedPartition record.model := ⟨HeavyB.U880To895.c880,HeavyB.U880To895.rejects _ (by decide +kernel)⟩
theorem p292 : CoverBook.AtBlocks record.model prior292 :=
  FamilyAction.fromSubset GBAction2.act (dest:=terminal292.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal292 (by exact fun _ h => h))
def prior368 : List Block := [⟨1154,1,2883⟩,⟨4616,1,3468⟩,⟨8224,2,196656⟩,⟨16384,2,12288⟩,⟨231765,1,210687⟩]
private def terminal368 : RejectedPartition record.model := ⟨HeavyB.U880To895.c884,HeavyB.U880To895.rejects _ (by decide +kernel)⟩
theorem p368 : CoverBook.AtBlocks record.model prior368 :=
  FamilyAction.fromSubset GBAction2.act (dest:=terminal368.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal368 (by exact fun _ h => h))
def prior446 : List Block := [⟨258,2,195⟩,⟨648,1,2508⟩,⟨5152,1,3888⟩,⟨223317,1,22079⟩]
private def next446 : List Block := [⟨32768,2,20480⟩]
theorem p446 : CoverBook.AtBlocks record.model prior446 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 15)) (next:=next446) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction2.act (prior:=⟨32768,2,20480⟩::prior446) (dest:=prior93) (by decide +kernel) p93),(by simp)⟩)
def prior448 : List Block := [⟨258,2,195⟩,⟨648,1,2508⟩,⟨5152,1,3888⟩,⟨256085,1,1599⟩]
private def terminal448 : RejectedPartition record.model := ⟨HeavyB.U912To927.c927,HeavyB.U912To927.rejects _ (by decide +kernel)⟩
theorem p448 : CoverBook.AtBlocks record.model prior448 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=terminal448.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal448 (by exact fun _ h => h))
def prior451 : List Block := [⟨258,2,195⟩,⟨648,1,2508⟩,⟨5184,1,28416⟩,⟨256053,1,26127⟩]
private def terminal451 : RejectedPartition record.model := ⟨HeavyB.U912To927.c924,HeavyB.U912To927.rejects _ (by decide +kernel)⟩
theorem p451 : CoverBook.AtBlocks record.model prior451 :=
  FamilyAction.fromSubset GBAction16.act (dest:=terminal451.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal451 (by exact fun _ h => h))
def prior468 : List Block := [⟨258,2,195⟩,⟨648,1,2508⟩,⟨16384,2,12288⟩,⟨239701,1,13887⟩]
private def next468 : List Block := [⟨5152,1,3888⟩]
theorem p468 : CoverBook.AtBlocks record.model prior468 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next468) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨5152,1,3888⟩::prior468) (dest:=prior93) (by decide +kernel) p93),(by simp)⟩)
def prior477 : List Block := [⟨258,2,195⟩,⟨648,1,2508⟩,⟨21536,1,16176⟩,⟨239701,1,13887⟩]
private def terminal477 : RejectedPartition record.model := ⟨HeavyB.U880To895.c891,HeavyB.U880To895.rejects _ (by decide +kernel)⟩
theorem p477 : CoverBook.AtBlocks record.model prior477 :=
  FamilyAction.fromSubset GBAction2.act (dest:=terminal477.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal477 (by exact fun _ h => h))
def prior513 : List Block := [⟨258,2,195⟩,⟨704,1,27072⟩,⟨5128,1,3852⟩,⟨247829,1,222783⟩]
private def next513 : List Block := [⟨8224,2,196656⟩]
theorem p513 : CoverBook.AtBlocks record.model prior513 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next513) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨8224,2,196656⟩::prior513) (dest:=prior132) (by decide +kernel) p132),(by simp)⟩)
def prior514 : List Block := [⟨258,2,195⟩,⟨704,1,27072⟩,⟨5128,1,3852⟩,⟨256053,1,26127⟩]
private def terminal514 : RejectedPartition record.model := ⟨HeavyB.U912To927.c925,HeavyB.U912To927.rejects _ (by decide +kernel)⟩
theorem p514 : CoverBook.AtBlocks record.model prior514 :=
  FamilyAction.fromSubset GBAction16.act (dest:=terminal514.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal514 (by exact fun _ h => h))
def prior515 : List Block := [⟨258,2,195⟩,⟨704,1,27072⟩,⟨8200,2,196620⟩,⟨247829,1,222783⟩]
private def next515 : List Block := [⟨5152,1,3888⟩]
theorem p515 : CoverBook.AtBlocks record.model prior515 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next515) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GBAction8.act GBAction16.act) (prior:=⟨5152,1,3888⟩::prior515) (dest:=prior132) (by decide +kernel) p132),(by simp)⟩)
def prior518 : List Block := [⟨258,2,195⟩,⟨704,1,27072⟩,⟨13352,1,200508⟩,⟨247829,1,222783⟩]
private def terminal518 : RejectedPartition record.model := ⟨HeavyB.U896To911.c904,HeavyB.U896To911.rejects _ (by decide +kernel)⟩
theorem p518 : CoverBook.AtBlocks record.model prior518 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=terminal518.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal518 (by exact fun _ h => h))
def prior600 : List Block := [⟨258,2,195⟩,⟨5128,1,3852⟩,⟨8928,1,223728⟩,⟨247829,1,222783⟩]
private def terminal600 : RejectedPartition record.model := ⟨HeavyB.U896To911.c902,HeavyB.U896To911.rejects _ (by decide +kernel)⟩
theorem p600 : CoverBook.AtBlocks record.model prior600 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=terminal600.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal600 (by exact fun _ h => h))
def prior607 : List Block := [⟨258,2,195⟩,⟨5128,1,3852⟩,⟨17056,1,14832⟩,⟨239701,1,13887⟩]
private def terminal607 : RejectedPartition record.model := ⟨HeavyB.U880To895.c892,HeavyB.U880To895.rejects _ (by decide +kernel)⟩
theorem p607 : CoverBook.AtBlocks record.model prior607 :=
  FamilyAction.fromSubset GBAction2.act (dest:=terminal607.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal607 (by exact fun _ h => h))
def prior623 : List Block := [⟨258,2,195⟩,⟨5184,1,28416⟩,⟨8872,1,199164⟩,⟨247829,1,222783⟩]
private def terminal623 : RejectedPartition record.model := ⟨HeavyB.U896To911.c903,HeavyB.U896To911.rejects _ (by decide +kernel)⟩
theorem p623 : CoverBook.AtBlocks record.model prior623 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=terminal623.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal623 (by exact fun _ h => h))
def prior670 : List Block := [⟨320,2,24768⟩,⟨642,1,2499⟩,⟨5128,1,3852⟩,⟨256053,1,26127⟩]
private def terminal670 : RejectedPartition record.model := ⟨HeavyB.U912To927.c926,HeavyB.U912To927.rejects _ (by decide +kernel)⟩
theorem p670 : CoverBook.AtBlocks record.model prior670 :=
  FamilyAction.fromSubset GBAction16.act (dest:=terminal670.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal670 (by exact fun _ h => h))
def prior688 : List Block := [⟨320,2,24768⟩,⟨5122,1,3843⟩,⟨8872,1,199164⟩,⟨247829,1,222783⟩]
private def terminal688 : RejectedPartition record.model := ⟨HeavyB.U912To927.c915,HeavyB.U912To927.rejects _ (by decide +kernel)⟩
theorem p688 : CoverBook.AtBlocks record.model prior688 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=terminal688.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal688 (by exact fun _ h => h))
def prior898 : List Block := [⟨642,1,2499⟩,⟨5128,1,3852⟩,⟨8224,2,196656⟩,⟨215381,1,218879⟩]
private def next898 : List Block := [⟨32768,2,20480⟩]
theorem p898 : CoverBook.AtBlocks record.model prior898 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 15)) (next:=next898) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction2.act (prior:=⟨32768,2,20480⟩::prior898) (dest:=prior292) (by decide +kernel) p292),(by simp)⟩)
def prior900 : List Block := [⟨642,1,2499⟩,⟨5128,1,3852⟩,⟨8224,2,196656⟩,⟨248149,1,198399⟩]
private def terminal900 : RejectedPartition record.model := ⟨HeavyB.U912To927.c922,HeavyB.U912To927.rejects _ (by decide +kernel)⟩
theorem p900 : CoverBook.AtBlocks record.model prior900 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=terminal900.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal900 (by exact fun _ h => h))
def prior904 : List Block := [⟨642,1,2499⟩,⟨5128,1,3852⟩,⟨8256,2,221184⟩,⟨248117,1,222927⟩]
private def terminal904 : RejectedPartition record.model := ⟨HeavyB.U912To927.c917,HeavyB.U912To927.rejects _ (by decide +kernel)⟩
theorem p904 : CoverBook.AtBlocks record.model prior904 :=
  FamilyAction.fromSubset GBAction16.act (dest:=terminal904.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal904 (by exact fun _ h => h))
def prior921 : List Block := [⟨642,1,2499⟩,⟨5128,1,3852⟩,⟨16384,2,12288⟩,⟨231765,1,210687⟩]
private def next921 : List Block := [⟨8224,2,196656⟩]
theorem p921 : CoverBook.AtBlocks record.model prior921 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next921) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨8224,2,196656⟩::prior921) (dest:=prior292) (by decide +kernel) p292),(by simp)⟩)
def prior922 : List Block := [⟨642,1,2499⟩,⟨5128,1,3852⟩,⟨16384,2,12288⟩,⟨239701,1,13887⟩]
private def next922 : List Block := [⟨288,2,240⟩]
theorem p922 : CoverBook.AtBlocks record.model prior922 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next922) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction16.act (prior:=⟨288,2,240⟩::prior922) (dest:=prior93) (by decide +kernel) p93),(by simp)⟩)
def prior923 : List Block := [⟨642,1,2499⟩,⟨5128,1,3852⟩,⟨16384,2,12288⟩,⟨239989,1,14031⟩]
private def terminal923 : RejectedPartition record.model := ⟨HeavyB.U896To911.c896,HeavyB.U896To911.rejects _ (by decide +kernel)⟩
theorem p923 : CoverBook.AtBlocks record.model prior923 :=
  FamilyAction.fromSubset (FamilyAction.comp GBAction2.act GBAction16.act) (dest:=terminal923.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal923 (by exact fun _ h => h))
end PolygonDissection.ExteriorPortWords.Search.HeavyB.Pivots
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyB.Pivots.p923
